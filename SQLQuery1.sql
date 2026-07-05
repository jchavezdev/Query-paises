USE generacion38;

CREATE TABLE UserTable(
    Id_user INT IDENTITY(1,1) PRIMARY KEY,
    UserName VARCHAR(100),
    Id_Country INT, -- Cambiado de VARCHAR a INT para coincidir
    CONSTRAINT FK_User_Country FOREIGN KEY (Id_Country) 
        REFERENCES Country(Id_Country)
);

CREATE TABLE Country(
	Id_Country INT IDENTITY(1,1) primary key,
	Country VARCHAR(100)
)

SELECT * FROM Country;
INSERT INTO Country VALUES ('Francia');
INSERT INTO Country VALUES ('México');
INSERT INTO Country VALUES (NULL);

SELECT * FROM UserTable;
INSERT INTO UserTable (UserName,Id_Country) VALUES ('Estefany', 1);
INSERT INTO UserTable (UserName,Id_Country) VALUES ('Carla', 2);
INSERT INTO UserTable (UserName,Id_Country) VALUES ('Oscar', 3);

SELECT 
    U.Id_user, 
    U.UserName, 
    C.Country AS PaisNombre
FROM UserTable U
LEFT JOIN Country C ON U.Id_Country = C.Id_Country;

EXEC sp_GetUsersWithCountry;