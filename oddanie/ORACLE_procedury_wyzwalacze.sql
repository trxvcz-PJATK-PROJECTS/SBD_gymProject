--  Zmienia ceny ofert danego typu o zadany procent.
CREATE OR REPLACE PROCEDURE Zmien_ceny_oferty(
    p_typ IN VARCHAR2,
    p_procent IN NUMBER
)AS

BEGIN
    IF p_procent < -50 OR p_procent > 100 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Procent zmiany ceny nie może być mniejszy od -50 albo wiekszy od 100' );
end if;

IF p_procent = 0 THEN
    RETURN;
end if;

UPDATE Oferta SET cena = cena * (1 + p_procent/100) WHERE typ = p_typ;
COMMIT;
end;

-- Procedura w bezpieczy sposób usuwa oddzial
-- znajduje najbiedniejszy oddział i do niego przenosi sprzet z usuwanego
-- sprawdza czy zajecia jeszcze bedzą w tym oddziale jesli tak to error
-- usuwa sale z tabelki sale i potem z oddzialu
CREATE OR REPLACE PROCEDURE Usuwanie_oddzialu(
    p_oddzial_id          IN  NUMBER,
    p_oddzial_docelowy    OUT NUMBER,
    p_przeniesiono_sprzet OUT NUMBER
) AS
    v_cnt NUMBER;
    V_has_zajec NUMBER;
    V_new_id NUMBER;
BEGIN
    p_oddzial_docelowy := NULL;
    p_przeniesiono_sprzet := 0;

    SELECT COUNT(*)
    INTO v_cnt
    FROM Oddzialy
    WHERE id = p_oddzial_id;

    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20600, 'Oddzial o podanym ID nie istnieje.');
    END IF;

    --znajdywanie oddzialu do którego sprzet zostanie przeniesiony
    --do najbiedniejszego oddziału
    BEGIN
        SELECT id
        INTO p_oddzial_docelowy
        FROM (
                 SELECT o.id,
                        (SELECT COUNT(*)
                         FROM Sprzet s
                         WHERE s.Oddzialy_id = o.id) AS ile_sprzetu
                 FROM Oddzialy o
                 WHERE o.id <> p_oddzial_id
                 ORDER BY ile_sprzetu ASC, o.id ASC
             )
        WHERE ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20601, 'Nie ma innego oddzialu do przeniesienia sprzetu (zostaje tylko usuwany).');
    END;
    -- 3) Bezpieczeństwo: czy w salach oddziału są zajęcia?
    SELECT COUNT(*)
    INTO v_has_zajec
    FROM Zajecia z
             JOIN Sale s ON s.numer_sali = z.sale_numer_sali
    WHERE s.Oddzialy_id = p_oddzial_id;

    IF v_has_zajec > 0 THEN
        RAISE_APPLICATION_ERROR(-20602, 'Nie mozna usunac oddzialu: istnieja zajecia przypisane do sal tego oddzialu.');
    END IF;

    -- Przeniesienie sprzętu
    FOR r IN (
        SELECT id, nazwa, cena
        FROM Sprzet
        WHERE Oddzialy_id = p_oddzial_id
        ORDER BY id
        ) LOOP
            -- nowe ID w oddziale docelowym (żeby nie kolidował PK (id, oddzialy_id))
            SELECT NVL(MAX(id), 0) + 1
            INTO v_new_id
            FROM Sprzet
            WHERE Oddzialy_id = p_oddzial_docelowy;

            INSERT INTO Sprzet (id, Oddzialy_id, nazwa, cena)
            VALUES (v_new_id, p_oddzial_docelowy, r.nazwa, r.cena);

            DELETE FROM Sprzet
            WHERE id = r.id
              AND Oddzialy_id = p_oddzial_id;

            p_przeniesiono_sprzet := p_przeniesiono_sprzet + 1;
        END LOOP;

    --  Usuń sale oddziału
    DELETE FROM Sale
    WHERE Oddzialy_id = p_oddzial_id;

    --  Usuń przypisania pracowników do oddziału
    DELETE FROM pracownicy_oddzialy
    WHERE Oddzialy_id = p_oddzial_id;

    --  Usuń oddział
    DELETE FROM Oddzialy
    WHERE id = p_oddzial_id;

    COMMIT;
END;
/

--sprawdzenie czy pracownik nie jest swoim przelozonym
-- dodanie pracownika do odziału w którym znajduje sie jego przełozony
CREATE OR REPLACE TRIGGER SafeUpdatePrzelozony BEFORE
    INSERT OR UPDATE OF przelozony ON pracownicy
    FOR EACH ROW
BEGIN

    IF :NEW.przelozony IS NOT NULL AND :NEW.przelozony = :NEW.osoba_id THEN
        RAISE_APPLICATION_ERROR(-20021, 'Pracownik nie moze być swoim przełożonym');
    end if;


    IF INSERTING AND :NEW.przelozony IS NOT NULL THEN
        INSERT INTO pracownicy_oddzialy (Pracownicy_id,Oddzialy_id)
        SELECT :NEW.Osoba_id, po.Oddzialy_id
        FROM pracownicy_oddzialy po
        WHERE po.Pracownicy_id = :NEW.przelozony
          AND NOT EXISTS(
            SELECT 1 FROM pracownicy_oddzialy po2
            WHERE po2.Pracownicy_id = :NEW.Osoba_id
              AND po2.Oddzialy_id = po.Oddzialy_id);
    end if;
end;
/

-- Wyzwalacz sprawdza czy adres jest wiekszy niz 5 znaków
-- tworzy defoultowo 2 nowe sale w nowym oddziale
-- generyje nowe id dla sal,
-- wkleja przykładowy sprzet dla oddzialu
CREATE OR REPLACE TRIGGER Nowy_oddzial
    AFTER INSERT ON Oddzialy
    FOR EACH ROW
DECLARE
    V_sala1 Sale.numer_sali%TYPE;
    V_sala2 Sale.numer_sali%TYPE;
BEGIN
    -- czy adres jest poprawny
    IF :NEW.adress IS NULL OR LENGTH(TRIM(:NEW.adress)) < 5 THEN
        RAISE_APPLICATION_ERROR(-20100,'Adres oddzialu jest zbyt krotki lub pusty.');
    end if;


    --czy id oddziału nie jest działanie
    IF LENGTH(TO_CHAR(:NEW.id)) > 6 THEN
        RAISE_APPLICATION_ERROR(-20101, 'ID oddzialu zbyt dlugie');
    END IF;

    -- tworzenie unikalnego globanie id dla sali w schemacie O + id (6 cyfr) + S1/S2, np. O000010S1
    v_sala1 := 'O' || LPAD(:NEW.id, 6, '0') || 'S1';
    v_sala2 := 'O' || LPAD(:NEW.id, 6, '0') || 'S2';

    INSERT INTO Sale (numer_sali, Oddzialy_id)
    VALUES (v_sala1, :NEW.id);

    INSERT INTO Sale (numer_sali, Oddzialy_id)
    VALUES (v_sala2, :NEW.id);

    -- wpisywanie przykładowego sprzetu
    INSERT INTO Sprzet (id, Oddzialy_id, nazwa, cena)
    VALUES (1, :NEW.id, 'Apteczka', 250);

    INSERT INTO Sprzet (id, Oddzialy_id, nazwa, cena)
    VALUES (2, :NEW.id, 'Gasnica', 300);

    INSERT INTO Sprzet (id, Oddzialy_id, nazwa, cena)
    VALUES (3, :NEW.id, 'Mata', 150);

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20102, 'Konflikt klucza: nie mozna auto-utworzyc sal/sprzetu dla oddzialu.');
end;
/


