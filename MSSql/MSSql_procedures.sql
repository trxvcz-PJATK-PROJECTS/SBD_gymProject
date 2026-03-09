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
