USE Blog226;

SELECT * FROM Utilizatori;



--creare unei proceduri stocate
CREATE OR ALTER PROCEDURE AdaugaUtilizator 
    @nume NVARCHAR(100),
    @email VARCHAR(100),
    @parola VARCHAR(200),
    @data_nasterii DATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Utilizatori WHERE email = @email)
    BEGIN
        PRINT 'Aceasta adresa de email se afla deja in tabel';
    END
    ELSE 
    BEGIN
        INSERT INTO Utilizatori (nume, email, parola, data_nasterii)
        VALUES (@nume, @email, @parola, @data_nasterii);
    END
END;
GO

EXEC AdaugaUtilizator N'Bob','bobby@gmail.com',N'qwerfeghrt2r1', '2002-02-02'


ALTER PROCEDURE AdaugaUtilizator 
    @nume NVARCHAR(100),
    @email VARCHAR(100),
    @parola VARCHAR(200),
    @data_nasterii DATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Utilizatori WHERE email = @email)
    BEGIN
        PRINT 'Aceasta adresa de email se afla deja in tabel';
    END
    ELSE 
    BEGIN
        SET NOCOUNT ON --NU MAI AFISEAZA NR DE RANDURI AFECTATE
        INSERT INTO Utilizatori (nume, email, parola, data_nasterii)
        VALUES (@nume, @email, @parola, @data_nasterii);
    END
END;
GO

--Afisarea definitiei procedurii stocate de pe server
EXEC sp_helptext 'dbo.AdaugaUtilizator'

--stergerea unei proceduri stocate
DROP PROCEDURE AdaugaUtilizator;