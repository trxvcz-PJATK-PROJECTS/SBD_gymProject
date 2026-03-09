CREATE OR REPLACE TRIGGER SafeUpdatePrzelozony BEFORE
INSERT OR UPDATE OF przelozony ON pracownicy
FOR EACH ROW
BEGIN
    --sprawdzenie czy pracownik nie jest swoim przelozonym
    IF :NEW.przelozony IS NOT NULL AND :NEW.przelozony = :NEW.osoba_id THEN
        RAISE_APPLICATION_ERROR(-20021, 'Pracownik nie moze być swoim przełożonym');
    end if;

    -- dodanie pracownika do odziału w kótrym znajduje sie jego przełozony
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


