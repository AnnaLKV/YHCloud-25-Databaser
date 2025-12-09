Anna Ljungkvist YH25

-- Skapar databasen Bokhandel
CREATE DATABASE Bokhandel;


-- Använder databasen Bokhandel
USE Bokhandel;


-- Skapar Kundtabell
CREATE TABLE Kunder (
	KundID  INT AUTO_INCREMENT PRIMARY KEY,
	Namn VARCHAR(50) NOT NULL,
	Adress VARCHAR(255) NOT NULL,
	Telefon VARCHAR(50) UNIQUE NOT NULL, 
	Epost VARCHAR(255) UNIQUE NOT NULL
);

-- Skapar Bockertabell
CREATE TABLE Bocker (
	BokID INT AUTO_INCREMENT PRIMARY KEY,
	Titel VARCHAR(100) NOT NULL,
	Forfattare VARCHAR(100) NOT NULL,
	Pris DECIMAL(10,2) NOT NULL CHECK (Pris > 0),
	Lagerstatus INT NOT NULL
);


-- Skapar Bestallningstabell
CREATE TABLE Bestallningar (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    KundID INT NOT NULL,
    Datum TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (KundID) REFERENCES Kunder(KundID)
);
    
    
-- Skapar Orderradstabellen
CREATE TABLE Orderrader (
    OrderradID INT AUTO_INCREMENT PRIMARY KEY,
    BokID INT NOT NULL,
    OrderID INT NOT NULL,
    Pris DECIMAL(10,2) NOT NULL,
    Antal INT NOT NULL CHECK (Antal > 0),
    FOREIGN KEY (OrderID) REFERENCES Bestallningar(OrderID),
    FOREIGN KEY (BokID) REFERENCES Bocker(BokID)
);
    
    
-- Infogar data i Kundtabellen
INSERT INTO Kunder (Namn, Adress, Telefon, Epost) VALUES
	('Alma Andersson', 'Skogsstigen 2', '07011122233', 'alma@email.com'),
	('Bertil Bengtsson', 'Ekollonvägen 18', '07222233344','bertil@email.com'),
	('Carin Carlsson', 'Bladgatan 9', '07300099988', 'carin@email.com');
    
    
-- Visar data från Kundtabellen
SELECT Namn FROM Kunder;
