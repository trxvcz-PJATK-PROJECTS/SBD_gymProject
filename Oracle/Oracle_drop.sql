-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-01-15 17:30:17.779

-- foreign keys
ALTER TABLE Klienci
    DROP CONSTRAINT Klienci_Oferta;

ALTER TABLE Klienci
    DROP CONSTRAINT Klienci_Osoba;

ALTER TABLE Pracownicy
    DROP CONSTRAINT Pracownicy_Osoba;

ALTER TABLE Pracownicy
    DROP CONSTRAINT Pracownicy_Pracownicy;

ALTER TABLE Sprzet
    DROP CONSTRAINT Sprzet_Oddzialy;

ALTER TABLE Zajecia
    DROP CONSTRAINT Zajecia_Pracownicy;

ALTER TABLE Zajecia
    DROP CONSTRAINT Zajecia_sale;

ALTER TABLE pracownicy_oddzialy
    DROP CONSTRAINT pracownicy_oddzial_Oddzialy;

ALTER TABLE pracownicy_oddzialy
    DROP CONSTRAINT pracownicy_oddzial_Pracownicy;

ALTER TABLE Sale
    DROP CONSTRAINT sale_Oddzialy;

ALTER TABLE zajecia_klientow
    DROP CONSTRAINT zajecia_klientow_Klienci;

ALTER TABLE zajecia_klientow
    DROP CONSTRAINT zajecia_klientow_Zajecia;

-- tables
DROP TABLE Klienci;

DROP TABLE Oddzialy;

DROP TABLE Oferta;

DROP TABLE Osoba;

DROP TABLE Pracownicy;

DROP TABLE Sale;

DROP TABLE Sprzet;

DROP TABLE Zajecia;

DROP TABLE pracownicy_oddzialy;

DROP TABLE zajecia_klientow;

-- End of file.

