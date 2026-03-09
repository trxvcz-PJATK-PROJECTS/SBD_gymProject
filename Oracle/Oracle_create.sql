-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-01-15 17:30:17.779

-- tables
-- Table: Klienci
CREATE TABLE Klienci (
    osoba_id integer  NOT NULL,
    oferta_id integer  NULL,
    CONSTRAINT Klienci_pk PRIMARY KEY (osoba_id)
) ;

-- Table: Oddzialy
CREATE TABLE Oddzialy (
    id integer  NOT NULL,
    adress varchar2(20)  NOT NULL,
    CONSTRAINT Oddzialy_pk PRIMARY KEY (id)
) ;

-- Table: Oferta
CREATE TABLE Oferta (
    id integer  NOT NULL,
    typ varchar2(10)  NOT NULL,
    cena number(6,2)  NOT NULL,
    limit integer  NULL,
    CONSTRAINT Oferta_pk PRIMARY KEY (id)
) ;

-- Table: Osoba
CREATE TABLE Osoba (
    id integer  NOT NULL,
    imie varchar2(30)  NOT NULL,
    nazwisko varchar2(30)  NOT NULL,
    telefon char(9)  NOT NULL,
    adress varchar2(20)  NOT NULL,
    CONSTRAINT Osoba_pk PRIMARY KEY (id)
) ;

-- Table: Pracownicy
CREATE TABLE Pracownicy (
    osoba_id integer  NOT NULL,
    stanowisko varchar2(20)  NOT NULL,
    przelozony integer  NULL,
    pensja number(6,2)  NOT NULL,
    CONSTRAINT Pracownicy_pk PRIMARY KEY (osoba_id)
) ;

-- Table: Sale
CREATE TABLE Sale (
    numer_sali varchar2(10)  NOT NULL,
    Oddzialy_id integer  NOT NULL,
    CONSTRAINT Sale_pk PRIMARY KEY (numer_sali)
) ;

-- Table: Sprzet
CREATE TABLE Sprzet (
    id integer  NOT NULL,
    Oddzialy_id integer  NOT NULL,
    nazwa varchar2(20)  NOT NULL,
    cena number(6,2)  NOT NULL,
    CONSTRAINT Sprzet_pk PRIMARY KEY (id,Oddzialy_id)
) ;

-- Table: Zajecia
CREATE TABLE Zajecia (
    id integer  NOT NULL,
    data_i_godzina timestamp  NOT NULL,
    typ varchar2(20)  NOT NULL,
    Trener integer  NOT NULL,
    sale_numer_sali varchar2(10)  NOT NULL,
    CONSTRAINT Zajecia_pk PRIMARY KEY (id)
) ;

-- Table: pracownicy_oddzialy
CREATE TABLE pracownicy_oddzialy (
    Pracownicy_id integer  NOT NULL,
    Oddzialy_id integer  NOT NULL,
    CONSTRAINT pracownicy_oddzialy_pk PRIMARY KEY (Pracownicy_id,Oddzialy_id)
) ;

-- Table: zajecia_klientow
CREATE TABLE zajecia_klientow (
    osoba_id integer  NOT NULL,
    zajecia_id integer  NOT NULL,
    CONSTRAINT zajecia_klientow_pk PRIMARY KEY (zajecia_id,osoba_id)
) ;

-- foreign keys
-- Reference: Klienci_Oferta (table: Klienci)
ALTER TABLE Klienci ADD CONSTRAINT Klienci_Oferta
    FOREIGN KEY (oferta_id)
    REFERENCES Oferta (id);

-- Reference: Klienci_Osoba (table: Klienci)
ALTER TABLE Klienci ADD CONSTRAINT Klienci_Osoba
    FOREIGN KEY (osoba_id)
    REFERENCES Osoba (id);

-- Reference: Pracownicy_Osoba (table: Pracownicy)
ALTER TABLE Pracownicy ADD CONSTRAINT Pracownicy_Osoba
    FOREIGN KEY (osoba_id)
    REFERENCES Osoba (id);

-- Reference: Pracownicy_Pracownicy (table: Pracownicy)
ALTER TABLE Pracownicy ADD CONSTRAINT Pracownicy_Pracownicy
    FOREIGN KEY (przelozony)
    REFERENCES Pracownicy (osoba_id);

-- Reference: Sprzet_Oddzialy (table: Sprzet)
ALTER TABLE Sprzet ADD CONSTRAINT Sprzet_Oddzialy
    FOREIGN KEY (Oddzialy_id)
    REFERENCES Oddzialy (id);

-- Reference: Zajecia_Pracownicy (table: Zajecia)
ALTER TABLE Zajecia ADD CONSTRAINT Zajecia_Pracownicy
    FOREIGN KEY (Trener)
    REFERENCES Pracownicy (osoba_id);

-- Reference: Zajecia_sale (table: Zajecia)
ALTER TABLE Zajecia ADD CONSTRAINT Zajecia_sale
    FOREIGN KEY (sale_numer_sali)
    REFERENCES Sale (numer_sali);

-- Reference: pracownicy_oddzial_Oddzialy (table: pracownicy_oddzialy)
ALTER TABLE pracownicy_oddzialy ADD CONSTRAINT pracownicy_oddzial_Oddzialy
    FOREIGN KEY (Oddzialy_id)
    REFERENCES Oddzialy (id);

-- Reference: pracownicy_oddzial_Pracownicy (table: pracownicy_oddzialy)
ALTER TABLE pracownicy_oddzialy ADD CONSTRAINT pracownicy_oddzial_Pracownicy
    FOREIGN KEY (Pracownicy_id)
    REFERENCES Pracownicy (osoba_id);

-- Reference: sale_Oddzialy (table: Sale)
ALTER TABLE Sale ADD CONSTRAINT sale_Oddzialy
    FOREIGN KEY (Oddzialy_id)
    REFERENCES Oddzialy (id);

-- Reference: zajecia_klientow_Klienci (table: zajecia_klientow)
ALTER TABLE zajecia_klientow ADD CONSTRAINT zajecia_klientow_Klienci
    FOREIGN KEY (osoba_id)
    REFERENCES Klienci (osoba_id);

-- Reference: zajecia_klientow_Zajecia (table: zajecia_klientow)
ALTER TABLE zajecia_klientow ADD CONSTRAINT zajecia_klientow_Zajecia
    FOREIGN KEY (zajecia_id)
    REFERENCES Zajecia (id);

-- End of file.

