ALTER PROCEDURE sp_GetUsersWithCountry
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        U.Id_user, 
        U.UserName, 
        U.Id_Country, -- <--- AGREGA ESTA LÍNEA
        ISNULL(C.Country, 'Sin País') AS CountryName 
    FROM UserTable U
    LEFT JOIN Country C ON U.Id_Country = C.Id_Country;
END;