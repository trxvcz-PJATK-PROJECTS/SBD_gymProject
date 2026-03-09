-- zmiana_ceny_oferty
SELECT id, typ, cena FROM Oferta WHERE typ = 'gold';

BEGIN
            Zmien_ceny_oferty('gold', 10);
END;
/
SELECT id, typ, cena FROM Oferta WHERE typ = 'gold';


-- TEST trigera z przełożonym powinien byc error
BEGIN
    UPDATE Pracownicy
    SET przelozony = osoba_id
    WHERE osoba_id = 7;   -- trener istnieje w Twoich danych
END;
/


--trigger  Nowy_oddzial
INSERT INTO Oddzialy (id, adress) VALUES (99, 'Ul. Testowa 99');
COMMIT;

-- powinny powstać 2 sale:
SELECT numer_sali, Oddzialy_id
FROM Sale
WHERE Oddzialy_id = 99
ORDER BY numer_sali;

-- powinny powstać 3 sztuki sprzętu:
SELECT id, Oddzialy_id, nazwa, cena
FROM Sprzet
WHERE Oddzialy_id = 99
ORDER BY id;


-- procedura Usuwanie_oddzialu
DECLARE
    v_doc NUMBER;
    v_cnt NUMBER;
BEGIN
    Usuwanie_oddzialu(99, v_doc, v_cnt);
    DBMS_OUTPUT.PUT_LINE('Docelowy oddzial: ' || v_doc);
    DBMS_OUTPUT.PUT_LINE('Przeniesiono sprzet: ' || v_cnt);
END;
/

SELECT COUNT(*) FROM Sprzet WHERE Oddzialy_id = 99;
SELECT * FROM Sprzet WHERE Oddzialy_id = 99 ORDER BY id;
