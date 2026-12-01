USE SalaFitnessDB;
GO

DROP TABLE IF EXISTS Versiune_BD;
GO

CREATE TABLE Versiune_BD (
    cod_v INT PRIMARY KEY IDENTITY(1,1),
    versiune INT NOT NULL
);

INSERT INTO Versiune_BD (versiune) VALUES (0);
GO


--1) procedura de trecere de la versiunea 0 -> 1 (modificam tipul coloanei)
CREATE OR ALTER PROCEDURE usp_ModificaTipDescriereClasa
AS
BEGIN
    ALTER TABLE Clasa_Grup
    ALTER COLUMN descriere VARCHAR(500);
END;
GO

--procedura de undo ; trecere de la versiunea 1 -> 0
CREATE OR ALTER PROCEDURE usp_RevinoTipDescriereClasa
AS
BEGIN
   ALTER TABLE Clasa_Grup
   ALTER COLUMN descriere VARCHAR(255);
END;
GO

--2) procedursa trecere vers 1 -> 2 (adaugare constrangere implicita DEFAULT)
CREATE OR ALTER PROCEDURE usp_AdaugaDefaultStareEchipament
AS 
BEGIN
    ALTER TABLE Echipament
    ADD CONSTRAINT DF_Echipament_Stare DEFAULT 'Functional' FOR stare;
END;
GO

--procedura UNDO trecere de la vers 2 -> 1
CREATE OR ALTER PROCEDURE usp_StergeDefaultStareEchipament
AS
BEGIN
    ALTER TABLE Echipament
    DROP CONSTRAINT DF_Echipament_Stare
END;
GO

--3) procedura de trecere vers 2 -> 3 (adaugarea unei tabele)
CREATE OR ALTER PROCEDURE usp_CreeazaTabelaRecenzie
AS 
BEGIN
    CREATE TABLE Recenzie(
    id_feedback INT IDENTITY(1,1) PRIMARY KEY,
    nota INT NOT NULL,
    comentariu VARCHAR(255),
    data_feedback DATE NOT NULL
    );
END;
GO

--procedura UNDO de trecere vers 3 -> 2
CREATE OR ALTER PROCEDURE usp_StergeTabelaRecenzie
AS
BEGIN
    DROP TABLE Recenzie;
END;
GO

--4) procedura de trecere vers 3 -> 4 (adaugaraea unui camp nou)
CREATE OR ALTER PROCEDURE usp_AdaugaColoanaMembruRecenzie
AS
BEGIN
    ALTER TABLE Recenzie
    ADD id_membru INT NOT NULL;
END;
GO

--procedura UNDO de trecere vers 4 -> 3
CREATE OR ALTER PROCEDURE usp_StergeColoanaMembruRecenzie
AS
BEGIN
    ALTER TABLE Recenzie
    DROP COLUMN id_membru;
END;
GO

--5) procedura de trecere vers 4 -> 5 (adaugarea unei constrangeri de cheie straina)
CREATE OR ALTER PROCEDURE usp_CreeazaFKRecenzieMembru
AS
BEGIN
    ALTER TABLE Recenzie
    ADD CONSTRAINT FK_Recenzie_Membru
    FOREIGN KEY (id_membru) REFERENCES Membru(id_membru);
END;
GO

--procedura de UNDO 5 -> 4
CREATE OR ALTER PROCEDURE usp_StergeFKRecenzieMembru
AS
BEGIN
    ALTER TABLE Recenzie
    DROP CONSTRAINT FK_Recenzie_Membru;
END;
GO

--procedura principala
CREATE OR ALTER PROCEDURE usp_SeteazaVersiuneaDB
    @versiune_tinta INT
AS
BEGIN
    IF @versiune_tinta < 0 OR @versiune_tinta > 5
    BEGIN
        PRINT 'Eroare: Versiunea trebuie sa fie intre 0 si 5!';
        RETURN;
    END;

    -- citire versiune curenta din baza de date
    DECLARE @versiune_curenta INT;
    SELECT @versiune_curenta = versiune FROM Versiune_BD;

    -- cazul de avansare
    WHILE @versiune_curenta < @versiune_tinta
    BEGIN
        IF @versiune_curenta = 0
            EXEC usp_ModificaTipDescriereClasa;
        ELSE IF @versiune_curenta = 1
            EXEC usp_AdaugaDefaultStareEchipament;
        ELSE IF @versiune_curenta = 2
            EXEC usp_CreeazaTabelaRecenzie;
        ELSE IF @versiune_curenta = 3
            EXEC usp_AdaugaColoanaMembruRecenzie;
        ELSE IF @versiune_curenta = 4
            EXEC usp_CreeazaFKRecenzieMembru;

        SET @versiune_curenta = @versiune_curenta + 1;
        UPDATE Versiune_BD SET versiune = @versiune_curenta;
        PRINT 'Baza de date a avansat la versiunea ' + CAST(@versiune_curenta AS VARCHAR(10));
    END;

    -- cazul de devansare
    WHILE @versiune_curenta > @versiune_tinta
    BEGIN
        IF @versiune_curenta = 5
            EXEC usp_StergeFKRecenzieMembru;
        ELSE IF @versiune_curenta = 4
            EXEC usp_StergeColoanaMembruRecenzie
        ELSE IF @versiune_curenta = 3
            EXEC usp_StergeTabelaRecenzie
        ELSE IF @versiune_curenta = 2
            EXEC usp_StergeDefaultStareEchipament
        ELSE IF @versiune_curenta = 1
            EXEC usp_RevinoTipDescriereClasa

        SET @versiune_curenta = @versiune_curenta - 1;
        UPDATE Versiune_BD SET versiune = @versiune_curenta;
        PRINT 'Baza de date a devansat la versiunea ' + CAST(@versiune_curenta AS VARCHAR(10));
    END;
END;
GO


SELECT * FROM Versiune_BD



--avansare de la 0 la 5
EXEC usp_SeteazaVersiuneaDB 5;
SELECT * FROM Versiune_BD;

--revenire de la 5 la 0
EXEC usp_SeteazaVersiuneaDB 0;
SELECT * FROM Versiune_BD; -- trebuie sa arate 0

--salt de la 0 la 3
EXEC usp_SeteazaVersiuneaDB -100;
SELECT * FROM Versiune_BD; -- trebuie sa arate 3


--salt de la 3 la 0
EXEC usp_SeteazaVersiuneaDB 1;
SELECT * FROM Versiune_BD; -- trebuie sa arate 1
    







