--DROPY
DROP PROCEDURE zapisz_na_zajecia;
DROP PROCEDURE bonus_pensji_ternerow;
DROP TRIGGER trener_oddzial;
DROP TRIGGER Limity_zapisow;



-- Procedura zapisuje w bezpieczny sposób klienta na zajęcia
--     sprawdza czy osoba jest klientem,
--     czy zajecia istnieją
--     czy podana osoba makarnet
--     czy juz nie jest zapisanu na te same zajecia
--     i czy nie ma o tej samej godzinie 2 zajec
CREATE PROCEDURE zapisz_na_zajecia
    @zajecia_id INT,
    @osoba_id INT AS
BEGIN
    DECLARE @data_zajec DATETIME2(0);
    BEGIN
        SET NOCOUNT ON;
        SET XACT_ABORT ON;
        BEGIN TRAN;
        SELECT @data_zajec = data_i_godzina from Zajecia where id = @zajecia_id;

        --sprawdzanie czy podane zajecia istnieja
        IF @data_zajec IS NULL
            BEGIN
                THROW 51000, 'Nie istnieją zajęcia o podanym ID.', 1;
            END

        --sprawdzanie czy podana osoba jest klientem
        IF NOT EXISTS(SELECT 1 FROM Klienci where osoba_id = @osoba_id)
            BEGIN
                THROW 51001, 'Podana osoba nie jest klientem (brak rekordu w Klienci).', 1;
            end

        --sprawdzanie czy osoba ma wykupiony karnet
        IF EXISTS (
            SELECT 1
            FROM Klienci
            WHERE osoba_id = @osoba_id
              AND oferta_id IS NULL
        )
            BEGIN
                THROW 51002, 'Klient nie ma przypisanej oferty (oferta_id = NULL).', 1;
            END

        -- sprawdzanie czy klient nie jest juz zapisany na te zajecia
        IF EXISTS (
            SELECT 1
            FROM zajecia_klientow
            WHERE zajecia_id = @zajecia_id
              AND osoba_id = @osoba_id
        )
            BEGIN
                THROW 51003, 'Klient jest już zapisany na te zajęcia.', 1;
            END

        -- sprawdzanie czy w tej samej godzinie klient nie ma juz zajec
        IF EXISTS (
            SELECT 1
            FROM zajecia_klientow zk
                     JOIN Zajecia z2
                          ON z2.id = zk.zajecia_id
            WHERE zk.osoba_id = @osoba_id
              AND z2.data_i_godzina = @data_zajec
        )
            BEGIN
                THROW 51004, 'Konflikt czasowy: klient ma już inne zajęcia w tej samej dacie/godzinie.', 1;
            END

--         zapisanie klienta na zajecia
        INSERT INTO zajecia_klientow (zajecia_id, osoba_id)
        VALUES (@zajecia_id, @osoba_id);

        COMMIT;
    end
end
GO


--Procedura zwiększa pensję trenerów o procent podany w argumentach
--w argumencie podajemy Próg premii tzn ilosć zajęc przeprowaczonych przez trenera
--jesli ilość jest wieksza lub rowna zwiekszamy premie o podany %
CREATE PROCEDURE bonus_pensji_ternerow(
    @premia MONEY,
    @prog_premi INT) AS
BEGIN

    -- Poprzedni miesiąc: [od, do)
    DECLARE @od DATETIME2(0) = DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()) - 1, 0);
    DECLARE @do DATETIME2(0) = DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()), 0);

    DECLARE @trener_id INT;
    DECLARE @ile INT;


    DECLARE trener_cur CURSOR FOR
        SELECT DISTINCT z.trener
        from Zajecia z
        WHERE z.data_i_godzina >= @od
          AND z.data_i_godzina <  @do;

    OPEN trener_cur;
    FETCH NEXT FROM trener_cur INTO @trener_id;

    WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @ILE = COUNT(*)
            FROM Zajecia z
            WHERE z.Trener = @trener_id
              AND z.data_i_godzina >= @od
              AND z.data_i_godzina <  @do;

            IF(@ile >= @prog_premi)
                BEGIN
                    UPDATE Pracownicy SET pensja = pensja + @Premia
                    WHERE Osoba_id = @trener_id
                      AND stanowisko = 'Trener';
                    PRINT 'Przyznano premie dla trenera o id = ' + CAST(@trener_id AS varchar(20));
                end

            FETCH NEXT FROM trener_cur INTO @trener_id;
        end

    CLOSE trener_cur;
    DEALLOCATE trener_cur;

end
GO




-- Wyzwalacz wstawia trenerów do oddziałów na podstawie sali w kßórych trener wybrał ze bd prowadził zajęcia
CREATE TRIGGER trener_oddzial ON Zajecia
    AFTER INSERT,UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS(SELECT 1 FROM inserted WHERE Trener IS NOT NULL)
        return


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

-- Wyzwalacz pilnuje ilości zajec na które zapisali sie klienci
-- Znajduje limit ofertu posiadanej przez klienta i sprawdza z iloscia zajec w tym tygodniu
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

    -- ile już ma zapisów w tym tygodniu w @liczba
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

    -- wstawianie
    INSERT INTO zajecia_klientow (zajecia_id, osoba_id)
    SELECT zajecia_id, osoba_id FROM inserted;
end