USE SalaFitnessDB;
GO

CREATE TABLE Legaturi_Eliminate (
    NumeTabelSt VARCHAR(50),
    IdSt INT,
    NumeTabelDr VARCHAR(50),
    IdDr INT
);
GO

--adaugam o cloana noua in Antrenor pt a putea crea o relatie de 1:N intre ANTRENOR si CLASA_GRUP
ALTER TABLE Antrenor
ADD id_clasa INT;
GO

--populam coloana cu valori
UPDATE Antrenor
SET id_clasa = (id_antrenor % 5) + 1

--setam sa nu poata idul sa fie nulll
ALTER TABLE Antrenor ALTER COLUMN id_clasa INT NOT NULL


--adaugam constrangere de cheie straina
ALTER TABLE Antrenor
ADD CONSTRAINT FK_Antrenor_Clasa
FOREIGN KEY (id_clasa) REFERENCES Clasa_Grup(id_clasa)

--transformarea 1) inainte o clasa avea mai multi antrenori acum un antrenor o sa aiba mai multe clase, dar fiecare clasa o sa aiba un singur antrenor principal 
-- 1->N la N->1
--i)adaugam coloana id_antrenor in Clasa_Grup
ALTER TABLE Clasa_Grup
ADD id_antrenor INT;
GO

--ii)Mutam legatura pastrand doar antrenorul cu MAX(id_antrenor pt fiecare clasa)

UPDATE c
SET c.id_antrenor = (
SELECT MAX(a.id_antrenor)
FROM Antrenor a
WHERE a.id_clasa = c.id_clasa
)
FROM Clasa_Grup c;
GO

--iii) Salvam in Legaturi_Eliminate perechile pe care le am pierdut

INSERT INTO Legaturi_Eliminate(NumeTabelSt,IdSt,NumeTabelDr,IdDr)
SELECT 'Clasa_Grup', a.id_clasa, 'Antrenor', a.id_antrenor
FROM Antrenor a
INNER JOIN Clasa_Grup c
ON a.id_clasa = c.id_clasa
WHERE a.id_antrenor <> c.id_antrenor

SELECT * FROM Legaturi_Eliminate;

--iv)Stergem vechea constrangere FK_Antrenor_Clasa si vechea coloana id_clasa din Antrenor apoi adaugam constrangerea FORIGN KEY pe id_antrenor din Clasa_Grup
ALTER TABLE Antrenor
DROP CONSTRAINT FK_Antrenor_Clasa;

ALTER TABLE Antrenor
DROP COLUMN id_clasa;

ALTER TABLE Clasa_Grup
ADD CONSTRAINT FK_Clasa_Antrenor
FOREIGN KEY (id_antrenor) REFERENCES Antrenor(id_antrenor)
GO


--2)Transformarea 2 de la 1:N la M:N pe perechea Echipament
--i) adaugam un tabel intermediar 

CREATE TABLE Zona_Echipament(
 id_zona INT NOT NULL,
 id_echipament INT NOT NULL,

 CONSTRAINT PK_Zona_Echipament PRIMARY KEY (id_zona, id_echipament),

 CONSTRAINT FK_ZonaEchipament_Zona FOREIGN KEY (id_zona)
    REFERENCES Zona(id_zona),

 CONSTRAINT FK_ZonaEchipament_Echipament FOREIGN KEY (id_echipament)
    REFERENCES Echipament(id_echipament)
);
GO

--ii) mutam legaturile existente
INSERT INTO Zona_Echipament(id_zona, id_echipament)
SELECT id_zona, id_echipament
FROM Echipament;
GO

SELECT * FROM Zona_Echipament

--iii) stergem legatura veche
ALTER TABLE Echipament
DROP CONSTRAINT FK_Echipament_Zona;
ALTER TABLE Echipament
DROP COLUMN id_zona;
GO

SELECT * FROM Zona_Echipament 


--3) Transformarea M:N -> 1:N
--MEMBRU-INSCRIERE_Clasa-Programare_Clasa => MEMBRU-Programare_Clasa
--i) adaugam coloana in Membru pt a face partea de N 
ALTER TABLE Membru
ADD id_programare INT;
GO

--ii) mutam legatura pastrand o pe cea cu max
UPDATE m
SET m.id_programare = (
    SELECT MAX(i.id_programare)
    FROM Inscriere_Clasa i
    WHERE i.id_membru = m.id_membru
)
FROM Membru m;
GO

SELECT id_membru, nume, id_programare
FROM Membru;

--iii) salvam ce s a pierdut
INSERT INTO Legaturi_Eliminate(NumeTabelSt, IdSt, NumeTabelDr, IdDr)
SELECT 'Membru', i.id_membru, 'Programare_Clasa' , i.id_programare
FROM Inscriere_Clasa i
INNER JOIN Membru m
ON i.id_membru = m.id_membru
WHERE i.id_programare <> m.id_programare;
GO

SELECT * FROM Legaturi_Eliminate;

--iv) stergem legaturile veche si punem FK pe cea noua
DROP TABLE Inscriere_Clasa;
GO

ALTER TABLE Membru
ADD CONSTRAINT FK_Membru_Programare_Clasa FOREIGN KEY(id_programare)
 REFERENCES Programare_Clasa(id_programare);
 GO

 SELECT id_membru, nume, id_programare FROM Membru

 --4) 1:N -> 1:1
 --i) adaugam coloana id_plata in Abonament_Membru
 ALTER TABLE Abonament_Membru
 ADD id_plata INT;
 GO

 --ii) fiecare abonament pastreaza plata cea mai mare
 UPDATE a
 SET a.id_plata = (
  SELECT MAX(p.id_plata)
  FROM Plata p
  WHERE p.id_abonament = a.id_abonament
 )
 FROM Abonament_Membru a;
 GO

 --iii) salvam platile care isi pierd legatura
 INSERT INTO Legaturi_Eliminate(NumeTabelSt, IdSt, NumeTabelDr, IdDr)
 SELECT 'Abonament_Membru', a.id_abonament, 'Plata', p.id_plata
 FROM Abonament_Membru a
 INNER JOIN Plata p
 ON a.id_abonament = p.id_abonament
 WHERE p.id_plata <>  a.id_plata;
 GO

 SELECT * FROM Legaturi_Eliminate;

 --iv)o plata nu poate apartine la doua abonamente
 ALTER TABLE Abonament_Membru
 ADD CONSTRAINT FK_Abonament_Membru_Plata FOREIGN KEY (id_plata) REFERENCES Plata(id_plata);

 ALTER TABLE Abonament_Membru
 ADD CONSTRAINT UQ_Abonament_Plata UNIQUE (id_plata);
 GO

 --v) stergem vechea cheie straina din Plata
 ALTER TABLE Plata
 DROP CONSTRAINT FK_Plata_Abonament;

 ALTER TABLE Plata
 DROP COLUMN id_abonament;
 GO