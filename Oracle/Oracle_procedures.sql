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
                 WHERE o.id = p_oddzial_id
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
