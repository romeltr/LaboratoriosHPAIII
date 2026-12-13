USE master;
GO

IF DB_ID(N'HPA_CRUDWeb') IS NULL
    CREATE DATABASE HPA_CRUDWeb;
GO

USE HPA_CRUDWeb;
GO

IF OBJECT_ID(N'dbo.Usuarios', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Usuarios
    (
        IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(80) NOT NULL,
        Apellido NVARCHAR(80) NOT NULL,
        Correo NVARCHAR(150) NOT NULL,
        FechaNacimiento DATE NOT NULL,
        Estado BIT NOT NULL DEFAULT 1,
        FechaInsercion DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        FechaModificacion DATETIME2 NULL,
        FechaEliminacion DATETIME2 NULL
    );
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_listar
AS
BEGIN
    SET NOCOUNT ON;

    SELECT IdUsuario, Nombre, Apellido, Correo, FechaNacimiento
    FROM dbo.Usuarios
    WHERE Estado = 1
    ORDER BY IdUsuario DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_read
    @IdUsuario INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT IdUsuario, Nombre, Apellido, Correo, FechaNacimiento
    FROM dbo.Usuarios
    WHERE IdUsuario = @IdUsuario
      AND Estado = 1;
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_create
    @Nombre NVARCHAR(80),
    @Apellido NVARCHAR(80),
    @Correo NVARCHAR(150),
    @FechaNacimiento DATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Usuarios
        (Nombre, Apellido, Correo, FechaNacimiento)
    VALUES
        (@Nombre, @Apellido, @Correo, @FechaNacimiento);
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_update
    @IdUsuario INT,
    @Nombre NVARCHAR(80),
    @Apellido NVARCHAR(80),
    @Correo NVARCHAR(150),
    @FechaNacimiento DATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Usuarios
    SET Nombre = @Nombre,
        Apellido = @Apellido,
        Correo = @Correo,
        FechaNacimiento = @FechaNacimiento,
        FechaModificacion = SYSDATETIME()
    WHERE IdUsuario = @IdUsuario
      AND Estado = 1;

    IF @@ROWCOUNT = 0
        THROW 50001, 'El usuario ya no está disponible.', 1;
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_delete
    @IdUsuario INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Usuarios
    SET Estado = 0,
        FechaEliminacion = SYSDATETIME(),
        FechaModificacion = SYSDATETIME()
    WHERE IdUsuario = @IdUsuario
      AND Estado = 1;

    IF @@ROWCOUNT = 0
        THROW 50001, 'El usuario ya no está disponible.', 1;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Usuarios)
BEGIN
    INSERT INTO dbo.Usuarios
        (Nombre, Apellido, Correo, FechaNacimiento)
    VALUES
        (N'Ana', N'Gómez', N'ana@example.com', '20000315'),
        (N'Luis', N'Pérez', N'luis@example.com', '19980920');
END;
GO

EXEC dbo.sp_listar;