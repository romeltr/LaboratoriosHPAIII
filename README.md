# 🔎 Laboratorios de Herramientas de la Programación Aplicada III (.NET)

**🗓️ Periodo:** 06/09/2026 – 23/11/2026 (II semestre de 2026)

## 📖 Contenido del repositorio

Colección de laboratorios, talleres, parciales y una investigación desarrollados en C# durante el curso. El recorrido va desde los controles básicos de Windows Forms y las salidas por consola, pasando por validaciones, bases de datos, programación en capas y seguridad (hash de contraseñas), hasta una aplicación web con ASP.NET Web Forms.

| Carpeta | Fecha | Tema | Tipo de proyecto |
| --- | --- | --- | --- |
| `Laboratorio1` | 24/09/2026 | Controles básicos, descuentos y estructuras condicionales | Windows Forms |
| `Laboratorio2` | 06/09/2026 | Salidas por consola y primeras clases (POO) | Consola |
| `Libreta de calificaciones` | 14/09/2026 | Taller #1: ciclos `while` para calcular promedios | Consola |
| `Laboratorio3  (Validaciones y Estáticos)` | 14/09/2026 | Validaciones en la entrada de usuarios, formularios MDI y juego de Craps | Windows Forms y consola |
| `Charla (SeguridadEnCsharp)` | 16/09/2026 | Investigación #1: seguridad en C# y validaciones | Documentación |
| `Laboratorio4 (Base de Datos)` | 24/09/2026 | Registro de productos con imagen en MySQL | Windows Forms |
| `Laboratorio5 DiccionarioListasSobrecargaEstREcurs` | 28/09/2026 | Diccionarios, listas, sobrecarga, estadística y recursividad | Consola |
| `Parcial 2` | 05/11/2026 | Programación en capas con inicio de sesión y contraseña hasheada | Windows Forms |
| `Parcial 3` | 09/11/2026 | Polimorfismo, serialización JSON y login con BCrypt | Consola y Windows Forms |
| `Laboratorio6 (ASP.NET)` | 23/11/2026 | CRUD de usuarios con ASP.NET Web Forms y SQL Server | Aplicación web |

## 🗂️ Estructura del repositorio

```text
LaboratoriosHPAIII/
├── Laboratorio1/
│   ├── Pract1-Controles/
│   ├── Pract2-Descuentos/
│   └── Pract8-Estructuralf/
├── Laboratorio2/
│   ├── Lab2Actividad1/
│   ├── Lab2Actividad2/
│   └── Lab2Actividad3/            (proyecto Clasepruebas)
├── Libreta de calificaciones/
│   ├── EjemploWhile/
│   └── EjemploWhile2/
├── Laboratorio3  (Validaciones y Estáticos)/
│   ├── EjemploGrid/
│   ├── FormsActividad3/
│   └── JuegodeCraps/
├── Charla (SeguridadEnCsharp)/
├── Laboratorio4 (Base de Datos)/
│   └── Lab4Actividad1/            (incluye productosdb.sql)
├── Laboratorio5 DiccionarioListasSobrecargaEstREcurs/
│   ├── DictionarioPracticasDatos/
│   └── ConsultasSQL.txt
├── Parcial 2/
│   └── ProyectoLoginCapas/        (Entidades, Datos, Negocios, Forms, BaseDeDatos)
├── Parcial 3/
│   ├── Act1/                      (figuras geométricas)
│   ├── Act2/                      (serialización JSON)
│   └── Act3/                      (login con BCrypt, incluye BaseDeDatos)
└── Laboratorio6 (ASP.NET)/        (CRUDWeb, scripts SQL de HPA_CRUDWeb)
```

Cada carpeta cuenta además con su propio `README.md` con el detalle de la entrega. Las carpetas de los laboratorios 2 al 6 incluyen también el archivo `Pagina de presentacion.pdf`.

## 📚 Detalle de las entregas

### Laboratorio #1 — Controles básicos

Primeros formularios de Windows Forms.

- **Pract1-Controles:** uso inicial de los controles básicos para armar un formulario funcional, con cambio de textos en cajas de texto según lo que introduce el usuario.
- **Pract2-Descuentos:** cálculo del descuento de una venta a partir de un conjunto de reglas. Con compras de 500 o más se aplica 30 %, de 300 a 499 se aplica 20 %, de 100 a 299 se aplica 10 %, y por debajo de 100 no hay descuento. Muestra el descuento, el porcentaje y el valor final.
- **Pract8-Estructuralf:** estructuras condicionales en C# aplicadas a una calculadora simple con `RadioButton` para elegir la operación (suma, resta, multiplicación y división).

### Laboratorio #2 — Salidas por consola y primeras clases

Aplicaciones de consola que introducen la programación orientada a objetos con el ejemplo del libro de calificaciones.

- **Lab2Actividad1:** primera salida por consola. Crea un objeto de la clase `LibroCalificacion` y llama a su método `MostrarMensaje`.
- **Lab2Actividad2:** primera clase con un método que recibe un parámetro (`MiLibroCalificaciones.MostrarMensaje(string nombreCurso)`).
- **Lab2Actividad3 (Clasepruebas):** clase `LibroCalificacion` con constructor, campos privados y propiedades (`NombreCurso` y `Nota`). Se crean varios objetos y se leen datos del usuario con validación mediante `TryParse`.

### Taller #1 — Libreta de calificaciones

Salida por consola que almacena datos de forma repetitiva hasta cumplir una condición.

- **EjemploWhile:** ciclo `while` que recibe 10 notas y, al completarlas, calcula el promedio de la clase.
- **EjemploWhile2:** ciclo `while` que se detiene al ingresar el valor centinela `-1`; cuenta las notas ingresadas y calcula el promedio.

### Laboratorio #3 — Validaciones y estáticos

Programación con validaciones en la entrada de los usuarios.

- **EjemploGrid:** formulario que valida datos de entrada y los registra. Usa `DataGridView` para mostrar los datos validados, `ErrorProvider` para señalar las cajas de texto con error y la clase estática `Utilidades` (por ejemplo `EsCorreoValido` y `EstaEnBlanco`).
- **FormsActividad3:** formulario `MDI` padre capaz de abrir otro formulario como hijo (`MdiParent`).
- **JuegodeCraps:** aplicación de consola que imita el juego de Craps con funciones aleatorias; suma los dados para determinar al ganador.

### Investigación #1 — Seguridad en C# y validaciones

Documentación del proyecto `SeguridadCSharpDemo`, que demuestra principios de seguridad mediante tres escenarios.

- **Escenario 1 (contraseñas seguras):** registro de usuarios con validación mediante `ErrorProvider`; la contraseña se guarda en SQL Server como hash BCrypt.
- **Escenario 2 (SQL Injection y validación):** búsqueda de usuario con consulta parametrizada.
- **Escenario 3 (mínimo privilegio):** inicio de sesión con roles Administrador y Empleado; solo el administrador agrega o elimina usuarios.

### Laboratorio #4 — Base de datos

- **Lab4Actividad1:** formulario para registrar productos (nombre, precio, cantidad e imagen) en MySQL y visualizarlos en un `DataGridView`.
  - **Registrar, modificar y eliminar** productos mediante consultas parametrizadas (`InsertSeguro`, `UpdateSeguro`).
  - **Búsqueda** en tiempo real por id, nombre, precio o cantidad.
  - **Imagen** seleccionada con `OpenFileDialog` (jpg, jpeg, png, bmp) y guardada como `byte[]`.
  - **Validaciones** con las clases `ValidatorTexto`, `ValidadorEntero` y `ValidadorDecimal`, que implementan `IValidatorCampo`.
  - **Acceso a datos** centralizado en la clase `Conexion`.

### Laboratorio #5 — Diccionarios, listas, sobrecarga, estadística y recursividad

Prácticas de estructuras de datos y técnicas de programación con salida por consola.

- **Diccionarios y listas:** `Dictionary<string, object>` y `List<string>` para generar dinámicamente la cláusula `SET` de un `UPDATE` y la sentencia `INSERT` con parámetros.
- **Estadística:** simulación de 6000 lanzamientos de un dado con `Random` y `switch`, mostrando la frecuencia de cada cara.
- **Sobrecarga de métodos:** dos métodos `Cuadrado`, uno para `int` y otro para `double`.
- **Recursividad:** factorial de 0 a 10 con un método recursivo.
- **ConsultasSQL.txt:** ejemplos de consultas con inyección de datos sobre `productosdb` (condición siempre verdadera, ralentización con `SLEEP` y comentario `--`).

> `Program.cs` ejecuta la práctica de estadística; las demás están como bloques comentados al final del archivo. Para probar otra práctica, comenta el contenido de `Main` y descomenta el bloque correspondiente.

### Parcial #2 — Programación en capas

Registro e inicio de sesión de usuarios con contraseña hasheada.

| Capa | Función | Referencia a | Paquete NuGet |
| --- | --- | --- | --- |
| **Entidades** | Entidad `E_Usuario` | — | — |
| **Datos** | Acceso a MySQL mediante procedimientos almacenados; no hashea ni valida contraseñas | Entidades | `MySql.Data` 8.0.33 |
| **Negocios** | Política de contraseña y la interfaz `IHashService` (hashear al registrar y verificar al iniciar sesión) | Datos, Entidades | — |
| **Forms** | Tres formularios: inicio de sesión, registro y formulario principal | Negocios, Entidades | — |

Flujo: `Forms → Negocios → Datos → Entidades`. Los formularios no conocen la capa de datos ni MySQL; solo llaman a `N_Usuario`.

### Parcial #3 — Tres actividades

- **Act1 (figuras geométricas):** consola que aplica herencia, polimorfismo y clases abstractas. La clase abstracta `Figura` define `CalcularArea()` y `CalcularPerimetro()`; `Rectangulo`, `Cuadrado` y `Triangulo` (área con la fórmula de Herón) las sobrescriben.
- **Act2 (serialización JSON):** consola que convierte un objeto anónimo `persona` (`Nombre`, `Edad`, `Ciudad`) a JSON con `JsonConvert.SerializeObject()` de `Newtonsoft.Json`.
- **Act3 (login con BCrypt):** formulario de Windows Forms que registra usuarios e inicia sesión guardando la contraseña con BCrypt (`BCrypt.Net-Next`). La base `logindb` tiene dos tablas: `usuarios` (`id`, `nombre`, `usuario`, `password_hash`) e `intentos` (`id`, `usuario`, `exitoso`, `fecha`), esta última para registrar cada acceso exitoso o fallido.

### Laboratorio #6 — CRUD de usuarios con ASP.NET Web Forms

Aplicación web para administrar usuarios con ASP.NET Web Forms, C# y SQL Server, usando página maestra, procedimientos almacenados y Bootstrap.

- **Site1.Master:** página maestra con el menú y el contenido compartido (`ContentPlaceHolder` `ContenidoPrincipal`).
- **Index.aspx:** lista los usuarios activos en un `GridView`.
- **Crud.aspx:** formulario con las acciones `nuevo`, `ver`, `editar` y `eliminar`, determinadas por los parámetros `id` y `accion` de la dirección.
- **DatosUsuarios.cs:** acceso a datos con ADO.NET (`SqlConnection`, `SqlCommand`, `SqlParameter`, `SqlDataAdapter`, `DataTable`).
- **Procedimientos almacenados:** `sp_listar`, `sp_read`, `sp_create`, `sp_update` y `sp_delete`.
- **Eliminación lógica:** el usuario se marca como inactivo (`Estado = 0`) y se registra `FechaEliminacion`; también se guardan `FechaInsercion` y `FechaModificacion`.
- **Validaciones:** campos obligatorios, longitud máxima (80 caracteres para nombre y apellido, 150 para el correo), formato de correo y fecha de nacimiento válida y no posterior a la fecha actual.

## 💻 Tecnologías

| Entrega | Plataforma | Base de datos | Paquetes o bibliotecas |
| --- | --- | --- | --- |
| Laboratorio 1 | Windows Forms, .NET Framework 4.7.2 | — | — |
| Laboratorio 2 | Consola, .NET 10 | — | — |
| Libreta de calificaciones | Consola, .NET 10 | — | — |
| Laboratorio 3: EjemploGrid y FormsActividad3 | Windows Forms, .NET Framework 4.7.2 | — | — |
| Laboratorio 3: JuegodeCraps | Consola, .NET 10 | — | — |
| Charla (SeguridadEnCsharp) | Windows Forms, .NET Framework 4.7.2 | SQL Server Express | `BCrypt.Net-Next` 4.2.0, `Microsoft.Data.SqlClient` 7.0.3 |
| Laboratorio 4 | Windows Forms, .NET Framework 4.7.2 | MySQL 8, MySQL Workbench | `MySql.Data` 26.7.0 y sus paquetes auxiliares |
| Laboratorio 5 | Consola, .NET 10 | — | — |
| Parcial 2 | Windows Forms, .NET Framework 4.7.2 (en capas) | MySQL 8 | `MySql.Data` 8.0.33 |
| Parcial 3: Act1 | Consola, .NET 10 | — | — |
| Parcial 3: Act2 | Consola, .NET 10 | — | `Newtonsoft.Json` 13.0.4 |
| Parcial 3: Act3 | Windows Forms, .NET Framework 4.7.2 | MySQL 8 | `BCrypt.Net-Next` 4.0.3, `MySql.Data` 8.0.33 |
| Laboratorio 6 | ASP.NET Web Forms, .NET Framework 4.8, IIS Express | SQL Server / SQL Server Express | ADO.NET (`System.Data.SqlClient`), Bootstrap 5.3.8 (CDN) |

Lenguaje en todo el repositorio: **C#**. Entorno de desarrollo: **Visual Studio**.

## 🛠️ Instalación de las tecnologías

### Requisitos previos

- Sistema operativo **Windows 10 u 11**. Los proyectos de Windows Forms y ASP.NET Web Forms con .NET Framework solo se ejecutan en Windows. Los proyectos de consola en .NET 10 también funcionan en macOS y Linux.
- Mínimo 8 GB de RAM y alrededor de 15 GB de espacio libre en disco.
- [Git](https://git-scm.com/downloads) para clonar el repositorio (opcional si descargas el ZIP).
- Conexión a internet la primera vez (descarga de paquetes NuGet) y, en el Laboratorio 6, para cargar Bootstrap desde su CDN.

### 1. Instalar Visual Studio

1. Descarga **Visual Studio Community** (gratuito) desde <https://visualstudio.microsoft.com/es/downloads/>. Usa la versión **2022 (17.14 o superior)** o **2026** para poder abrir los archivos `.slnx`.
2. En el **Visual Studio Installer**, marca las cargas de trabajo:
   - **Desarrollo de escritorio con .NET** (Windows Forms y consola).
   - **ASP.NET y desarrollo web** (solo para el Laboratorio 6).
3. En **Componentes individuales**, verifica que estén marcados:
   - **.NET Framework 4.7.2 SDK** y sus herramientas de destino (*targeting pack*).
   - **.NET Framework 4.8 SDK** y sus herramientas de destino (Laboratorio 6).
   - **SDK de .NET 10** (proyectos de consola).
   - **Herramientas y plantillas de proyectos de .NET Framework** (Laboratorio 6).
4. Haz clic en **Instalar** y reinicia el equipo si el instalador lo solicita.

> Si ya tienes Visual Studio instalado: abre **Visual Studio Installer → Modificar** y agrega las cargas de trabajo y componentes anteriores.

### 2. Verificar .NET Framework

1. Abre **PowerShell** y ejecuta:

   ```powershell
   Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" | Select-Object Release, Version
   ```

2. Un valor de `Release` igual o mayor a **528040** indica que tienes .NET Framework 4.8 o superior, lo que cubre también el 4.7.2.
3. Si no está instalado, descarga el **.NET Framework 4.8 Developer Pack** desde <https://dotnet.microsoft.com/es-es/download/dotnet-framework/net48>.

### 3. Instalar el SDK de .NET 10 (proyectos de consola)

1. Descarga el **SDK de .NET 10** desde <https://dotnet.microsoft.com/es-es/download/dotnet/10.0> y ejecuta el instalador.
2. Abre una terminal nueva y verifica la instalación:

   ```bash
   dotnet --version
   ```

3. El resultado debe comenzar con `10.`

### 4. Instalar MySQL (Laboratorios 4 y 5, Parcial 2 y Parcial 3)

1. Descarga **MySQL Installer for Windows** desde <https://dev.mysql.com/downloads/installer/> y elige la instalación **Custom**.
2. Instala **MySQL Server** (versión 8.x) y **MySQL Workbench**.
3. En la configuración del servidor usa **Development Computer**, puerto **3306**, autenticación **Use Strong Password Encryption**, y define una **contraseña para el usuario `root`**: la necesitarás en las cadenas de conexión.
4. Configura MySQL como **servicio de Windows** con inicio automático y verifica que el servicio **MySQL80** esté en ejecución (`services.msc`).

### 5. Instalar SQL Server (Laboratorio 6 y Charla)

1. Descarga e instala **SQL Server Express** desde <https://www.microsoft.com/es-es/sql-server/sql-server-downloads>.
2. Instala **SQL Server Management Studio (SSMS)**.
3. Anota el nombre de tu instancia (por ejemplo, `NOMBRE-DEL-EQUIPO\SQLEXPRESS`); lo usarás en las cadenas de conexión.

### 6. Clonar el repositorio

```bash
git clone https://github.com/romeltr/LaboratoriosHPAIII.git
cd LaboratoriosHPAIII
```

O bien descarga el repositorio como ZIP desde GitHub (**Code → Download ZIP**) y extráelo.

### 7. Crear las bases de datos

| Entrega | Motor | Base de datos | Script |
| --- | --- | --- | --- |
| Laboratorio 4 | MySQL | `productosdb` | `Laboratorio4 (Base de Datos)/Lab4Actividad1/productosdb.sql` (crea la base, la tabla `productos` y sus datos) |
| Laboratorio 5 | MySQL | `productosdb` | `ConsultasSQL.txt` (consultas de ejemplo; usa la base del Laboratorio 4) |
| Parcial 2 | MySQL | `productosdb` | `Parcial 2/ProyectoLoginCapas/ProyectoLoginCapas/BaseDeDatos/productosUsuarios.sql` (tablas, datos y procedimientos almacenados; **no** crea la base de datos) |
| Parcial 3, Act3 | MySQL | `logindb` | `Parcial 3/Act3/BaseDeDatos/logindb.sql` (crea la base y las tablas) y `Parcial 3/Act3/p2act3logindb.sql` (volcado de la base con datos de prueba) |
| Charla | SQL Server | `SeguridadCSharpDemoDB` | Script indicado en el `README.md` de la carpeta |
| Laboratorio 6 | SQL Server | `HPA_CRUDWeb` | `Laboratorio6 (ASP.NET)/HPA_CRUDWeb.sql` (base, tabla `Usuarios` y procedimientos almacenados). `HPA_CRUDWeb_Completa.sql` es el script completo generado desde SSMS y `MostrarUsuarios.sql` tiene el mismo contenido que `HPA_CRUDWeb.sql` |

**MySQL:** desde la terminal, ubícate en la carpeta del script e impórtalo.

```bash
# Laboratorio 4 (el script crea la base de datos)
mysql -u root -p < productosdb.sql

# Parcial 2 (primero crea la base y luego importa)
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS productosdb;"
mysql -u root -p productosdb < productosUsuarios.sql

# Parcial 3, Act3
mysql -u root -p < BaseDeDatos/logindb.sql
mysql -u root -p logindb < p2act3logindb.sql
```

También puedes abrir los scripts en **MySQL Workbench** y ejecutarlos.

**SQL Server:** abre SSMS, conéctate a tu instancia, abre el script y presiona **Execute**. En el Laboratorio 6 puedes comprobar la instalación con:

```sql
EXEC HPA_CRUDWeb.dbo.sp_listar;
```

### 8. Configurar las cadenas de conexión

Cada proyecto con base de datos trae la conexión definida en un archivo distinto. Reemplaza los valores por los de tu equipo.

| Entrega | Archivo | Dónde |
| --- | --- | --- |
| Laboratorio 4 | `Laboratorio4 (Base de Datos)/Lab4Actividad1/Lab4Actividad1/Conexion.cs` | Variable `cadenaConexion` |
| Parcial 2 | `Parcial 2/ProyectoLoginCapas/ProyectoLoginCapas/Datos/D_Conexion.cs` | Variable `cadenaConexion` |
| Parcial 3, Act3 | `Parcial 3/Act3/LoginBCrypt/Form1.cs` | Constante `Cn` |
| Charla | `DatabaseHelper.cs` | `ConexionMaster` y `ConexionBD` |
| Laboratorio 6 | `Laboratorio6 (ASP.NET)/Web.config` | Conexión `ConexionSQL` |

Ejemplo para MySQL:

```csharp
private static string cadenaConexion =
    "Server=localhost;Database=productosdb;Uid=root;Pwd=TU_CONTRASEÑA;";
```

Ejemplo para SQL Server (Laboratorio 6):

```xml
<connectionStrings>
  <add name="ConexionSQL"
       connectionString="Data Source=SERVIDOR\INSTANCIA;Initial Catalog=HPA_CRUDWeb;Integrated Security=True;TrustServerCertificate=True;"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

> Con `Integrated Security=True` la aplicación usa la cuenta de Windows con la que se ejecuta, y esa cuenta debe tener acceso a la base de datos.

### 9. Restaurar los paquetes NuGet

1. Abre la solución en Visual Studio.
2. Haz clic derecho sobre la solución → **Restaurar paquetes NuGet**.
3. Si no se restauran, abre **Herramientas → Administrador de paquetes NuGet → Consola** y ejecuta:

   ```powershell
   Update-Package -reinstall
   ```

En `Parcial 3/Act2` también puedes instalar la biblioteca desde la terminal, dentro de la carpeta del proyecto:

```bash
dotnet add package Newtonsoft.Json
```

### 10. Abrir y ejecutar cada proyecto

**Proyectos de Windows Forms** (Laboratorios 1, 3 y 4, Parcial 2 y Parcial 3 Act3):

1. Abre Visual Studio y selecciona **Abrir un proyecto o una solución**.
2. Entra a la carpeta del proyecto y abre su archivo de solución (`.slnx`, o `.sln` en `Parcial 2/ProyectoLoginCapas/ProyectoLoginCapas/ProyectoLoginCapas.sln` y `Parcial 3/Act3/LoginBCrypt.sln`).
3. Verifica la plataforma de destino (clic derecho en el proyecto → **Propiedades → Aplicación → Plataforma de destino**): **.NET Framework 4.7.2**.
4. En el Parcial 2, verifica que el proyecto de inicio sea **Forms** (clic derecho en `Forms` → **Establecer como proyecto de inicio**).
5. Compila con **Ctrl + Shift + B** y ejecuta con **F5**.

**Proyectos de consola** (Laboratorios 2 y 5, Libreta de calificaciones, JuegodeCraps, Parcial 3 Act1 y Act2):

```bash
cd "<carpeta del proyecto que contiene el .csproj>"
dotnet run
```

O desde Visual Studio: abre la solución y ejecuta con **Ctrl + F5** para que la consola permanezca abierta al terminar.

**Laboratorio 6 (ASP.NET):**

1. Abre `Laboratorio6 (ASP.NET)/CRUDWeb.slnx` (o `CRUDWeb.csproj`).
2. Verifica que el destino sea **.NET Framework 4.8**.
3. Ejecuta con **F5**. La aplicación se abre en el navegador mediante **IIS Express**.

> El archivo `.slnx` es el nuevo formato de solución de Visual Studio. Si tu versión no lo reconoce, abre directamente el `.csproj` del proyecto.

### Solución de problemas comunes

| Problema | Solución |
| --- | --- |
| No aparece la plantilla de Windows Forms | Instala la carga de trabajo "Desarrollo de escritorio con .NET" desde Visual Studio Installer. |
| Solo aparecen plantillas de ASP.NET Core | Instala las herramientas y plantillas de proyectos de .NET Framework y la carga de trabajo "ASP.NET y desarrollo web". |
| Error "targeting pack for .NET Framework not found" | Instala el componente individual de .NET Framework 4.7.2 (o 4.8) desde Visual Studio Installer. |
| Visual Studio no abre el archivo `.slnx` | Actualiza Visual Studio (2022 17.14 o superior) o abre el `.csproj` directamente. |
| `dotnet` no se reconoce como comando | Instala el SDK de .NET 10 y abre una terminal nueva. |
| Error "The current .NET SDK does not support targeting .NET 10.0" | Instala el SDK de .NET 10 o superior. |
| El diseñador del formulario no abre | Compila la solución primero (**Ctrl + Shift + B**) y reabre el formulario. |
| Error "The type or namespace 'MySql' / 'Newtonsoft' / 'BCrypt' could not be found" | Restaura los paquetes NuGet y vuelve a compilar. |
| `Unable to connect to any of the specified MySQL hosts` | Verifica que el servicio **MySQL80** esté iniciado y que el puerto 3306 esté libre. |
| `Access denied for user 'root'` | La contraseña de la cadena de conexión no coincide con la de tu servidor MySQL. |
| `Unknown database` o `Table ... doesn't exist` | Crea la base de datos e importa el script correspondiente (paso 7). |
| `Authentication method 'caching_sha2_password' is not supported` | Actualiza `MySql.Data` o crea el usuario con `mysql_native_password`. |
| No se pudo conectar con SQL Server | Verifica que el servicio esté en ejecución y que `Data Source` corresponda al nombre de tu instancia. |
| Error "Invalid object name 'Usuarios'" | Ejecuta el script de la base de datos en SSMS (paso 7). |
| Los estilos de Bootstrap no se cargan (Laboratorio 6) | Comprueba tu conexión a internet; Bootstrap se carga desde un CDN. |
| Los acentos se ven mal en la consola | Ejecuta la aplicación desde una terminal con codificación UTF-8. |
| La consola se cierra al terminar | Ejecuta con **Ctrl + F5** o agrega `Console.ReadKey();` al final de `Main`. |
| El proyecto no abre en Mac o Linux | Windows Forms y ASP.NET Web Forms con .NET Framework requieren Windows; usa una máquina virtual con Windows. |

## 🔐 Información importante

- **Contraseñas en las cadenas de conexión:** los proyectos de MySQL traen una contraseña de ejemplo (`psswd`). Cámbiala por la de tu servidor y no subas tu contraseña real al repositorio.
- **Parcial 2, registro:** `FrmRegistro` → `N_Usuario.Registrar` valida la contraseña (mínimo 8 caracteres, sin espacios, con mayúscula, minúscula y número) → `IHashService.HashPassword` → `D_Usuario.Registrar` → `sp_RegistrarUsuario`.
- **Parcial 2, inicio de sesión:** `Form1` → `N_Usuario.Login` → `D_Usuario.ObtenerParaLogin` (trae el hash) → `IHashService.VerifyPassword` compara la contraseña ingresada con el hash guardado. Si no coincide, no se abre el formulario principal.
- **Parcial 2, hash:** PBKDF2-HMAC-SHA256 con 100 000 iteraciones y salt aleatorio. Se guarda en `usuarios.dsPassword` con el formato `PBKDF2-SHA256$iteraciones$salt$hash`.
- **Parcial 2, cuentas de prueba:** `fulano@gmail.com` y `fulan` tienen la contraseña temporal `Temporal123`.
- **Parcial 3, Act3 (BCrypt):** el registro guarda `BCrypt.Net.BCrypt.HashPassword(clave)` en `usuarios.password_hash` y el inicio de sesión usa `BCrypt.Net.BCrypt.Verify(clave, hash)`. BCrypt genera un salt aleatorio por cada hash, de modo que dos contraseñas iguales producen hashes distintos (60 caracteres, con prefijo `$2a$` o `$2b$`). Cada intento de acceso queda en la tabla `intentos`. Consulta de análisis:

  ```sql
  SELECT usuario, exitoso, COUNT(*) AS total FROM intentos GROUP BY usuario, exitoso;
  ```

- **Parcial 3, Act1:** salida esperada con dos decimales: rectángulo (área 15.00, perímetro 16.00), cuadrado (área 16.00, perímetro 16.00) y triángulo (área 6.00, perímetro 12.00).
- **Parcial 3, Act2:** salida esperada: `{"Nombre":"Rómel","Edad":20,"Ciudad":"Panamá"}`.
- **Charla, usuarios de prueba del Escenario 3:** `admin` / `Admin123` (Administrador) y `empleado` / `Empleado123` (Empleado). Los Escenarios 1 y 2 usan la tabla `Usuarios` de SQL Server; el Escenario 3 usa una lista en memoria, por lo que sus cambios se pierden al cerrar el programa.
- **Laboratorio 5, estadística:** las frecuencias del dado cambian en cada ejecución porque `Random` genera valores distintos y se aproximan a 1000 por cara.
- **Laboratorio 6, auditoría:** un usuario eliminado debe presentar `Estado = 0` y un valor en `FechaEliminacion`. Para revisarlo:

  ```sql
  USE HPA_CRUDWeb;
  GO

  SELECT IdUsuario, Nombre, Apellido, Correo, FechaNacimiento,
         Estado, FechaInsercion, FechaModificacion, FechaEliminacion
  FROM dbo.Usuarios
  ORDER BY IdUsuario;
  ```

- **Laboratorio 6, dificultades resueltas:** el proyecto inicial en .NET 10 se reemplazó por un proyecto ASP.NET Web Application (.NET Framework 4.8); el material de MySQL se adaptó a T-SQL y a `System.Data.SqlClient`; y el diseño compartido se resolvió con `Site1.Master` y `ContentPlaceHolder`.

## 👥 Autores

**Autor:** Rómel Tadeo Rodríguez González

**Laboratorio 6:** Maria Townshend y Rómel Rodríguez

**Institución:** Universidad Tecnológica de Panamá, Facultad de Ingeniería de Sistemas Computacionales

**Asignatura:** Herramientas de la Programación Aplicada III (.NET), grupo 1IL133

**Docente:** Ing. Irina Fong

**Repositorio:** <https://github.com/romeltr/LaboratoriosHPAIII.git>
