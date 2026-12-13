# Laboratorio — CRUD de usuarios con ASP.NET Web Forms

**Universidad Tecnológica de Panamá**  
**Facultad de Ingeniería de Sistemas Computacionales**  
**Asignatura:** Herramientas de la Programación Aplicada III (.NET)  
**Docente:** Ing. Irina Fong  
**Grupo:** 1IL133  
**Fecha de ejecución:** 23 de noviembre de 2026  

---

## Objetivos

### Objetivo general

Desarrollar una aplicación web para administrar usuarios mediante ASP.NET Web Forms, C# y SQL Server, utilizando una página maestra, procedimientos almacenados y Bootstrap.

### Objetivos específicos

- Implementar las operaciones de creación, consulta, actualización y eliminación de usuarios.
- Compartir el diseño y la navegación mediante una página maestra.
- Conectar la aplicación con SQL Server mediante ADO.NET.
- Ejecutar procedimientos almacenados con parámetros.
- Validar los datos antes de guardarlos.
- Registrar las fechas de inserción, modificación y eliminación.
- Aplicar Bootstrap para organizar la presentación de las páginas.

## Introducción

Este laboratorio desarrolla un sistema web de administración de usuarios con ASP.NET Web Forms y .NET Framework 4.8. La aplicación permite registrar, consultar, editar y eliminar usuarios mediante formularios conectados con SQL Server.

La interfaz utiliza una página maestra para compartir el menú y la estructura visual. Bootstrap proporciona estilos para los botones, campos y tablas. El acceso a los datos se concentra en la clase `DatosUsuarios`, que ejecuta procedimientos almacenados mediante ADO.NET.

La eliminación se realiza de forma lógica. El registro se marca como inactivo y conserva sus datos junto con la fecha de eliminación.

## Requisitos previos

- Windows con soporte para las herramientas utilizadas.
- Visual Studio Community.
- Carga de trabajo **ASP.NET and web development**.
- Herramientas y plantillas de proyectos de .NET Framework.
- .NET Framework 4.8 y su paquete de destino.
- SQL Server o SQL Server Express.
- SQL Server Management Studio.
- Navegador web.
- Conexión a internet para cargar Bootstrap desde su CDN.

### Tecnologías utilizadas

| Tecnología | Uso |
|---|---|
| C# | Programación de eventos y acceso a datos |
| ASP.NET Web Forms | Construcción de las páginas web |
| .NET Framework 4.8 | Plataforma de ejecución |
| HTML5 | Estructura del contenido |
| Bootstrap 5.3.8 | Estilos y distribución adaptable |
| SQL Server | Almacenamiento de usuarios |
| ADO.NET | Comunicación con la base de datos |
| IIS Express | Ejecución local desde Visual Studio |

## Instrucciones de ejecución / uso

### 1. Preparar la base de datos

1. Abrir SQL Server Management Studio.
2. Conectarse a la instancia de SQL Server.
3. Abrir `HPA_CRUDWeb.sql`.
4. Ejecutar el script con **Execute**.
5. Comprobar la existencia de la base `HPA_CRUDWeb`.
6. Ejecutar la siguiente instrucción para consultar los usuarios activos.

```sql
EXEC HPA_CRUDWeb.dbo.sp_listar;
```

### 2. Configurar la conexión

Abrir `Web.config` y localizar la conexión denominada `ConexionSQL`.

Ajustar `Data Source` al nombre de la instancia local de SQL Server.

```xml
<connectionStrings>
  <add name="ConexionSQL"
       connectionString="Data Source=SERVIDOR\INSTANCIA;Initial Catalog=HPA_CRUDWeb;Integrated Security=True;TrustServerCertificate=True;"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

`Integrated Security=True` utiliza la cuenta de Windows con la que se ejecuta la aplicación. Esa cuenta debe tener acceso a la base de datos.

# Problema #1 — CRUD de usuarios

## Descripción del problema

Construir una aplicación web que permita administrar registros de usuarios mediante las operaciones CRUD.

Cada usuario contiene los siguientes campos.

| Campo | Descripción |
|---|---|
| `IdUsuario` | Identificador automático |
| `Nombre` | Nombre del usuario |
| `Apellido` | Apellido del usuario |
| `Correo` | Correo electrónico |
| `FechaNacimiento` | Fecha de nacimiento |
| `Estado` | Indica si el usuario está activo |
| `FechaInsercion` | Fecha y hora del registro |
| `FechaModificacion` | Fecha y hora de la última modificación |
| `FechaEliminacion` | Fecha y hora de la eliminación lógica |

## Desarrollo de la solución

### Página maestra

`Site1.Master` define el menú, las referencias de estilos y el contenido compartido.

El control `ContentPlaceHolder`, identificado como `ContenidoPrincipal`, recibe el contenido de cada página.

### Lista de usuarios

`Index.aspx` utiliza un `GridView` para mostrar los usuarios activos.

Su archivo C# asigna la tabla obtenida mediante `DatosUsuarios.Listar()` a la propiedad `DataSource` y ejecuta `DataBind()` para presentar los registros.

La condición `!IsPostBack` permite cargar la lista durante la primera solicitud de la página.

### Formulario de usuarios

`Crud.aspx` utiliza controles `TextBox`, `Button`, `Label` y `Panel`.

Los parámetros `id` y `accion` de la dirección permiten determinar el usuario seleccionado y la operación solicitada.

| Acción | Comportamiento |
|---|---|
| `nuevo` | Presenta el formulario vacío |
| `ver` | Carga los datos y deshabilita los campos |
| `editar` | Carga los datos y permite guardar cambios |
| `eliminar` | Muestra los datos y solicita confirmación |

### Acceso a datos

La clase `DatosUsuarios` concentra las operaciones de conexión y ejecución de procedimientos almacenados.

Se utilizan los siguientes objetos de ADO.NET.

| Objeto | Función |
|---|---|
| `SqlConnection` | Establece la conexión con SQL Server |
| `SqlCommand` | Representa el procedimiento que se ejecutará |
| `SqlParameter` | Envía valores con tipos definidos |
| `SqlDataAdapter` | Llena una tabla con los resultados |
| `DataTable` | Contiene los datos recuperados |

Los bloques `using` liberan las conexiones y los demás recursos al finalizar cada operación.

### Procedimientos almacenados

| Procedimiento | Función |
|---|---|
| `sp_listar` | Consulta los usuarios activos |
| `sp_read` | Consulta un usuario activo mediante su identificador |
| `sp_create` | Registra un usuario |
| `sp_update` | Actualiza sus datos y la fecha de modificación |
| `sp_delete` | Marca al usuario como inactivo y registra la eliminación |

### Validaciones

El formulario comprueba que:

- Nombre, apellido y correo tengan contenido.
- Nombre y apellido tengan un máximo de 80 caracteres.
- El correo tenga un máximo de 150 caracteres.
- El correo tenga un formato válido.
- La fecha de nacimiento sea válida.
- La fecha de nacimiento sea igual o anterior a la fecha actual.
- La acción y el identificador recibidos sean válidos.
- El usuario exista y permanezca activo para realizar las operaciones correspondientes.

## Resultado — Problema #1

La implementación contempla el registro, consulta, modificación y eliminación lógica de usuarios. Las siguientes evidencias permiten documentar su funcionamiento al ejecutar las pruebas.

## Capturas de pantalla y problemas

### Interfaz principal

La pantalla principal presenta los usuarios activos en una tabla con sus datos y las opciones disponibles.

<img width="953" height="301" alt="image" src="https://github.com/user-attachments/assets/66cb067f-636f-41fa-9d58-e32ce547ec96" />


### Registro de usuario

El formulario permite introducir nombre, apellido, correo y fecha de nacimiento. Al guardar correctamente, la aplicación regresa a la lista.

<img width="874" height="382" alt="image" src="https://github.com/user-attachments/assets/7dd6c23a-de1b-42f7-a4c0-08e4177a9b26" />

<img width="882" height="304" alt="image" src="https://github.com/user-attachments/assets/3c705a8d-0d18-41d8-ad6c-95675302ae32" />

<img width="334" height="284" alt="image" src="https://github.com/user-attachments/assets/954b990f-7024-42bd-8628-766e46d208bd" />

### Consulta de usuario

La opción Ver carga los datos del usuario seleccionado y deshabilita los campos.

<img width="862" height="370" alt="image" src="https://github.com/user-attachments/assets/16894f02-4689-4ccc-b6f7-ff618c7582be" />


### Actualización de usuario

La opción Editar permite modificar los datos. El procedimiento almacenado registra la fecha de modificación.

<img width="584" height="333" alt="image" src="https://github.com/user-attachments/assets/f6a786db-551a-4da4-aaf9-3bcb3b71eb80" />


### Validación de datos

El formulario presenta mensajes cuando faltan campos obligatorios o los datos no cumplen las condiciones establecidas.

<img width="585" height="375" alt="image" src="https://github.com/user-attachments/assets/a97f8684-4286-420e-94ea-e5a62808a602" />


### Eliminación lógica

La aplicación solicita confirmación antes de marcar al usuario como inactivo. Después de confirmar, el usuario deja de aparecer en la lista de activos.

<img width="580" height="386" alt="image" src="https://github.com/user-attachments/assets/6bf5d7f0-0491-49e0-838b-8941b4c1d279" />

### Verificación en SQL Server

La siguiente consulta permite revisar los registros y las fechas de auditoría.

```sql
USE HPA_CRUDWeb;
GO

SELECT
    IdUsuario,
    Nombre,
    Apellido,
    Correo,
    FechaNacimiento,
    Estado,
    FechaInsercion,
    FechaModificacion,
    FechaEliminacion
FROM dbo.Usuarios
ORDER BY IdUsuario;
```

Un usuario eliminado debe presentar `Estado = 0` y un valor en `FechaEliminacion`.

<img width="695" height="121" alt="image" src="https://github.com/user-attachments/assets/33edbb10-3000-4414-bc46-1d3aef522f90" />


## Dificultades y soluciones

| Situación | Solución |
|---|---|
| Solo aparecían plantillas de ASP.NET Core | Instalar las herramientas y plantillas de .NET Framework desde Visual Studio Installer |
| El proyecto inicial utilizaba .NET 10 | Crear el proyecto ASP.NET Web Application (.NET Framework) con la versión 4.8 |
| Adaptación del material de MySQL a SQL Server | Utilizar sintaxis T-SQL y las clases de `System.Data.SqlClient` |
| Necesidad de compartir el diseño entre páginas | Crear `Site1.Master` y vincular las páginas mediante `ContentPlaceHolder` |

## Conclusiones

El desarrollo integra páginas ASP.NET Web Forms con SQL Server para administrar usuarios mediante procedimientos almacenados. La página maestra concentra el diseño compartido y facilita la navegación entre la lista y el formulario.

El uso de parámetros permite enviar los datos por separado de las instrucciones SQL. Las validaciones controlan la información introducida y las fechas de auditoría permiten consultar cuándo se creó, modificó o eliminó lógicamente cada registro.


## Información del estudiante

**Nombre:** Maria Townshend, Romel Rodríguez
**Grupo:** 1IL133  
**Asignatura:** Herramientas de la Programación Aplicada III (.NET)  
**Docente:** Ing. Irina Fong  
**Periodo académico:** II semestre de 2026  
**Universidad Tecnológica de Panamá**
