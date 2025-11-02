/**********************************************************************************
-- Doel : Aanmaken Jamin-database tabellen + demo data (volgens opdracht)
-- Auteur: <jij>
-- Datum : 2025-11-02
-- *********************************************************************************/

-- Gebruik je database
USE `CRUD-OPDRACHT`;

-- Schakel constraints tijdelijk uit voor droppen/creëren
SET FOREIGN_KEY_CHECKS = 0;

-- Drop volgorde (eerst afhankelijkheden)
DROP TABLE IF EXISTS ProductPerAllergeen;
DROP TABLE IF EXISTS ProductPerLeverancier;
DROP TABLE IF EXISTS Magazijn;
DROP TABLE IF EXISTS Allergeen;
DROP TABLE IF EXISTS Leverancier;
DROP TABLE IF EXISTS Product;

SET FOREIGN_KEY_CHECKS = 1;

-- ===========================================
-- Tabel: Product
-- ===========================================
CREATE TABLE IF NOT EXISTS Product
(
  Id               MEDIUMINT      UNSIGNED      NOT NULL AUTO_INCREMENT,
  Naam             VARCHAR(255)                 NOT NULL,
  Barcode          VARCHAR(13)                  NOT NULL,
  IsActief         BIT                          NOT NULL DEFAULT 1,
  Opmerkingen      VARCHAR(255)                      NULL DEFAULT NULL,
  DatumAangemaakt  DATETIME(6)                  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd   DATETIME(6)                  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_Product_Id PRIMARY KEY CLUSTERED (Id),
  UNIQUE KEY UQ_Product_Barcode (Barcode)
) ENGINE=InnoDB AUTO_INCREMENT=1;

-- ===========================================
-- Tabel: Allergeen
-- ===========================================
CREATE TABLE IF NOT EXISTS Allergeen
(
  Id               SMALLINT       UNSIGNED      NOT NULL AUTO_INCREMENT,
  Naam             VARCHAR(30)                  NOT NULL,
  Omschrijving     VARCHAR(100)                 NOT NULL,
  IsActief         BIT                          NOT NULL DEFAULT 1,
  Opmerkingen      VARCHAR(250)                      NULL DEFAULT NULL,
  DatumAangemaakt  DATETIME(6)                  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd   DATETIME(6)                  NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_Allergeen_Id PRIMARY KEY CLUSTERED (Id)
) ENGINE=InnoDB;

-- ===========================================
-- Tabel: Leverancier
-- ===========================================
CREATE TABLE IF NOT EXISTS Leverancier
(
  Id                 SMALLINT      UNSIGNED     NOT NULL AUTO_INCREMENT,
  Naam               VARCHAR(60)                NOT NULL,
  Contactpersoon     VARCHAR(60)                NOT NULL,
  Leveranciernummer  VARCHAR(11)                NOT NULL,
  Mobiel             VARCHAR(11)                NOT NULL,
  IsActief           BIT                        NOT NULL DEFAULT 1,
  Opmerkingen        VARCHAR(255)                    NULL DEFAULT NULL,
  DatumAangemaakt    DATETIME(6)                NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd     DATETIME(6)                NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_Leverancier_Id PRIMARY KEY CLUSTERED (Id)
) ENGINE=InnoDB AUTO_INCREMENT=1;

-- ===========================================
-- Tabel: Magazijn
-- ===========================================
CREATE TABLE IF NOT EXISTS Magazijn
(
  Id                   MEDIUMINT     UNSIGNED    NOT NULL AUTO_INCREMENT,
  ProductId            MEDIUMINT     UNSIGNED    NOT NULL,
  VerpakkingsEenheid   DECIMAL(4,1)             NOT NULL,
  AantalAanwezig       SMALLINT      UNSIGNED    NOT NULL,
  IsActief             BIT                         NOT NULL DEFAULT 1,
  Opmerkingen          VARCHAR(255)                   NULL DEFAULT NULL,
  DatumAangemaakt      DATETIME(6)               NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd       DATETIME(6)               NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_Magazijn_Id PRIMARY KEY CLUSTERED (Id),
  CONSTRAINT FK_Magazijn_ProductId_Product_Id
    FOREIGN KEY (ProductId) REFERENCES Product(Id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=1;

-- ===========================================
-- Tabel: ProductPerLeverancier
-- ===========================================
CREATE TABLE IF NOT EXISTS ProductPerLeverancier
(
  Id                           MEDIUMINT   UNSIGNED  NOT NULL AUTO_INCREMENT,
  LeverancierId                SMALLINT    UNSIGNED  NOT NULL,
  ProductId                    MEDIUMINT   UNSIGNED  NOT NULL,
  DatumLevering                DATE                    NOT NULL,
  Aantal                       INT         UNSIGNED    NOT NULL,
  DatumEerstVolgendeLevering   DATE                        NULL,
  IsActief                     BIT                     NOT NULL DEFAULT 1,
  Opmerkingen                  VARCHAR(255)                NULL DEFAULT NULL,
  DatumAangemaakt              DATETIME(6)           NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd               DATETIME(6)           NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_ProductPerLeverancier_Id PRIMARY KEY CLUSTERED (Id),
  CONSTRAINT FK_ProductPerLeverancier_LeverancierId_Leverancier_Id
    FOREIGN KEY (LeverancierId) REFERENCES Leverancier (Id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT FK_ProductPerLeverancier_ProductId_Product_Id
    FOREIGN KEY (ProductId) REFERENCES Product (Id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=1;

-- ===========================================
-- Tabel: ProductPerAllergeen
-- ===========================================
CREATE TABLE IF NOT EXISTS ProductPerAllergeen
(
  Id                 MEDIUMINT   UNSIGNED  NOT NULL AUTO_INCREMENT,
  ProductId          MEDIUMINT   UNSIGNED  NOT NULL,
  AllergeenId        SMALLINT    UNSIGNED  NOT NULL,
  IsActief           BIT                     NOT NULL DEFAULT 1,
  Opmerkingen        VARCHAR(255)                NULL DEFAULT NULL,
  DatumAangemaakt    DATETIME(6)           NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  DatumGewijzigd     DATETIME(6)           NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  CONSTRAINT PK_ProductPerAllergeen_Id PRIMARY KEY CLUSTERED (Id),
  CONSTRAINT FK_ProductPerAllergeen_ProductId_Product_Id
    FOREIGN KEY (ProductId) REFERENCES Product (Id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT FK_ProductPerAllergeen_AllergeenId_Allergeen_Id
    FOREIGN KEY (AllergeenId) REFERENCES Allergeen (Id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=1;

--------------------------------------------------------------------------------
-- DATA (volgens opdracht)
--------------------------------------------------------------------------------

-- Product
INSERT INTO Product (Id, Naam, Barcode, IsActief, DatumAangemaakt)
VALUES
 (1,'Mintnopjes','8719587231278',1,CURRENT_TIMESTAMP(6)),
 (2,'Schoolkrijt','8719587326713',1,CURRENT_TIMESTAMP(6)),
 (3,'Honingdrop','8719587327836',1,CURRENT_TIMESTAMP(6)),
 (4,'Zure Beren','8719587321441',1,CURRENT_TIMESTAMP(6)),
 (5,'Cola Flesjes','8719587321237',1,CURRENT_TIMESTAMP(6)),
 (6,'Turtles','8719587322245',1,CURRENT_TIMESTAMP(6)),
 (7,'Witte Muizen','8719587328256',1,CURRENT_TIMESTAMP(6)),
 (8,'Reuzen Slangen','8719587325641',1,CURRENT_TIMESTAMP(6)),
 (9,'Zoute Rijen','8719587322739',1,CURRENT_TIMESTAMP(6)),
 (10,'Winegums','8719587327527',1,CURRENT_TIMESTAMP(6)),
 (11,'Drop Munten','8719587322345',1,CURRENT_TIMESTAMP(6)),
 (12,'Kruis Drop','8719587322265',1,CURRENT_TIMESTAMP(6)),
 (13,'Zoute Ruitjes','8719587323256',1,CURRENT_TIMESTAMP(6));

-- Allergeen
INSERT INTO Allergeen (Id, Naam, Omschrijving, IsActief, DatumAangemaakt)
VALUES
 (1,'Gluten','Dit product bevat gluten',1,CURRENT_TIMESTAMP(6)),
 (2,'Gelatine','Dit product bevat gelatine',1,CURRENT_TIMESTAMP(6)),
 (3,'AZO-kleurstof','Dit product bevat AZO-kleurstof',1,CURRENT_TIMESTAMP(6)),
 (4,'Lactose','Dit product bevat lactose',1,CURRENT_TIMESTAMP(6)),
 (5,'Soja','Dit product bevat soja',1,CURRENT_TIMESTAMP(6));

-- Leverancier
INSERT INTO Leverancier (Id, Naam, Contactpersoon, Leveranciernummer, Mobiel, IsActief, DatumAangemaakt)
VALUES
 (1,'Venco','Bert van Linge','L1029384719','06-28493827',1,CURRENT_TIMESTAMP(6)),
 (2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734',1,CURRENT_TIMESTAMP(6)),
 (3,'Haribo','Sven Stalman','L1029324748','06-24383291',1,CURRENT_TIMESTAMP(6)),
 (4,'Basset','Joyce Stelterberg','L1023845773','06-48293823',1,CURRENT_TIMESTAMP(6)),
 (5,'De Bron','Remco Veenstra','L1023857736','06-34291234',1,CURRENT_TIMESTAMP(6)),
 (6,'Quality Street','Johan Nooij','L1029234586','06-23458456',1,CURRENT_TIMESTAMP(6));

-- Magazijn (Winegums = 0 voor scenario_02)
INSERT INTO Magazijn (Id, ProductId, VerpakkingsEenheid, AantalAanwezig, IsActief, DatumAangemaakt)
VALUES
 (1,1, 5.0, 453,1,CURRENT_TIMESTAMP(6)),
 (2,2, 2.5, 400,1,CURRENT_TIMESTAMP(6)),
 (3,3, 5.0,   1,1,CURRENT_TIMESTAMP(6)),
 (4,4, 1.0, 800,1,CURRENT_TIMESTAMP(6)),
 (5,5, 3.0, 234,1,CURRENT_TIMESTAMP(6)),
 (6,6, 2.0, 345,1,CURRENT_TIMESTAMP(6)),
 (7,7, 1.0, 795,1,CURRENT_TIMESTAMP(6)),
 (8,8,10.0, 233,1,CURRENT_TIMESTAMP(6)),
 (9,9, 2.5, 123,1,CURRENT_TIMESTAMP(6)),
 (10,10,3.0,   0,1,CURRENT_TIMESTAMP(6)),
 (11,11,2.0, 367,1,CURRENT_TIMESTAMP(6)),
 (12,12,1.0, 467,1,CURRENT_TIMESTAMP(6)),
 (13,13,5.0,  20,1,CURRENT_TIMESTAMP(6));

-- ProductPerAllergeen
INSERT INTO ProductPerAllergeen (Id, ProductId, AllergeenId, IsActief, DatumAangemaakt)
VALUES
 (1, 1, 2,1,CURRENT_TIMESTAMP(6)),
 (2, 1, 1,1,CURRENT_TIMESTAMP(6)),
 (3, 1, 3,1,CURRENT_TIMESTAMP(6)),
 (4, 3, 4,1,CURRENT_TIMESTAMP(6)),
 (5, 6, 5,1,CURRENT_TIMESTAMP(6)),
 (6, 9, 2,1,CURRENT_TIMESTAMP(6)),
 (7, 9, 5,1,CURRENT_TIMESTAMP(6)),
 (8,10, 2,1,CURRENT_TIMESTAMP(6)),
 (9,12, 4,1,CURRENT_TIMESTAMP(6)),
 (10,13,1,1,CURRENT_TIMESTAMP(6)),
 (11,13,4,1,CURRENT_TIMESTAMP(6)),
 (12,13,5,1,CURRENT_TIMESTAMP(6));

-- ProductPerLeverancier
INSERT INTO ProductPerLeverancier
  (Id, LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering, IsActief, DatumAangemaakt)
VALUES
 (1,1,1 ,'2024-10-09',23,'2024-10-16',1,CURRENT_TIMESTAMP(6)),
 (2,1,1 ,'2024-10-18',21,'2024-10-25',1,CURRENT_TIMESTAMP(6)),
 (3,1,2 ,'2024-10-09',12,'2024-10-16',1,CURRENT_TIMESTAMP(6)),
 (4,1,3 ,'2024-10-10',11,'2024-10-17',1,CURRENT_TIMESTAMP(6)),
 (5,2,4 ,'2024-10-14',16,'2024-10-21',1,CURRENT_TIMESTAMP(6)),
 (6,2,4 ,'2024-10-21',23,'2024-10-28',1,CURRENT_TIMESTAMP(6)),
 (7,2,5 ,'2024-10-14',45,'2024-10-21',1,CURRENT_TIMESTAMP(6)),
 (8,2,6 ,'2024-10-14',30,'2024-10-21',1,CURRENT_TIMESTAMP(6)),
 (9,3,7 ,'2024-10-12',12,'2024-10-19',1,CURRENT_TIMESTAMP(6)),
 (10,3,7,'2024-10-19',23,'2024-10-26',1,CURRENT_TIMESTAMP(6)),
 (11,3,8,'2024-10-10',12,'2024-10-17',1,CURRENT_TIMESTAMP(6)),
 (12,3,9,'2024-10-11', 1,'2024-10-18',1,CURRENT_TIMESTAMP(6)),
 (13,4,10,'2024-10-16',24,'2024-10-30',1,CURRENT_TIMESTAMP(6)),
 (14,5,11,'2024-10-10',47,'2024-10-17',1,CURRENT_TIMESTAMP(6)),
 (15,5,11,'2024-10-19',60,'2024-10-26',1,CURRENT_TIMESTAMP(6)),
 (16,5,12,'2024-10-11',45, NULL         ,1,CURRENT_TIMESTAMP(6)),
 (17,5,13,'2024-10-12',23, NULL         ,1,CURRENT_TIMESTAMP(6));

/* Einde script */
