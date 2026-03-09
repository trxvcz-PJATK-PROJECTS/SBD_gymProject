-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-01-15 17:29:00.889
-- foreign keys
ALTER TABLE Klienci DROP CONSTRAINT Klienci_Oferta;
ALTER TABLE Klienci DROP CONSTRAINT Klienci_Osoba;
ALTER TABLE Pracownicy DROP CONSTRAINT Pracownicy_Osoba;
ALTER TABLE Pracownicy DROP CONSTRAINT Pracownicy_Pracownicy;
ALTER TABLE Sprzet DROP CONSTRAINT Sprzet_Oddzialy;
ALTER TABLE Zajecia DROP CONSTRAINT Zajecia_Pracownicy;
ALTER TABLE Zajecia DROP CONSTRAINT Zajecia_sale;
ALTER TABLE pracownicy_oddzialy DROP CONSTRAINT pracownicy_oddzial_Oddzialy;
ALTER TABLE pracownicy_oddzialy DROP CONSTRAINT pracownicy_oddzial_Pracownicy;
ALTER TABLE Sale DROP CONSTRAINT sale_Oddzialy;
ALTER TABLE zajecia_klientow DROP CONSTRAINT zajecia_klientow_Klienci;
ALTER TABLE zajecia_klientow DROP CONSTRAINT zajecia_klientow_Zajecia;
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
-- MSSQL (SQL Server) DDL
-- =========================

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
    id int identity NOT NULL,
    adress varchar(20)  NOT NULL,
    CONSTRAINT Oddzialy_pk PRIMARY KEY  (id)
);

-- Table: Oferta
CREATE TABLE Oferta (
    id int identity NOT NULL,
    typ varchar(10)  NOT NULL,
    cena money  NOT NULL,
    limit int  NULL,
    CONSTRAINT Oferta_pk PRIMARY KEY  (id)
);

-- Table: Osoba
CREATE TABLE Osoba (
    id int identity NOT NULL,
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
    id int identity NOT NULL,
    Oddzialy_id int  NOT NULL,
    nazwa varchar(20)  NOT NULL,
    cena money  NOT NULL,
    CONSTRAINT Sprzet_pk PRIMARY KEY  (id,Oddzialy_id)
);

-- Table: Zajecia
CREATE TABLE Zajecia (
    id int identity NOT NULL,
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

-- =========================
-- MSSQL (SQL Server) DML
-- =========================
BEGIN TRAN;

DELETE FROM zajecia_klientow      WHERE 1 = 1;
DELETE FROM pracownicy_oddzialy   WHERE 1 = 1;
DELETE FROM Zajecia              WHERE 1 = 1;
DELETE FROM Klienci              WHERE 1 = 1;
DELETE FROM Sprzet               WHERE 1 = 1;
DELETE FROM Sale                 WHERE 1 = 1;
DELETE FROM Pracownicy           WHERE 1 = 1;

DELETE FROM Oddzialy             WHERE 1 = 1;
DELETE FROM Oferta               WHERE 1 = 1;
DELETE FROM Osoba              WHERE 1 = 1;

COMMIT;

BEGIN TRAN;


-- Osoba
SET IDENTITY_INSERT Osoba ON;
INSERT INTO Osoba (id, imie, nazwisko, telefon, adress)VALUES
                                                           (1, N'Piotr', N'Kowalski', '502345678', N'Ul. Kwiatowa 5'),
                                                           (2, N'Anna', N'Nowak', '601234567', N'Ul. Lipowa 12'),
                                                           (3, N'Marek', N'Wójcik', '698765432', N'Ul. Słoneczna 3'),
                                                           (4, N'Katarzyna', N'Wiśniewska', '512345679', N'Ul. Leśna 8'),
                                                           (5, N'Tomasz', N'Kowalczyk', '503456780', N'Ul. Długa 20'),
                                                           (6, N'Ewa', N'Wojciechowska', '604567891', N'Ul. Krótka 7'),
                                                           (7, N'Łukasz', N'Kaminski', '512678901', N'Ul. Polna 14'),
                                                           (8, N'Małgorzata', N'Piotrowska', '507890123', N'Ul. Miodowa 9'),
                                                           (9, N'Paweł', N'Grabowski', '600123456', N'Ul. Górska 11'),
                                                           (10, N'Natalia', N'Zielińska', '509234567', N'Ul. Wiosenna 2'),
                                                           (11, N'Michał', N'Szymański', '605345678', N'Ul. Letnia 6'),
                                                           (12, N'Agnieszka', N'Woźniak', '506456789', N'Ul. Jesienna 4'),
                                                           (13, N'Jakub', N'Lewandowski', '501234569', N'Ul. Brzozowa 10'),
                                                           (14, N'Zuzanna', N'Majewska', '602345679', N'Ul. Modrzewiowa 7'),
                                                           (15, N'Grzegorz', N'Król', '703456780', N'Ul. Dębowa 15'),
                                                           (16, N'Dorota', N'Kwiatkowska', '804567892', N'Ul. Różana 4'),
                                                           (17, N'Adrian', N'Jankowski', '905678903', N'Ul. Piaskowa 22'),
                                                           (18, N'Monika', N'Piasecka', '506789014', N'Ul. Cicha 3'),
                                                           (19, N'Daniel', N'Zalewski', '607890125', N'Ul. Złota 18'),
                                                           (20, N'Joanna', N'Wróbel', '708901236', N'Ul. Wilcza 21'),
                                                           (21, N'Artur', N'Szczepański', '809012347', N'Ul. Leśnicza 9'),
                                                           (22, N'Marta', N'Chmielewska', '901123458', N'Ul. Szafirowa 11'),
                                                           (23, N'Paweł', N'Malinowski', '512234569', N'Ul. Turkusowa 2'),
                                                           (24, N'Karolina', N'Bąk', '613345670', N'Ul. Koralowa 14'),
                                                           (25, N'Sebastian', N'Czarnecki', '714456781', N'Ul. Bursztynowa 5'),
                                                           (26, N'Natalia', N'Wilk', '815567892', N'Ul. Granitowa 6'),
                                                           (27, N'Radosław', N'Zajączkowski', '916678903', N'Ul. Malinowa 8'),
                                                           (28, N'Agata', N'Lis', '517789014', N'Ul. Gołębia 19'),
                                                           (29, N'Łukasz', N'Górski', '618890125', N'Ul. Gnieznienska 2'),
                                                           (30, N'Kinga', N'Marciniak', '719901236', N'Ul. Lniana 12'),
                                                           (31, N'Przemysław', N'Sadowski', '820012347', N'Ul. Witosa 16'),
                                                           (32, N'Olga', N'Baran', '921123458', N'Ul. Pawia 13'),
                                                           (33, N'Daniel', N'Nowicki', '530123456', N'Ul. Krucza 3'),
                                                           (34, N'Monika', N'Maj', '531234567', N'Ul. Kasztanowa 14'),
                                                           (35, N'Paweł', N'Jasiński', '532345678', N'Ul. Kamienna 6'),
                                                           (36, N'Agnieszka', N'Raj', '533456789', N'Ul. Wrzosowa 9'),
                                                           (37, N'Tomasz', N'Włodarczyk', '534567890', N'Ul. Sadowa 1'),
                                                           (38, N'Ewa', N'Pawlak', '535678901', N'Ul. Żytnia 5'),
                                                           (39, N'Krzysztof', N'Borkowski', '536789012', N'Ul. Słowicza 7'),
                                                           (40, N'Marta', N'Sobczak', '537890123', N'Ul. Polna 19'),
                                                           (41, N'Łukasz', N'Krzewski', '538901234', N'Ul. Zielona 2'),
                                                           (42, N'Anna', N'Olejnik', '539012345', N'Ul. Przyjemna 8'),
                                                           (43, N'Michał', N'Barczak', '540123456', N'Ul. Brzozowa 12'),
                                                           (44, N'Katarzyna', N'Leśniewska', '541234567', N'Ul. Jeziorna 4'),
                                                           (45, N'Robert', N'Czerwiński', '542345678', N'Ul. Kamykowa 16'),
                                                           (46, N'Joanna', N'Michalik', '543456789', N'Ul. Krucza 11'),
                                                           (47, N'Paweł', N'Wojciechowski', '544567890', N'Ul. Lipowa 18'),
                                                           (48, N'Elżbieta', N'Mazur', '545678901', N'Ul. Dębowa 20'),
                                                           (49, N'Grzegorz', N'Bieniek', '546789012', N'Ul. Strumykowa 2'),
                                                           (50, N'Justyna', N'Zięba', '547890123', N'Ul. Lecznicza 14'),
                                                           (51, N'Paweł', N'Domański', '548901234', N'Ul. Ogrodowa 21'),
                                                           (52, N'Barbara', N'Jaworska', '549012345', N'Ul. Polna 30');
SET IDENTITY_INSERT Osoba OFF;

-- Oferta
SET IDENTITY_INSERT Oferta ON;
INSERT INTO Oferta (id, typ, cena,limit)VALUES
                                            (2, N'gold', 120.00,5),
                                            (1, N'premium', 200.00,NULL),
                                            (3, N'normal', 75.50,3);
SET IDENTITY_INSERT Oferta OFF;

-- Oddzialy
SET IDENTITY_INSERT Oddzialy ON;
INSERT INTO Oddzialy (id, adress)VALUES
                                     (1, N'Ul. Warszawska 10'),
                                     (2, N'Ul. Krakowska 5'),
                                     (3, N'Ul. Gdańska 12'),
                                     (4, N'Ul. Poznańska 8'),
                                     (5, N'Ul. Wrocławska 3');
SET IDENTITY_INSERT Oddzialy OFF;

-- Sale
INSERT INTO Sale (numer_sali, Oddzialy_id) VALUES
                                               (N'Sala1', 1),
                                               (N'Sala2', 2),
                                               (N'Sala3', 3),
                                               (N'Sala4', 4),
                                               (N'Sala5', 5);

-- Sprzet
SET IDENTITY_INSERT Sprzet ON;
INSERT INTO Sprzet (id, Oddzialy_id, nazwa, cena)VALUES
                                                     (1, 1, N'Bieżnia', 3500.00),
                                                     (2, 1, N'Rowerek stacjonarny', 1200.50),
                                                     (3, 2, N'Hantle zestaw', 800.00),
                                                     (4, 2, N'Ławka treningowa', 950.00),
                                                     (5, 3, N'Orbitrek', 2800.00),
                                                     (6, 3, N'Stepper', 1100.00),
                                                     (7, 4, N'Atlas wielofunkcyjny', 4500.00),
                                                     (8, 4, N'Trenażer wioslarski', 2600.00),
                                                     (9, 5, N'Maszyna Smitha', 4000.00),
                                                     (10, 5, N'Ławka rwąca', 1050.00);
SET IDENTITY_INSERT Sprzet OFF;

-- Pracownicy
INSERT INTO Pracownicy (osoba_id, stanowisko, przelozony, pensja) VALUES
                                                                      (5, N'Kierownik', NULL, 5800.00),
                                                                      (1, N'Trener', 5, 4200.50),
                                                                      (33, N'Trener', 5, 4200.50),
                                                                      (2, N'Recepcjonista', 5, 3200.00),
                                                                      (39, N'Recepcjonista', 5, 3200.00),
                                                                      (3, N'Instruktor', 1, 3900.75),
                                                                      (43, N'Instruktor', 1, 3900.75),
                                                                      (4, N'Sprzątacz', 2, 2800.00),
                                                                      (48, N'Sprzątacz', 2, 2800.00),
                                                                      (36, N'Trener', 5, 4200.00),
                                                                      (41, N'Recepcjonista', 5, 3100.00),
                                                                      (38, N'Instruktor', 36, 3800.00),
                                                                      (6, N'Kierownik', NULL, 6000.00),
                                                                      (7, N'Trener', 6, 4100.00),
                                                                      (8, N'Trener', 6, 4150.00),
                                                                      (9, N'Recepcjonista', 6, 3000.00),
                                                                      (10, N'Recepcjonista', 6, 3100.00),
                                                                      (11, N'Instruktor', 7, 3800.00),
                                                                      (12, N'Instruktor', 8, 3850.00),
                                                                      (34, N'Sprzątacz', 9, 2700.00),
                                                                      (35, N'Sprzątacz', 10, 2750.00),
                                                                      (37, N'Trener', 6, 4250.00),
                                                                      (40, N'Instruktor', 37, 3850.00);

-- pracownicy_oddzialy
INSERT INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id) VALUES
                                                                 (7, 1),
                                                                 (7, 2),
                                                                 (8, 1),
                                                                 (8, 2),
                                                                 (9, 1),
                                                                 (9, 2),
                                                                 (10, 1),
                                                                 (10, 2),
                                                                 (37, 1),
                                                                 (37, 2),
                                                                 (1, 3),
                                                                 (1, 4),
                                                                 (33, 3),
                                                                 (33, 4),
                                                                 (2, 3),
                                                                 (2, 4),
                                                                 (39, 3),
                                                                 (39, 4),
                                                                 (36, 3),
                                                                 (36, 4),
                                                                 (41, 3),
                                                                 (41, 4),
                                                                 (5, 5),
                                                                 (34, 5);

-- Klienci
INSERT INTO Klienci (osoba_id, Oferta_id) VALUES
                                              (17, 1),
                                              (18, 2),
                                              (19, 3),
                                              (20, 1),
                                              (21, 2),
                                              (22, 3),
                                              (23, 1),
                                              (24, 2),
                                              (25, 3),
                                              (26, 1),
                                              (27, 2),
                                              (28, 3),
                                              (29, 1),
                                              (30, 2),
                                              (31, 3),
                                              (32, 1),
                                              (42, 2),
                                              (45, 3),
                                              (46, 1),
                                              (47, 2),
                                              (49, 3),
                                              (50, 1),
                                              (51, 2),
                                              (52, 3),
                                              (2, 1),
                                              (39, 2),
                                              (9, 3),
                                              (4, 1),
                                              (48, 2),
                                              (34, 3);

-- Zajecia
SET IDENTITY_INSERT Zajecia ON;
INSERT INTO Zajecia (id, data_i_godzina, typ, Trener, sale_numer_sali)VALUES
                                                                          (1, CAST('2025-06-07 09:00:00' AS datetime2), N'Pilates', 7, N'Sala1'),
                                                                          (2, CAST('2025-06-07 18:00:00' AS datetime2), N'Yoga', 7, N'Sala2'),
                                                                          (3, CAST('2025-06-08 10:00:00' AS datetime2), N'Spinning', 7, N'Sala1'),
                                                                          (4, CAST('2025-06-08 17:00:00' AS datetime2), N'Aerobik', 7, N'Sala2'),
                                                                          (5, CAST('2025-06-07 08:00:00' AS datetime2), N'Crossfit', 8, N'Sala1'),
                                                                          (6, CAST('2025-06-07 19:00:00' AS datetime2), N'Pilates', 8, N'Sala2'),
                                                                          (7, CAST('2025-06-08 11:00:00' AS datetime2), N'Yoga', 8, N'Sala1'),
                                                                          (8, CAST('2025-06-08 16:00:00' AS datetime2), N'Spinning', 8, N'Sala2'),
                                                                          (9, CAST('2025-06-07 07:00:00' AS datetime2), N'Aerobik', 37, N'Sala2'),
                                                                          (10, CAST('2025-06-07 20:00:00' AS datetime2), N'Crossfit', 37, N'Sala1'),
                                                                          (11, CAST('2025-06-08 12:00:00' AS datetime2), N'Pilates', 37, N'Sala2'),
                                                                          (12, CAST('2025-06-08 15:00:00' AS datetime2), N'Yoga', 37, N'Sala1'),
                                                                          (13, CAST('2025-06-07 13:00:00' AS datetime2), N'Spinning', 40, N'Sala1'),
                                                                          (14, CAST('2025-06-07 17:00:00' AS datetime2), N'Aerobik', 40, N'Sala2'),
                                                                          (15, CAST('2025-06-08 09:00:00' AS datetime2), N'Pilates', 40, N'Sala2'),
                                                                          (16, CAST('2025-06-08 18:00:00' AS datetime2), N'Yoga', 40, N'Sala1'),
                                                                          (17, CAST('2025-06-07 08:30:00' AS datetime2), N'Yoga', 1, N'Sala3'),
                                                                          (18, CAST('2025-06-07 15:30:00' AS datetime2), N'Pilates', 1, N'Sala4'),
                                                                          (19, CAST('2025-06-08 10:30:00' AS datetime2), N'Spinning', 1, N'Sala3'),
                                                                          (20, CAST('2025-06-08 17:30:00' AS datetime2), N'Aerobik', 1, N'Sala4'),
                                                                          (21, CAST('2025-06-07 09:30:00' AS datetime2), N'Crossfit', 33, N'Sala3'),
                                                                          (22, CAST('2025-06-07 16:30:00' AS datetime2), N'Pilates', 33, N'Sala4'),
                                                                          (23, CAST('2025-06-08 11:30:00' AS datetime2), N'Yoga', 33, N'Sala3'),
                                                                          (24, CAST('2025-06-08 18:30:00' AS datetime2), N'Spinning', 33, N'Sala4'),
                                                                          (25, CAST('2025-06-07 12:00:00' AS datetime2), N'Aerobik', 3, N'Sala3'),
                                                                          (26, CAST('2025-06-07 19:00:00' AS datetime2), N'Crossfit', 3, N'Sala4'),
                                                                          (27, CAST('2025-06-08 13:00:00' AS datetime2), N'Pilates', 3, N'Sala3'),
                                                                          (28, CAST('2025-06-08 20:00:00' AS datetime2), N'Yoga', 3, N'Sala4'),
                                                                          (29, CAST('2025-06-07 07:30:00' AS datetime2), N'Spinning', 43, N'Sala3'),
                                                                          (30, CAST('2025-06-07 14:30:00' AS datetime2), N'Aerobik', 43, N'Sala4'),
                                                                          (31, CAST('2025-06-08 09:30:00' AS datetime2), N'Pilates', 43, N'Sala3'),
                                                                          (32, CAST('2025-06-08 16:30:00' AS datetime2), N'Yoga', 43, N'Sala4'),
                                                                          (33, CAST('2025-06-07 10:00:00' AS datetime2), N'Crossfit', 36, N'Sala3'),
                                                                          (34, CAST('2025-06-07 17:00:00' AS datetime2), N'Pilates', 36, N'Sala4'),
                                                                          (35, CAST('2025-06-08 11:00:00' AS datetime2), N'Yoga', 36, N'Sala3'),
                                                                          (36, CAST('2025-06-08 18:00:00' AS datetime2), N'Spinning', 36, N'Sala4'),
                                                                          (37, CAST('2025-06-07 11:00:00' AS datetime2), N'Aerobik', 38, N'Sala3'),
                                                                          (38, CAST('2025-06-07 18:00:00' AS datetime2), N'Crossfit', 38, N'Sala4'),
                                                                          (39, CAST('2025-06-08 12:00:00' AS datetime2), N'Pilates', 38, N'Sala3'),
                                                                          (40, CAST('2025-06-08 19:00:00' AS datetime2), N'Yoga', 38, N'Sala4');
SET IDENTITY_INSERT Zajecia OFF;

-- zajecia_klientow
INSERT INTO zajecia_klientow (zajecia_id, osoba_id) VALUES
                                                        (29, 19),
                                                        (29, 17),
                                                        (29, 25),
                                                        (29, 42),
                                                        (14, 30),
                                                        (14, 17),
                                                        (14, 23),
                                                        (14, 48),
                                                        (14, 2),
                                                        (14, 49),
                                                        (20, 46),
                                                        (20, 27),
                                                        (20, 17),
                                                        (34, 48),
                                                        (34, 49),
                                                        (34, 17),
                                                        (10, 29),
                                                        (10, 18),
                                                        (10, 32),
                                                        (30, 48),
                                                        (30, 18),
                                                        (30, 34),
                                                        (11, 18),
                                                        (11, 32),
                                                        (31, 18),
                                                        (31, 32),
                                                        (7, 47),
                                                        (7, 21),
                                                        (7, 19),
                                                        (7, 27),
                                                        (7, 52),
                                                        (26, 45),
                                                        (26, 20),
                                                        (4, 32),
                                                        (4, 26),
                                                        (4, 20),
                                                        (4, 30),
                                                        (4, 39),
                                                        (27, 4),
                                                        (27, 50),
                                                        (27, 20),
                                                        (27, 24),
                                                        (37, 28),
                                                        (37, 22),
                                                        (37, 51),
                                                        (37, 20),
                                                        (8, 21),
                                                        (8, 9),
                                                        (8, 42),
                                                        (8, 28),
                                                        (8, 52),
                                                        (33, 4),
                                                        (33, 31),
                                                        (33, 45),
                                                        (33, 21),
                                                        (33, 49),
                                                        (39, 4),
                                                        (39, 51),
                                                        (39, 26),
                                                        (39, 21),
                                                        (39, 39),
                                                        (15, 4),
                                                        (15, 22),
                                                        (22, 39),
                                                        (22, 27),
                                                        (22, 23),
                                                        (21, 46),
                                                        (21, 24),
                                                        (36, 25),
                                                        (36, 24),
                                                        (6, 50),
                                                        (6, 22),
                                                        (6, 42),
                                                        (6, 27),
                                                        (6, 25),
                                                        (18, 26),
                                                        (40, 2),
                                                        (40, 28),
                                                        (40, 45),
                                                        (23, 29),
                                                        (23, 30),
                                                        (23, 50),
                                                        (16, 30),
                                                        (16, 47),
                                                        (17, 31),
                                                        (17, 34),
                                                        (17, 9),
                                                        (19, 31),
                                                        (19, 52),
                                                        (24, 48),
                                                        (24, 42),
                                                        (28, 39),
                                                        (28, 47),
                                                        (28, 34),
                                                        (28, 45),
                                                        (1, 46),
                                                        (1, 51),
                                                        (1, 29),
                                                        (1, 2),
                                                        (1, 52),
                                                        (2, 51),
                                                        (2, 29),
                                                        (2, 24),
                                                        (2, 19),
                                                        (2, 49),
                                                        (32, 50),
                                                        (38, 2),
                                                        (9, 19),
                                                        (9, 9),
                                                        (9, 26),
                                                        (3, 34),
                                                        (3, 31),
                                                        (3, 23),
                                                        (3, 9),
                                                        (3, 25),
                                                        (5, 46),
                                                        (5, 47),
                                                        (5, 22),
                                                        (5, 23),
                                                        (5, 28);

COMMIT;






-- =========================
-- MSSQL (SQL Server) SELECT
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

