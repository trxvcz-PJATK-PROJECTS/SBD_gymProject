-- TABLES

CREATE TABLE Osoba1 (
                       id int IDENTITY(1,1) NOT NULL,
                       imie varchar(30) NOT NULL,
                       nazwisko varchar(30) NOT NULL,
                       telefon char(9) NOT NULL,
                       adress varchar(20) NOT NULL,
                       CONSTRAINT Osoba1_pk PRIMARY KEY (id)
);

CREATE TABLE Oferta (
                        id int IDENTITY(1,1) NOT NULL,
                        typ varchar(10) NOT NULL,
                        cena money NOT NULL,
                        CONSTRAINT Oferta1_pk PRIMARY KEY (id)
);

CREATE TABLE Oddzialy (
                          id int IDENTITY(1,1) NOT NULL,
                          adress varchar(20) NOT NULL,
                          CONSTRAINT Oddzialy_pk PRIMARY KEY (id)
);

CREATE TABLE Klienci (
                         osoba_id int NOT NULL,
                         oferta_id int NULL,
                         CONSTRAINT Klienci_pk PRIMARY KEY (osoba_id)
);

CREATE TABLE Pracownicy (
                            Osoba_id int NOT NULL,
                            stanowisko varchar(20) NOT NULL,
                            przelozony int NULL,
                            pensja money NOT NULL,
                            CONSTRAINT Pracownicy_pk PRIMARY KEY (Osoba_id)
);

CREATE TABLE Sale (
                      numer_sali varchar(10) NOT NULL,
                      Oddzialy_id int NOT NULL,
                      CONSTRAINT Sale_pk PRIMARY KEY (numer_sali)
);

CREATE TABLE Sprzet (
                        id int IDENTITY(1,1) NOT NULL,
                        Oddzialy_id int NOT NULL,
                        nazwa varchar(20) NOT NULL,
                        cena money NOT NULL,
                        CONSTRAINT Sprzet_pk PRIMARY KEY (id, Oddzialy_id)
);

CREATE TABLE Zajecia (
                         id int IDENTITY(1,1) NOT NULL,
                         data_i_godzina datetime NOT NULL,
                         typ varchar(20) NOT NULL,
                         Trener int NOT NULL,
                         sale_numer_sali varchar(10) NOT NULL,
                         CONSTRAINT Zajecia_pk PRIMARY KEY (id)
);

CREATE TABLE pracownicy_oddzialy (
                                     Pracownicy_id int NOT NULL,
                                     Oddzialy_id int NOT NULL,
                                     CONSTRAINT pracownicy_oddzialy_pk PRIMARY KEY (Pracownicy_id, Oddzialy_id)
);

CREATE TABLE zajecia_klientow (
                                  zajecia_id int NOT NULL,
                                  osoba_id int NOT NULL,
                                  CONSTRAINT zajecia_klientow_pk PRIMARY KEY (zajecia_id, osoba_id)
);

-- FOREIGN KEYS

ALTER TABLE Klienci ADD CONSTRAINT Klienci_Oferta
    FOREIGN KEY (oferta_id) REFERENCES Oferta (id);

ALTER TABLE Klienci ADD CONSTRAINT Klienci_Osoba
    FOREIGN KEY (osoba_id) REFERENCES Osoba1 (id);

ALTER TABLE Pracownicy ADD CONSTRAINT Pracownicy_Osoba
    FOREIGN KEY (Osoba_id) REFERENCES Osoba1 (id);

ALTER TABLE Pracownicy ADD CONSTRAINT Pracownicy_Pracownicy
    FOREIGN KEY (przelozony) REFERENCES Pracownicy (Osoba_id);

ALTER TABLE Sprzet ADD CONSTRAINT Sprzet_Oddzialy
    FOREIGN KEY (Oddzialy_id) REFERENCES Oddzialy (id);

ALTER TABLE Zajecia ADD CONSTRAINT Zajecia_Pracownicy
    FOREIGN KEY (Trener) REFERENCES Pracownicy (Osoba_id);

ALTER TABLE Zajecia ADD CONSTRAINT Zajecia_sale
    FOREIGN KEY (sale_numer_sali) REFERENCES Sale (numer_sali);

ALTER TABLE pracownicy_oddzialy ADD CONSTRAINT pracownicy_oddzial_Oddzialy
    FOREIGN KEY (Oddzialy_id) REFERENCES Oddzialy (id);

ALTER TABLE pracownicy_oddzialy ADD CONSTRAINT pracownicy_oddzial_Pracownicy
    FOREIGN KEY (Pracownicy_id) REFERENCES Pracownicy (Osoba_id);

ALTER TABLE Sale ADD CONSTRAINT sale_Oddzialy
    FOREIGN KEY (Oddzialy_id) REFERENCES Oddzialy (id);

ALTER TABLE zajecia_klientow ADD CONSTRAINT zajecia_klientow_Klienci
    FOREIGN KEY (osoba_id) REFERENCES Klienci (osoba_id);

ALTER TABLE zajecia_klientow ADD CONSTRAINT zajecia_klientow_Zajecia
    FOREIGN KEY (zajecia_id) REFERENCES Zajecia (id);
