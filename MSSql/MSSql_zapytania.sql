-- 1
-- Jakie są nazwiska trenerów oraz adresy oddziałów, w których pracują, ale tylko tam, gdzie adres oddziału zawiera frazę ‘Warszawska’?”
SELECT o2.nazwisko AS Nazwisko_Trenera,o.adress AS Adres_Oddzialu
FROM Pracownicy p
         JOIN Osoba o2 ON p.osoba_id = o2.id
         JOIN pracownicy_oddzialy po ON p.osoba_id = po.Pracownicy_id
         JOIN Oddzialy o ON po.Oddzialy_id = o.id
WHERE p.stanowisko = 'Trener' AND o.adress LIKE '%Warszawska%';

-- 2
-- Jakie są nazwiska klientów oraz typy ofert, które mają wykupione — ale tylko gdy cena tej oferty jest wyższa niż 100 PLN?
SELECT o.nazwisko AS Nazwisko_Klienta,f.typ AS Typ_Oferty
FROM Osoba o
         JOIN Klienci k ON o.id = k.osoba_id
         JOIN Oferta f ON k.Oferta_id = f.id
WHERE f.cena > 100;

-- 3
-- Ile klientów zapisało się na każde z rodzajów zajęć (Pilates, Yoga, Spinning, Aerobik, Crossfit) wyłącznie w dniu 2025-06-07?
SELECT z.typ AS Rodzaj_Zajec,COUNT(zk.osoba_id) AS Liczba_Klientow
FROM Zajecia z
         JOIN zajecia_klientow zk ON z.id = zk.Zajecia_id
WHERE z.data_i_godzina >= CAST('2025-06-07' AS DATETIME2) AND z.data_i_godzina <  CAST('2025-06-08'AS DATETIME2)
GROUP BY z.typ;

-- 4
-- Którzy trenerzy (nazwiska) poprowadzili łącznie więcej niż 2 zajęcia (w całym harmonogramie)?
SELECT o.nazwisko AS Nazwisko_Trenera,COUNT(z.id) AS Liczba_Proprowadzonych_Zajec
FROM Pracownicy p
         JOIN Zajecia z ON p.osoba_id = z.Trener
         JOIN Osoba o ON p.osoba_id = o.id
WHERE p.stanowisko = 'Trener'
GROUP BY o.nazwisko
HAVING COUNT(z.id) > 2;

-- 5
-- Dla dnia 2025-06-07: które oddziały (adresy) zebrały więcej niż 10 zapisów klientów na zajęcia? (czyli sumarycznie klienci w zajęciach odbywających się w tym dniu w salach danego oddziału)
SELECT o.adress AS Adres_Oddzialu, COUNT(zk.osoba_id) AS Liczba_Zapisow
FROM Zajecia z
         JOIN Sale s ON z.sale_numer_sali = s.numer_sali
         JOIN Oddzialy o ON s.Oddzialy_id = o.id
         JOIN zajecia_klientow zk ON z.id = zk.Zajecia_id
WHERE z.data_i_godzina >= CAST('2025-06-07' AS datetime2) AND z.data_i_godzina <  CAST('2025-06-08' AS datetime2)
GROUP BY o.adress
HAVING COUNT(zk.osoba_id) > 10;

-- 6
-- Którzy klienci (nazwiska) wykupili ofertę droższą niż średnia cena wszystkich ofert?
SELECT o.nazwisko AS Nazwisko_Klienta,f.typ AS Typ_Oferty,f.cena AS Cena_Oferty
FROM Osoba o
         JOIN Klienci k ON o.id = k.osoba_id
         JOIN Oferta f  ON k.Oferta_id = f.id
WHERE f.cena > (SELECT AVG(o.cena) FROM Oferta o);

-- 7
-- Jakie są nazwiska trenerów, którzy prowadzą co najmniej jedno zajęcie typu „Yoga”?
SELECT o.nazwisko AS Nazwisko_Trenera
FROM Pracownicy p
         JOIN Osoba o ON p.osoba_id = o.id
WHERE p.stanowisko = 'Trener' AND p.osoba_id IN (
    SELECT z.Trener
    FROM Zajecia z
    WHERE z.typ = 'Yoga');

-- 8
-- Jakie są nazwiska trenerów i liczba zajęć, które prowadzą, ale gdzie liczba zajęć jest co najmniej 3?
SELECT o.nazwisko AS Nazwisko_Trenera,t.Liczba_Zajec AS Liczba_Jego_Zajec
FROM
    Pracownicy p
        JOIN Osoba o ON p.osoba_id = o.id
        JOIN (
        SELECT z.Trener AS id_Trenera,COUNT(*) AS Liczba_Zajec
        FROM Zajecia z
        GROUP BY z.Trener) t ON p.osoba_id = t.id_Trenera
WHERE p.stanowisko = 'Trener' AND t.Liczba_Zajec >= 3;

-- 9
-- Którzy pracownicy (nazwiska) mają pensję wyższą niż średnia pensja osób na tym samym stanowisku?
SELECT o.nazwisko AS Nazwisko_Pracownika,p.stanowisko AS Stanowisko,p.pensja AS Pensja
FROM Pracownicy p
         JOIN Osoba o ON p.osoba_id = o.id
WHERE p.pensja > (SELECT AVG(p2.pensja) FROM Pracownicy p2 WHERE p2.stanowisko = p.stanowisko);

-- 10
-- Które urządzenia (nazwy sprzętu) kosztują więcej niż średnia cena sprzętu w tym samym oddziale?
SELECT s.nazwa AS Nazwa_Sprzetu, s.Oddzialy_id AS Oddzial_ID,s.cena AS Cena_Sprzetu
FROM Sprzet s
WHERE s.cena > (SELECT AVG(s2.cena) FROM Sprzet s2 WHERE s2.Oddzialy_id = s.Oddzialy_id);

