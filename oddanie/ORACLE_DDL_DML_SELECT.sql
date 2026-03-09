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


-- =========================
-- ORACLE DDL
-- =========================

-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-01-15 17:30:17.779

-- tables
-- Table: Klienci
CREATE TABLE Klienci
(
    osoba_id  integer NOT NULL,
    oferta_id integer NULL,
    CONSTRAINT Klienci_pk PRIMARY KEY (osoba_id)
);

-- Table: Oddzialy
CREATE TABLE Oddzialy
(
    id     integer      NOT NULL,
    adress varchar2(20) NOT NULL,
    CONSTRAINT Oddzialy_pk PRIMARY KEY (id)
);

-- Table: Oferta
CREATE TABLE Oferta
(
    id    integer      NOT NULL,
    typ   varchar2(10) NOT NULL,
    cena  number(6, 2) NOT NULL,
    limit integer      NULL,
    CONSTRAINT Oferta_pk PRIMARY KEY (id)
);

-- Table: Osoba
CREATE TABLE Osoba
(
    id       integer      NOT NULL,
    imie     varchar2(30) NOT NULL,
    nazwisko varchar2(30) NOT NULL,
    telefon  char(9)      NOT NULL,
    adress   varchar2(20) NOT NULL,
    CONSTRAINT Osoba_pk PRIMARY KEY (id)
);

-- Table: Pracownicy
CREATE TABLE Pracownicy
(
    osoba_id   integer      NOT NULL,
    stanowisko varchar2(20) NOT NULL,
    przelozony integer      NULL,
    pensja     number(6, 2) NOT NULL,
    CONSTRAINT Pracownicy_pk PRIMARY KEY (osoba_id)
);

-- Table: Sale
CREATE TABLE Sale
(
    numer_sali  varchar2(10) NOT NULL,
    Oddzialy_id integer      NOT NULL,
    CONSTRAINT Sale_pk PRIMARY KEY (numer_sali)
);

-- Table: Sprzet
CREATE TABLE Sprzet
(
    id          integer      NOT NULL,
    Oddzialy_id integer      NOT NULL,
    nazwa       varchar2(20) NOT NULL,
    cena        number(6, 2) NOT NULL,
    CONSTRAINT Sprzet_pk PRIMARY KEY (id, Oddzialy_id)
);

-- Table: Zajecia
CREATE TABLE Zajecia
(
    id              integer      NOT NULL,
    data_i_godzina  timestamp    NOT NULL,
    typ             varchar2(20) NOT NULL,
    Trener          integer      NOT NULL,
    sale_numer_sali varchar2(10) NOT NULL,
    CONSTRAINT Zajecia_pk PRIMARY KEY (id)
);

-- Table: pracownicy_oddzialy
CREATE TABLE pracownicy_oddzialy
(
    Pracownicy_id integer NOT NULL,
    Oddzialy_id   integer NOT NULL,
    CONSTRAINT pracownicy_oddzialy_pk PRIMARY KEY (Pracownicy_id, Oddzialy_id)
);

-- Table: zajecia_klientow
CREATE TABLE zajecia_klientow
(
    osoba_id   integer NOT NULL,
    zajecia_id integer NOT NULL,
    CONSTRAINT zajecia_klientow_pk PRIMARY KEY (zajecia_id, osoba_id)
);

-- foreign keys
-- Reference: Klienci_Oferta (table: Klienci)
ALTER TABLE Klienci
    ADD CONSTRAINT Klienci_Oferta
        FOREIGN KEY (oferta_id)
            REFERENCES Oferta (id);

-- Reference: Klienci_Osoba (table: Klienci)
ALTER TABLE Klienci
    ADD CONSTRAINT Klienci_Osoba
        FOREIGN KEY (osoba_id)
            REFERENCES Osoba (id);

-- Reference: Pracownicy_Osoba (table: Pracownicy)
ALTER TABLE Pracownicy
    ADD CONSTRAINT Pracownicy_Osoba
        FOREIGN KEY (osoba_id)
            REFERENCES Osoba (id);

-- Reference: Pracownicy_Pracownicy (table: Pracownicy)
ALTER TABLE Pracownicy
    ADD CONSTRAINT Pracownicy_Pracownicy
        FOREIGN KEY (przelozony)
            REFERENCES Pracownicy (osoba_id);

-- Reference: Sprzet_Oddzialy (table: Sprzet)
ALTER TABLE Sprzet
    ADD CONSTRAINT Sprzet_Oddzialy
        FOREIGN KEY (Oddzialy_id)
            REFERENCES Oddzialy (id);

-- Reference: Zajecia_Pracownicy (table: Zajecia)
ALTER TABLE Zajecia
    ADD CONSTRAINT Zajecia_Pracownicy
        FOREIGN KEY (Trener)
            REFERENCES Pracownicy (osoba_id);

-- Reference: Zajecia_sale (table: Zajecia)
ALTER TABLE Zajecia
    ADD CONSTRAINT Zajecia_sale
        FOREIGN KEY (sale_numer_sali)
            REFERENCES Sale (numer_sali);

-- Reference: pracownicy_oddzial_Oddzialy (table: pracownicy_oddzialy)
ALTER TABLE pracownicy_oddzialy
    ADD CONSTRAINT pracownicy_oddzial_Oddzialy
        FOREIGN KEY (Oddzialy_id)
            REFERENCES Oddzialy (id);

-- Reference: pracownicy_oddzial_Pracownicy (table: pracownicy_oddzialy)
ALTER TABLE pracownicy_oddzialy
    ADD CONSTRAINT pracownicy_oddzial_Pracownicy
        FOREIGN KEY (Pracownicy_id)
            REFERENCES Pracownicy (osoba_id);

-- Reference: sale_Oddzialy (table: Sale)
ALTER TABLE Sale
    ADD CONSTRAINT sale_Oddzialy
        FOREIGN KEY (Oddzialy_id)
            REFERENCES Oddzialy (id);

-- Reference: zajecia_klientow_Klienci (table: zajecia_klientow)
ALTER TABLE zajecia_klientow
    ADD CONSTRAINT zajecia_klientow_Klienci
        FOREIGN KEY (osoba_id)
            REFERENCES Klienci (osoba_id);

-- Reference: zajecia_klientow_Zajecia (table: zajecia_klientow)
ALTER TABLE zajecia_klientow
    ADD CONSTRAINT zajecia_klientow_Zajecia
        FOREIGN KEY (zajecia_id)
            REFERENCES Zajecia (id);

-- End of file.






-- =========================
-- ORACLE DML
-- =========================

DELETE FROM zajecia_klientow      WHERE 1 = 1;
DELETE FROM pracownicy_oddzialy   WHERE 1 = 1;
DELETE FROM Zajecia              WHERE 1 = 1;
DELETE FROM Klienci              WHERE 1 = 1;
DELETE FROM Sprzet               WHERE 1 = 1;
DELETE FROM Sale                 WHERE 1 = 1;
DELETE FROM Pracownicy           WHERE 1 = 1;
DELETE FROM Oddzialy             WHERE 1 = 1;
DELETE FROM Oferta               WHERE 1 = 1;
DELETE FROM Osoba               WHERE 1 = 1;



-- Osoba
INSERT ALL
    INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (1, 'Piotr', 'Kowalski', '502345678', 'Ul. Kwiatowa 5')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (2, 'Anna', 'Nowak', '601234567', 'Ul. Lipowa 12')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (3, 'Marek', 'Wójcik', '698765432', 'Ul. Słoneczna 3')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (4, 'Katarzyna', 'Wiśniewska', '512345679', 'Ul. Leśna 8')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (5, 'Tomasz', 'Kowalczyk', '503456780', 'Ul. Długa 20')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (6, 'Ewa', 'Wojciechowska', '604567891', 'Ul. Krótka 7')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (7, 'Łukasz', 'Kaminski', '512678901', 'Ul. Polna 14')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (8, 'Małgorzata', 'Piotrowska', '507890123', 'Ul. Miodowa 9')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (9, 'Paweł', 'Grabowski', '600123456', 'Ul. Górska 11')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (10, 'Natalia', 'Zielińska', '509234567', 'Ul. Wiosenna 2')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (11, 'Michał', 'Szymański', '605345678', 'Ul. Letnia 6')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (12, 'Agnieszka', 'Woźniak', '506456789', 'Ul. Jesienna 4')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (13, 'Jakub', 'Lewandowski', '501234569', 'Ul. Brzozowa 10')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (14, 'Zuzanna', 'Majewska', '602345679', 'Ul. Modrzewiowa 7')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (15, 'Grzegorz', 'Król', '703456780', 'Ul. Dębowa 15')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (16, 'Dorota', 'Kwiatkowska', '804567892', 'Ul. Różana 4')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (17, 'Adrian', 'Jankowski', '905678903', 'Ul. Piaskowa 22')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (18, 'Monika', 'Piasecka', '506789014', 'Ul. Cicha 3')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (19, 'Daniel', 'Zalewski', '607890125', 'Ul. Złota 18')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (20, 'Joanna', 'Wróbel', '708901236', 'Ul. Wilcza 21')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (21, 'Artur', 'Szczepański', '809012347', 'Ul. Leśnicza 9')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (22, 'Marta', 'Chmielewska', '901123458', 'Ul. Szafirowa 11')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (23, 'Paweł', 'Malinowski', '512234569', 'Ul. Turkusowa 2')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (24, 'Karolina', 'Bąk', '613345670', 'Ul. Koralowa 14')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (25, 'Sebastian', 'Czarnecki', '714456781', 'Ul. Bursztynowa 5')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (26, 'Natalia', 'Wilk', '815567892', 'Ul. Granitowa 6')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (27, 'Radosław', 'Zajączkowski', '916678903', 'Ul. Malinowa 8')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (28, 'Agata', 'Lis', '517789014', 'Ul. Gołębia 19')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (29, 'Łukasz', 'Górski', '618890125', 'Ul. Gnieznienska 2')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (30, 'Kinga', 'Marciniak', '719901236', 'Ul. Lniana 12')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (31, 'Przemysław', 'Sadowski', '820012347', 'Ul. Witosa 16')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (32, 'Olga', 'Baran', '921123458', 'Ul. Pawia 13')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (33, 'Daniel', 'Nowicki', '530123456', 'Ul. Krucza 3')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (34, 'Monika', 'Maj', '531234567', 'Ul. Kasztanowa 14')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (35, 'Paweł', 'Jasiński', '532345678', 'Ul. Kamienna 6')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (36, 'Agnieszka', 'Raj', '533456789', 'Ul. Wrzosowa 9')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (37, 'Tomasz', 'Włodarczyk', '534567890', 'Ul. Sadowa 1')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (38, 'Ewa', 'Pawlak', '535678901', 'Ul. Żytnia 5')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (39, 'Krzysztof', 'Borkowski', '536789012', 'Ul. Słowicza 7')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (40, 'Marta', 'Sobczak', '537890123', 'Ul. Polna 19')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (41, 'Łukasz', 'Krzewski', '538901234', 'Ul. Zielona 2')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (42, 'Anna', 'Olejnik', '539012345', 'Ul. Przyjemna 8')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (43, 'Michał', 'Barczak', '540123456', 'Ul. Brzozowa 12')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (44, 'Katarzyna', 'Leśniewska', '541234567', 'Ul. Jeziorna 4')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (45, 'Robert', 'Czerwiński', '542345678', 'Ul. Kamykowa 16')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (46, 'Joanna', 'Michalik', '543456789', 'Ul. Krucza 11')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (47, 'Paweł', 'Wojciechowski', '544567890', 'Ul. Lipowa 18')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (48, 'Elżbieta', 'Mazur', '545678901', 'Ul. Dębowa 20')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (49, 'Grzegorz', 'Bieniek', '546789012', 'Ul. Strumykowa 2')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (50, 'Justyna', 'Zięba', '547890123', 'Ul. Lecznicza 14')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (51, 'Paweł', 'Domański', '548901234', 'Ul. Ogrodowa 21')
INTO Osoba (id, imie, nazwisko, telefon, adress) VALUES (52, 'Barbara', 'Jaworska', '549012345', 'Ul. Polna 30')
SELECT 1 FROM DUAL;

-- Oferta
INSERT ALL
    INTO Oferta (id, typ, cena, limit) VALUES (1, 'premium', 200.00,NULL)
INTO Oferta (id, typ, cena, limit) VALUES (2, 'gold', 120.00,5)
INTO Oferta (id, typ, cena,limit ) VALUES (3, 'normal', 75.50,3)
SELECT 1 FROM DUAL;

-- Oddzialy
INSERT ALL
    INTO Oddzialy (id, adress) VALUES (1, 'Ul. Warszawska 10')
INTO Oddzialy (id, adress) VALUES (2, 'Ul. Krakowska 5')
INTO Oddzialy (id, adress) VALUES (3, 'Ul. Gdańska 12')
INTO Oddzialy (id, adress) VALUES (4, 'Ul. Poznańska 8')
INTO Oddzialy (id, adress) VALUES (5, 'Ul. Wrocławska 3')
SELECT 1 FROM DUAL;

-- Sale
INSERT ALL
    INTO Sale (numer_sali, Oddzialy_id) VALUES ('Sala1', 1)
INTO Sale (numer_sali, Oddzialy_id) VALUES ('Sala2', 2)
INTO Sale (numer_sali, Oddzialy_id) VALUES ('Sala3', 3)
INTO Sale (numer_sali, Oddzialy_id) VALUES ('Sala4', 4)
INTO Sale (numer_sali, Oddzialy_id) VALUES ('Sala5', 5)
SELECT 1 FROM DUAL;

-- Sprzet
INSERT ALL
    INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (1, 1, 'Bieżnia', 3500.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (2, 1, 'Rowerek stacjonarny', 1200.50)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (3, 2, 'Hantle zestaw', 800.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (4, 2, 'Ławka treningowa', 950.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (5, 3, 'Orbitrek', 2800.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (6, 3, 'Stepper', 1100.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (7, 4, 'Atlas wielofunkcyjny', 4500.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (8, 4, 'Trenażer wioslarski', 2600.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (9, 5, 'Maszyna Smitha', 4000.00)
INTO Sprzet (id, Oddzialy_id, nazwa, cena) VALUES (10, 5, 'Ławka rwąca', 1050.00)
SELECT 1 FROM DUAL;

-- Pracownicy
INSERT ALL
    INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (5, 'Kierownik', NULL, 5800.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (1, 'Trener', 5, 4200.50)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (33, 'Trener', 5, 4200.50)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (2, 'Recepcjonista', 5, 3200.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (39, 'Recepcjonista', 5, 3200.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (3, 'Instruktor', 1, 3900.75)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (43, 'Instruktor', 1, 3900.75)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (4, 'Sprzątacz', 2, 2800.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (48, 'Sprzątacz', 2, 2800.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (36, 'Trener', 5, 4200.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (41, 'Recepcjonista', 5, 3100.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (38, 'Instruktor', 36, 3800.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (6, 'Kierownik', NULL, 6000.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (7, 'Trener', 6, 4100.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (8, 'Trener', 6, 4150.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (9, 'Recepcjonista', 6, 3000.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (10, 'Recepcjonista', 6, 3100.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (11, 'Instruktor', 7, 3800.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (12, 'Instruktor', 8, 3850.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (34, 'Sprzątacz', 9, 2700.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (35, 'Sprzątacz', 10, 2750.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (37, 'Trener', 6, 4250.00)
INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES (40, 'Instruktor', 37, 3850.00)
SELECT 1 FROM DUAL;

-- pracownicy_oddzialy
INSERT ALL
    INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (7, 1)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (7, 2)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (8, 1)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (8, 2)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (9, 1)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (9, 2)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (10, 1)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (10, 2)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (37, 1)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (37, 2)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (1, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (1, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (33, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (33, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (2, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (2, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (39, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (39, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (36, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (36, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (41, 3)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (41, 4)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (5, 5)
INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES (34, 5)
SELECT 1 FROM DUAL;

-- Klienci
INSERT ALL
    INTO Klienci (osoba_id, Oferta_id) VALUES (17, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (18, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (19, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (20, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (21, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (22, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (23, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (24, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (25, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (26, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (27, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (28, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (29, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (30, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (31, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (32, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (42, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (45, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (46, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (47, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (49, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (50, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (51, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (52, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (2, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (39, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (9, 3)
INTO Klienci (osoba_id, Oferta_id) VALUES (4, 1)
INTO Klienci (osoba_id, Oferta_id) VALUES (48, 2)
INTO Klienci (osoba_id, Oferta_id) VALUES (34, 3)
SELECT 1 FROM DUAL;

-- Zajecia
INSERT ALL
    INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (1, TO_TIMESTAMP('2025-06-07 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 7, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (2, TO_TIMESTAMP('2025-06-07 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 7, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (3, TO_TIMESTAMP('2025-06-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 7, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (4, TO_TIMESTAMP('2025-06-08 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 7, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (5, TO_TIMESTAMP('2025-06-07 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 8, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (6, TO_TIMESTAMP('2025-06-07 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 8, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (7, TO_TIMESTAMP('2025-06-08 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 8, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (8, TO_TIMESTAMP('2025-06-08 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 8, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (9, TO_TIMESTAMP('2025-06-07 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 37, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (10, TO_TIMESTAMP('2025-06-07 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 37, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (11, TO_TIMESTAMP('2025-06-08 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 37, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (12, TO_TIMESTAMP('2025-06-08 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 37, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (13, TO_TIMESTAMP('2025-06-07 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 40, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (14, TO_TIMESTAMP('2025-06-07 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 40, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (15, TO_TIMESTAMP('2025-06-08 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 40, 'Sala2')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (16, TO_TIMESTAMP('2025-06-08 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 40, 'Sala1')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (17, TO_TIMESTAMP('2025-06-07 08:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 1, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (18, TO_TIMESTAMP('2025-06-07 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 1, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (19, TO_TIMESTAMP('2025-06-08 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 1, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (20, TO_TIMESTAMP('2025-06-08 17:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 1, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (21, TO_TIMESTAMP('2025-06-07 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 33, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (22, TO_TIMESTAMP('2025-06-07 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 33, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (23, TO_TIMESTAMP('2025-06-08 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 33, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (24, TO_TIMESTAMP('2025-06-08 18:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 33, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (25, TO_TIMESTAMP('2025-06-07 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 3, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (26, TO_TIMESTAMP('2025-06-07 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 3, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (27, TO_TIMESTAMP('2025-06-08 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 3, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (28, TO_TIMESTAMP('2025-06-08 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 3, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (29, TO_TIMESTAMP('2025-06-07 07:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 43, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (30, TO_TIMESTAMP('2025-06-07 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 43, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (31, TO_TIMESTAMP('2025-06-08 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 43, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (32, TO_TIMESTAMP('2025-06-08 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 43, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (33, TO_TIMESTAMP('2025-06-07 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 36, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (34, TO_TIMESTAMP('2025-06-07 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 36, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (35, TO_TIMESTAMP('2025-06-08 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 36, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (36, TO_TIMESTAMP('2025-06-08 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Spinning', 36, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (37, TO_TIMESTAMP('2025-06-07 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aerobik', 38, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (38, TO_TIMESTAMP('2025-06-07 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Crossfit', 38, 'Sala4')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (39, TO_TIMESTAMP('2025-06-08 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pilates', 38, 'Sala3')
INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali) VALUES (40, TO_TIMESTAMP('2025-06-08 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Yoga', 38, 'Sala4')
SELECT 1 FROM DUAL;

-- zajecia_klientow (2 paczki po 60)
INSERT ALL
    INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (29, 19)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (29, 17)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (29, 25)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (29, 42)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 30)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 17)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 23)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 48)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 2)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (14, 49)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (20, 46)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (20, 27)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (20, 17)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (34, 48)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (34, 49)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (34, 17)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (10, 29)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (10, 18)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (10, 32)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (30, 48)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (30, 18)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (30, 34)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (11, 18)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (11, 32)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (31, 18)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (31, 32)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (7, 47)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (7, 21)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (7, 19)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (7, 27)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (7, 52)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (26, 45)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (26, 20)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (4, 32)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (4, 26)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (4, 20)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (4, 30)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (4, 39)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (27, 4)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (27, 50)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (27, 20)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (27, 24)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (37, 28)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (37, 22)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (37, 51)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (37, 20)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (8, 21)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (8, 9)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (8, 42)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (8, 28)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (8, 52)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (33, 4)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (33, 31)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (33, 45)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (33, 21)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (33, 49)
SELECT 1 FROM DUAL;

INSERT ALL
    INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (39, 4)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (39, 51)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (39, 26)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (39, 21)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (39, 39)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (15, 4)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (15, 22)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (22, 39)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (22, 27)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (22, 23)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (21, 46)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (21, 24)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (36, 25)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (36, 24)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6, 50)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6, 22)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6, 42)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6, 27)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (6, 25)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (18, 26)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (40, 2)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (40, 28)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (40, 45)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (23, 29)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (23, 30)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (23, 50)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (16, 30)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (16, 47)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (17, 31)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (17, 34)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (17, 9)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (19, 31)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (19, 52)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (24, 48)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (24, 42)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (28, 39)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (28, 47)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (28, 34)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (28, 45)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1, 46)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1, 51)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1, 29)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1, 2)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (1, 52)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2, 51)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2, 29)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2, 24)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2, 19)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (2, 49)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (32, 50)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (38, 2)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (9, 19)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (9, 9)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (9, 26)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (3, 34)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (3, 31)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (3, 23)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (3, 9)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (3, 25)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5, 46)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5, 47)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5, 22)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5, 23)
INTO zajecia_klientow (zajecia_id, osoba_id) VALUES (5, 28)
SELECT 1 FROM DUAL;


COMMIT;



-- =========================
-- ORACLE zapytania
-- =========================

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
WHERE z.data_i_godzina >= TO_DATE('2025-06-07','YYYY-MM-DD') AND z.data_i_godzina <  TO_DATE('2025-06-08','YYYY-MM-DD')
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
WHERE z.data_i_godzina >= TO_DATE('2025-06-07','YYYY-MM-DD') AND z.data_i_godzina <  TO_DATE('2025-06-08','YYYY-MM-DD')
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

