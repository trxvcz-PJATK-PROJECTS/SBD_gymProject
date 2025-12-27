/* ============================================================
   DROP FOREIGN KEYS (najpierw)
   ============================================================ */

-- zajecia_klientow
IF OBJECT_ID('zajecia_klientow', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('zajecia_klientow_Klienci', 'F') IS NOT NULL
        ALTER TABLE zajecia_klientow DROP CONSTRAINT zajecia_klientow_Klienci;

        IF OBJECT_ID('zajecia_klientow_Zajecia', 'F') IS NOT NULL
        ALTER TABLE zajecia_klientow DROP CONSTRAINT zajecia_klientow_Zajecia;
    END;

-- pracownicy_oddzialy
IF OBJECT_ID('pracownicy_oddzialy', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('pracownicy_oddzial_Pracownicy', 'F') IS NOT NULL
        ALTER TABLE pracownicy_oddzialy DROP CONSTRAINT pracownicy_oddzial_Pracownicy;

        IF OBJECT_ID('pracownicy_oddzial_Oddzialy', 'F') IS NOT NULL
        ALTER TABLE pracownicy_oddzialy DROP CONSTRAINT pracownicy_oddzial_Oddzialy;
    END;

-- Zajecia
IF OBJECT_ID('Zajecia', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('Zajecia_Pracownicy', 'F') IS NOT NULL
        ALTER TABLE Zajecia DROP CONSTRAINT Zajecia_Pracownicy;

        IF OBJECT_ID('Zajecia_sale', 'F') IS NOT NULL
        ALTER TABLE Zajecia DROP CONSTRAINT Zajecia_sale;
    END;

-- Sprzet
IF OBJECT_ID('Sprzet', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('Sprzet_Oddzialy', 'F') IS NOT NULL
        ALTER TABLE Sprzet DROP CONSTRAINT Sprzet_Oddzialy;
    END;

-- Sale
IF OBJECT_ID('Sale', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('sale_Oddzialy', 'F') IS NOT NULL
        ALTER TABLE Sale DROP CONSTRAINT sale_Oddzialy;
    END;

-- Pracownicy
IF OBJECT_ID('Pracownicy', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('Pracownicy_Pracownicy', 'F') IS NOT NULL
        ALTER TABLE Pracownicy DROP CONSTRAINT Pracownicy_Pracownicy;

        IF OBJECT_ID('Pracownicy_Osoba', 'F') IS NOT NULL
        ALTER TABLE Pracownicy DROP CONSTRAINT Pracownicy_Osoba;
    END;

-- Klienci
IF OBJECT_ID('Klienci', 'U') IS NOT NULL
    BEGIN
        IF OBJECT_ID('Klienci_Oferta', 'F') IS NOT NULL
        ALTER TABLE Klienci DROP CONSTRAINT Klienci_Oferta;

        IF OBJECT_ID('Klienci_Osoba', 'F') IS NOT NULL
        ALTER TABLE Klienci DROP CONSTRAINT Klienci_Osoba;
    END;


/* ============================================================
   DROP TABLES (potem)
   ============================================================ */

IF OBJECT_ID('zajecia_klientow', 'U') IS NOT NULL DROP TABLE zajecia_klientow;
IF OBJECT_ID('pracownicy_oddzialy', 'U') IS NOT NULL DROP TABLE pracownicy_oddzialy;

IF OBJECT_ID('Zajecia', 'U') IS NOT NULL DROP TABLE Zajecia;
IF OBJECT_ID('Sprzet', 'U') IS NOT NULL DROP TABLE Sprzet;
IF OBJECT_ID('Sale', 'U') IS NOT NULL DROP TABLE Sale;

IF OBJECT_ID('Klienci', 'U') IS NOT NULL DROP TABLE Klienci;
IF OBJECT_ID('Pracownicy', 'U') IS NOT NULL DROP TABLE Pracownicy;

IF OBJECT_ID('Oferta', 'U') IS NOT NULL DROP TABLE Oferta;
IF OBJECT_ID('Oddzialy', 'U') IS NOT NULL DROP TABLE Oddzialy;
IF OBJECT_ID('Osoba', 'U') IS NOT NULL DROP TABLE Osoba1;
