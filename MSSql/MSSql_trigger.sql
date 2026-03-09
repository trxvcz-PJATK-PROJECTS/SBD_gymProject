CREATE TRIGGER CHCECK_TRENER_ODDZIAL ON Zajecia
AFTER INSERT,UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS(SELECT 1 FROM inserted WHERE Trener IS NOT NULL)
    return


    -- wstaw trenera jako pracownik mogącego pracować w tej lokalizacji jesli ma zajecia w sali nalezacej do oddzialu
    INSERT INTO pracownicy_oddzialy (Pracownicy_id, Oddzialy_id)
    SELECT DISTINCT
        i.Trener,
        s.Oddzialy_id
    FROM inserted i
             JOIN Sale s
                  ON s.numer_sali = i.sale_numer_sali
    WHERE i.Trener IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM pracownicy_oddzialy po
        WHERE po.Pracownicy_id = i.Trener
        AND po.Oddzialy_id   = s.Oddzialy_id
    );
end
GO




CREATE TRIGGER Limity_zapisow ON zajecia_klientow
INSTEAD OF INSERT AS
BEGIN
    DECLARE
        @zajecia_id INT,
        @osoba_id   INT,
        @data_zajec DATETIME2(0),
        @limit_tyg  INT,
        @liczba     INT,
        @rok        INT,
        @tydzien    INT;


    SELECT @zajecia_id = i.zajecia_id,
    @osoba_id = i.osoba_id from inserted i;

--     sprawdzamy cz zajecia istnieja oraz zappisujemy ich date
    SELECT @data_zajec = z.data_i_godzina
    FROM Zajecia z
    WHERE z.id = @zajecia_id

    IF @data_zajec IS NULL
        BEGIN
            THROW 53000, N'Nie istnieją zajęcia o podanym ID.', 1;
        END

    --pobieramy limit klienta
    SELECT @limit_tyg = o.limit FROM KLienci K JOIN oferta o ON o.id = k.oferta_id;

    --oferta proemium bez limitów
    IF @limit_tyg IS NULL
        BEGIN
            INSERT INTO zajecia_klientow (zajecia_id, osoba_id)
            SELECT zajecia_id, osoba_id FROM inserted;
            RETURN;
        END

    SET @rok = DATEPART(YEAR, @data_zajec);
    SET @tydzien = DATEPART(WEEK, @data_zajec);

    -- ile już ma zapisów w tym tygodniu
    SELECT @liczba = COUNT(*)
    FROM zajecia_klientow zk
             JOIN Zajecia z ON z.id = zk.zajecia_id
    WHERE zk.osoba_id = @osoba_id
      AND DATEPART(YEAR, z.data_i_godzina) = @rok
      AND DATEPART(WEEK, z.data_i_godzina) = @tydzien;

    -- limit przekroczony
    IF @liczba >= @limit_tyg
        BEGIN
            THROW 53002, N'Przekroczono limit zapisów na zajęcia wynikający z oferty klienta.', 1;
        END

    -- limit OK
    ---> wstawiamy
    INSERT INTO zajecia_klientow (zajecia_id, osoba_id)
    SELECT zajecia_id, osoba_id FROM inserted;
end