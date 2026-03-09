-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-01-15 17:29:00.889

-- tables
-- Table: Klienci
CREATE TABLE Klienci (
    osoba_id int  NOT NULL,
    oferta_id int  NULL,
    CONSTRAINT Klienci_pk PRIMARY KEY  (osoba_id)
);

-- Table: Oddzialy
CREATE TABLE Oddzialy (
    id int  NOT NULL,
    adress varchar(20)  NOT NULL,
    CONSTRAINT Oddzialy_pk PRIMARY KEY  (id)
);

-- Table: Oferta
CREATE TABLE Oferta (
    id int  NOT NULL,
    typ varchar(10)  NOT NULL,
    cena money  NOT NULL,
    limit int  NULL,
    CONSTRAINT Oferta_pk PRIMARY KEY  (id)
);

-- Table: Osoba
CREATE TABLE Osoba (
    id int  NOT NULL,
    imie varchar(30)  NOT NULL,
    nazwisko varchar(30)  NOT NULL,
    telefon char(9)  NOT NULL,
    adress varchar(20)  NOT NULL,
    CONSTRAINT Osoba_pk PRIMARY KEY  (id)
);

-- Table: Pracownicy
CREATE TABLE Pracownicy (
    Osoba_id int  NOT NULL,
    stanowisko varchar(20)  NOT NULL,
    przelozony int  NULL,
    pensja money  NOT NULL,
    CONSTRAINT Pracownicy_pk PRIMARY KEY  (Osoba_id)
);

-- Table: Sale
CREATE TABLE Sale (
    numer_sali varchar(10)  NOT NULL,
    Oddzialy_id int  NOT NULL,
    CONSTRAINT Sale_pk PRIMARY KEY  (numer_sali)
);

-- Table: Sprzet
CREATE TABLE Sprzet (
    id int  NOT NULL,
    Oddzialy_id int  NOT NULL,
    nazwa varchar(20)  NOT NULL,
    cena money  NOT NULL,
    CONSTRAINT Sprzet_pk PRIMARY KEY  (id,Oddzialy_id)
);

-- Table: Zajecia
CREATE TABLE Zajecia (
    id int  NOT NULL,
    data_i_godzina datetime  NOT NULL,
    typ varchar(20)  NOT NULL,
    Trener int  NOT NULL,
    sale_numer_sali varchar(10)  NOT NULL,
    CONSTRAINT Zajecia_pk PRIMARY KEY  (id)
);

-- Table: pracownicy_oddzialy
CREATE TABLE pracownicy_oddzialy (
    Pracownicy_id int  NOT NULL,
    Oddzialy_id int  NOT NULL,
    CONSTRAINT pracownicy_oddzialy_pk PRIMARY KEY  (Pracownicy_id,Oddzialy_id)
);

-- Table: zajecia_klientow
CREATE TABLE zajecia_klientow (
    zajecia_id int  NOT NULL,
    osoba_id int  NOT NULL,
    CONSTRAINT zajecia_klientow_pk PRIMARY KEY  (zajecia_id,osoba_id)
);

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
    FOREIGN KEY (Osoba_id)
    REFERENCES Osoba (id);

-- Reference: Pracownicy_Pracownicy (table: Pracownicy)
ALTER TABLE Pracownicy ADD CONSTRAINT Pracownicy_Pracownicy
    FOREIGN KEY (przelozony)
    REFERENCES Pracownicy (Osoba_id);

-- Reference: Sprzet_Oddzialy (table: Sprzet)
ALTER TABLE Sprzet ADD CONSTRAINT Sprzet_Oddzialy
    FOREIGN KEY (Oddzialy_id)
    REFERENCES Oddzialy (id);

-- Reference: Zajecia_Pracownicy (table: Zajecia)
ALTER TABLE Zajecia ADD CONSTRAINT Zajecia_Pracownicy
    FOREIGN KEY (Trener)
    REFERENCES Pracownicy (Osoba_id);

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
    REFERENCES Pracownicy (Osoba_id);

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

