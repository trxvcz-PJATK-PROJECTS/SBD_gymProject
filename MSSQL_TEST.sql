--trigger  TERENER_Oddzial
-- usuń powiązanie jeśli jest
-- DELETE FROM pracownicy_oddzialy
-- WHERE Pracownicy_id = 7 AND Oddzialy_id = 1;

-- sprawdź: powinno być 0
SELECT * FROM pracownicy_oddzialy
WHERE Pracownicy_id = 7 AND Oddzialy_id = 1;

-- odpal trigger (UPDATE zajęć)
UPDATE Zajecia SET typ = typ
WHERE id = 1;

-- sprawdź: powinien pojawić się rekord (7,1)
SELECT * FROM pracownicy_oddzialy
WHERE Pracownicy_id = 7 AND Oddzialy_id = 1;





--procedura  zapisz_na zajecia
-- posprzątaj zapis testowy
-- DELETE FROM zajecia_klientow WHERE zajecia_id = 2 AND osoba_id = 9;

-- próba zapisu (powinno przejść jeśli poprawiłeś COMMIT/TRAN)
EXEC zapisz_na_zajecia @zajecia_id = 2, @osoba_id = 9;

-- sprawdź czy dodało
SELECT * FROM zajecia_klientow WHERE zajecia_id = 2 AND osoba_id = 9;

-- próba ponownie (powinno dać błąd "już zapisany")
EXEC zapisz_na_zajecia @zajecia_id = 2, @osoba_id = 9;





--trigger limit zapisow
-- -- pokaż 4 zajęcia z tego samego tygodnia co zajęcia 1
-- SELECT TOP (4) z.id, z.data_i_godzina
-- FROM Zajecia z
-- WHERE DATEPART(YEAR, z.data_i_godzina) = (SELECT DATEPART(YEAR, data_i_godzina) FROM Zajecia WHERE id = 1)
--   AND DATEPART(WEEK, z.data_i_godzina) = (SELECT DATEPART(WEEK, data_i_godzina) FROM Zajecia WHERE id = 1)
-- ORDER BY z.id;

DELETE FROM zajecia_klientow
WHERE osoba_id = 9 AND zajecia_id IN (1,2,5,6);

-- 1) OK
INSERT INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1,9);
-- 2) OK
INSERT INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2,9);
-- 3) OK (to jest limit)
INSERT INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5,9);

-- 4) powinno wywalić błąd 53002
INSERT INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6,9);




-- Procedura bonus dla ternerów
-- sprawdzenie kto ile mial zajec w podanym terminie
SELECT Trener, COUNT(*) AS ile_zajec
FROM Zajecia
WHERE data_i_godzina >= '2025-06-01' AND data_i_godzina < '2025-07-01'
GROUP BY Trener
ORDER BY ile_zajec DESC;

-- sprawdzenie pensji trenerowi 7
SELECT Osoba_id, stanowisko, pensja
FROM Pracownicy
WHERE Osoba_id = 7;


EXEC bonus_pensji_ternerow
     @premia = 100.00,
     @prog_premi = 5,
     @miesiac = '2025-06-01';

-- sprawdzenie pensji trenerowi 7
SELECT Osoba_id, stanowisko, pensja
FROM Pracownicy
WHERE Osoba_id = 7;
