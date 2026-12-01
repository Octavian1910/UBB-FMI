USE ParcDistractii;
GO

-- 1. Inserare sectiune noua
CREATE OR ALTER PROCEDURE AdaugaSectiune @nume VARCHAR(100), @descriere VARCHAR(100)
AS
BEGIN
    INSERT INTO Sectiuni(nume_s, descriere)
    VALUES(@nume, @descriere);
END;
GO

-- 2. Actualizare email vizitator
CREATE OR ALTER PROCEDURE ActualizeazaEmail @cod_v INT, @email_nou VARCHAR(100)
AS
BEGIN
    UPDATE Vizitatori
    SET email = @email_nou
    WHERE id_v = @cod_v;
END;
GO

-- 3. Raport vizitatori cu cel putin o nota
CREATE OR ALTER PROCEDURE RaportNoteVizitatori
AS
BEGIN
    SELECT V.nume_v, V.email, COUNT(N.nota) AS NrNote
    FROM Vizitatori V
    INNER JOIN Note N ON V.id_v = N.id_v
    GROUP BY V.id_v, V.nume_v, V.email;
END;
GO

-- 4. Inserare categorie noua cu verificare
CREATE OR ALTER PROCEDURE AdaugaCategorie @nume VARCHAR(100)
AS
BEGIN
    IF EXISTS (SELECT * FROM Categorii WHERE nume_c = @nume)
    BEGIN
        RAISERROR('Exista deja categoria!', 16, 1);
    END
    ELSE
    BEGIN
        INSERT INTO Categorii(nume_c) VALUES(@nume);
    END
END;
GO

-- 5. Inserare atractie noua (si sectiune daca nu exista)
CREATE OR ALTER PROCEDURE AdaugaAtractie 
    @nume VARCHAR(100),
    @descriere VARCHAR(100),
    @varsta_min INT,
    @nume_sectiune VARCHAR(100)
AS
BEGIN 
    DECLARE @cod_s INT;

    IF NOT EXISTS (SELECT * FROM Sectiuni WHERE nume_s = @nume_sectiune)
    BEGIN
        INSERT INTO Sectiuni(nume_s, descriere) 
        VALUES(@nume_sectiune, 'Descriere implicita!');
    END

    SELECT @cod_s = id_s FROM Sectiuni WHERE nume_s = @nume_sectiune;

    INSERT INTO Atractii(nume_a, descriere, varsta_minima, id_s)
    VALUES(@nume, @descriere, @varsta_min, @cod_s);
END;
GO

-- 6. Verificare vizitator dupa email
CREATE OR ALTER PROCEDURE VerificaVizitator @email VARCHAR(100)
AS
BEGIN
    IF EXISTS (SELECT * FROM Vizitatori WHERE email = @email)
    BEGIN 
        SELECT id_v FROM Vizitatori WHERE email = @email;
    END
    ELSE
    BEGIN 
        RAISERROR('Vizitatorul nu exista!', 16, 1);
    END
END;
GO

-- 7. Stergere atractie doar daca nu are note
CREATE OR ALTER PROCEDURE StergeAtractie @nume_atractie VARCHAR(100)
AS
BEGIN
    IF EXISTS (
        SELECT * FROM Note N
        INNER JOIN Atractii A ON N.id_a = A.id_a
        WHERE A.nume_a = @nume_atractie
    )
    BEGIN
        RAISERROR('Nu se poate sterge atractia deoarece are note!', 16, 1);
    END
    ELSE
    BEGIN
        DELETE FROM Atractii WHERE nume_a = @nume_atractie;
    END
END;
GO

-- 8. Inserare nota cu validari
CREATE OR ALTER PROCEDURE AdaugaNota @cod_a INT, @cod_v INT, @nota INT
AS
BEGIN
    IF NOT EXISTS (SELECT * FROM Atractii WHERE id_a = @cod_a)
       OR NOT EXISTS (SELECT * FROM Vizitatori WHERE id_v = @cod_v)
    BEGIN
        RAISERROR('Atractia sau Vizitatorul nu exista!', 16, 1);
    END
    ELSE
    BEGIN
        IF @nota < 1 OR @nota > 10
        BEGIN
            RAISERROR('Nota nu este intre 1 si 10!', 16, 1);
        END
        ELSE
        BEGIN
            INSERT INTO Note(id_a, id_v, nota) VALUES(@cod_a, @cod_v, @nota);
        END
    END
END;
GO

-- 9. Generare dinamica a 50 de atractii
CREATE OR ALTER PROCEDURE GenereazaAtractii
AS
BEGIN
    DECLARE @i INT = 1;
    DECLARE @id_sectiune INT;
    SELECT TOP 1 @id_sectiune = id_s FROM Sectiuni;

    WHILE @i <= 50
    BEGIN
        INSERT INTO Atractii(nume_a, descriere, varsta_minima, id_s)
        VALUES(
            'Atractie_' + CAST(@i AS VARCHAR(10)),
            'Generata la ' + CAST(GETDATE() AS VARCHAR(30)),
            FLOOR(RAND() * 18) + 1,
            @id_sectiune
        );
        SET @i = @i + 1;
    END
END;
GO

-- Exemplu de apelare pentru procedura 9 si verificare:
EXEC GenereazaAtractii;
SELECT * FROM Atractii;