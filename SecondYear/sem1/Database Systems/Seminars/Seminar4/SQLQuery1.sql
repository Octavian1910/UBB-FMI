USE Blog226;

--CREAREA UNUI VIEW
CREATE VIEW  vw_ReturneazaUtilizatori
AS
SELECT nume,email,data_nasterii
FROM Utilizatori
GO

SELECT * FROM vw_ReturneazaUtilizatori

--modificare
ALTER VIEW vw_ReturneazaUtilizatori
AS
SELECT nume,email
FROM Utilizatori
GO

--stergere
DROP VIEW vw_ReturneazaUtilizatori

--crearea unei functii
CREATE FUNCTION VerificareCuvantCheie(@nume VARCHAR(100))
RETURNS BIT
AS
BEGIN
IF EXISTS(SELECT * FROM CuvinteCheie WHERE nume=@nume)
	RETURN 1;
RETURN 0;
END;

PRINT dbo.VerificareCuvantCheie('cat');

SELECT * FROM CuvinteCheie
INSERT INTO CuvinteCheie(nume) VALUES ('cat')

CREATE FUNCTION ReturneazaUtilizatori(@data_nasterii DATE)
RETURNS TABLE AS
RETURN SELECT nume,email,data_nasterii FROM Utilizatori
WHERE data_nasterii > @data_nasterii
GO

--apelul functiei inline table valued
SELECT * FROM dbo.ReturneazaUtilizatori('2009-02-02')
SELECT nume FROM dbo.ReturneazaUtilizatori('1999-02-02');