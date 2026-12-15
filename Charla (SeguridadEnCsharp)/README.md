# 🔎 Investigación #1 (Seguridad en C# y validaciones)

**🗓️ Fecha:** 16/09/2026

## 📖 Contenido del repositorio

Programa en C# que demuestra **principios de seguridad y validaciones** mediante tres escenarios, accesibles desde un formulario principal.

- **Escenario 1 (Contraseñas seguras):** Registro de usuarios con validación de campos mediante `ErrorProvider`. La contraseña se guarda en SQL Server como hash **BCrypt**.
- **Escenario 2 (SQL Injection y validación):** Búsqueda de un usuario mediante una consulta **parametrizada**, validando que el campo no esté vacío ni supere los 50 caracteres.
- **Escenario 3 (Mínimo privilegio):** Inicio de sesión con roles (**Administrador** y **Empleado**). Solo el administrador puede agregar o eliminar usuarios.

Clases principales del proyecto `SeguridadCSharpDemo`:

| Clase | Función |
| --- | --- |
| `Usuario` | Clase base; mantiene la contraseña privada y expone `ValidarPassword()`. |
| `Administrador` | Hereda de `Usuario` y sobrescribe el permiso para gestionar usuarios. |
| `Empleado` | Hereda de `Usuario`, sin permisos de gestión. |
| `RolUsuario` | Enumeración con los roles disponibles. |
| `GestorUsuarios` | Administra la lista de usuarios en memoria del Escenario 3. |
| `SesionActual` | Guarda el usuario que inició sesión y consulta sus permisos. |
| `DatabaseHelper` | Contiene las cadenas de conexión y la creación de la base de datos. |

## 💻 Tecnologías

C#, Windows Forms (.NET Framework 4.7.2), SQL Server Express, BCrypt.Net-Next

**Autor:** Rómel Tadeo Rodríguez González

## 🧩 Dependencias

| Paquete NuGet | Versión | Uso |
| --- | --- | --- |
| `BCrypt.Net-Next` | 4.2.0 | Generar el hash de las contraseñas |
| `Microsoft.Data.SqlClient` | 7.0.3 | Conexión con SQL Server |

Las demás dependencias que aparecen en `packages.config` se instalan junto con estos paquetes.

## 🛠️ Instalación de las tecnologías

### Requisitos previos

- Sistema operativo **Windows 10 u 11** (Windows Forms con .NET Framework solo se ejecuta en Windows).
- [Git](https://git-scm.com/downloads) para clonar el repositorio (opcional si descargas el ZIP).
- Conexión a internet la primera vez, para restaurar los paquetes NuGet.

### 1. Instalar Visual Studio

1. Descarga **Visual Studio Community** (gratuito) desde <https://visualstudio.microsoft.com/es/downloads/>. Usa la versión **2022 (17.14 o superior)** o **2026**, para poder abrir archivos `.slnx`.
2. En el **Visual Studio Installer**, marca la carga de trabajo **"Desarrollo de escritorio con .NET"**.
3. En **Componentes individuales**, verifica que esté marcado el **paquete de destino de .NET Framework 4.7.2**.
4. Haz clic en **Instalar** y reinicia el equipo si el instalador lo solicita.

### 2. Instalar SQL Server y crear la base de datos

1. Descarga e instala **SQL Server Express** desde <https://www.microsoft.com/es-es/sql-server/sql-server-downloads>.
2. Instala **SQL Server Management Studio (SSMS)**.
3. Conéctate a tu instancia y ejecuta este script:

```sql
CREATE DATABASE SeguridadCSharpDemoDB;
GO

USE SeguridadCSharpDemoDB;
GO

CREATE TABLE Usuarios
(
    IdUsuario    INT IDENTITY(1,1) PRIMARY KEY,
    Usuario      VARCHAR(50)  NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Activo       BIT          NOT NULL DEFAULT 1
);
```

### 3. Clonar el repositorio

```bash
git clone <URL-DEL-REPOSITORIO>
cd <NOMBRE-DEL-REPOSITORIO>
```

O bien descarga el repositorio como ZIP desde GitHub (**Code → Download ZIP**) y extráelo.

### 4. Configurar la cadena de conexión

Abre `DatabaseHelper.cs` y cambia el nombre del servidor en `ConexionMaster` y `ConexionBD` por el de tu instancia:

```csharp
@"Server=TU_EQUIPO\SQLEXPRESS;
  Database=SeguridadCSharpDemoDB;
  Integrated Security=True;
  TrustServerCertificate=True;"
```

### 5. Abrir y ejecutar el proyecto

1. Abre Visual Studio y selecciona **Abrir un proyecto o una solución**.
2. Abre `SeguridadCSharpDemo/SeguridadCSharpDemo.slnx`.
3. Haz clic derecho en la solución y selecciona **Restaurar paquetes NuGet**.
4. Compila con **Ctrl + Shift + B** y ejecuta con **F5**.

### Solución de problemas comunes

| Problema | Solución |
| --- | --- |
| Visual Studio no abre el archivo `.slnx` | Actualiza Visual Studio o abre `SeguridadCSharpDemo.csproj` directamente. |
| Error "targeting pack for .NET Framework not found" | Instala el .NET Framework 4.7.2 Developer Pack. |
| Faltan referencias a `BCrypt` o `Microsoft.Data.SqlClient` | Restaura los paquetes NuGet y vuelve a compilar. |
| No se pudo conectar con SQL Server | Verifica que el servicio esté en ejecución y que el nombre del servidor en `DatabaseHelper.cs` sea el correcto. |
| Error "Invalid object name 'Usuarios'" | Ejecuta el script del paso 2. |

## 🔐 Información importante

- **Usuarios de prueba del Escenario 3:**

| Usuario | Contraseña | Rol |
| --- | --- | --- |
| `admin` | `Admin123` | Administrador |
| `empleado` | `Empleado123` | Empleado |

- **Dos almacenes de usuarios:** los Escenarios 1 y 2 usan la tabla `Usuarios` de SQL Server. El Escenario 3 usa una lista en memoria, por lo que un usuario registrado en el Escenario 1 no puede iniciar sesión en el Escenario 3, y los cambios del Escenario 3 se pierden al cerrar el programa.
- **Contraseñas:** el hash BCrypt se aplica en el Escenario 1. Las contraseñas del Escenario 3 se comparan en memoria sin hash, ya que ese escenario se centra en los permisos.
- **Validaciones del registro:** el usuario debe tener al menos 3 caracteres, la contraseña al menos 8, y ambas contraseñas deben coincidir.
- **SQL Injection:** el valor escrito se envía como el parámetro `@Usuario` y no se concatena a la consulta. Puedes probarlo buscando `' OR '1'='1`, que no devuelve ningún usuario.
- **Mínimo privilegio:** el botón de gestión se oculta al empleado y, además, el permiso se vuelve a comprobar antes de abrir el formulario y antes de agregar o eliminar.

## 📸 Capturas de resultados

### Menú principal: Permite acceder a los tres escenarios.

<!-- Pegar aquí la captura -->

### Escenario 1 (Registro seguro): Valida los campos y guarda la contraseña como hash BCrypt.

<!-- Pegar aquí la captura -->

### Base de datos (tabla Usuarios): La columna `PasswordHash` almacena el hash, no la contraseña en texto plano.

<!-- Pegar aquí la captura -->

### Escenario 2 (SQL Injection): La consulta parametrizada trata la entrada como un dato.

<!-- Pegar aquí la captura -->

### Escenario 3 (Administrador): Puede consultar y gestionar usuarios.

<!-- Pegar aquí la captura -->

### Escenario 3 (Empleado): Puede consultar usuarios, pero no ve la opción de gestión.

<!-- Pegar aquí la captura -->
