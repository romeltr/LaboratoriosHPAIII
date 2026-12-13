using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Net.Mail;

namespace CRUDWeb.pages
{
    public partial class Crud : System.Web.UI.Page
    {
        private int IdUsuario
        {
            get
            {
                int id;

                if (int.TryParse(Request.QueryString["id"], out id))
                {
                    return id;
                }

                return 0;
            }
        }

        private string Accion
        {
            get
            {
                return Request.QueryString["accion"] ?? "nuevo";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            bool esNuevo = Accion == "nuevo";
            bool accionValida = esNuevo
                || Accion == "ver"
                || Accion == "editar"
                || Accion == "eliminar";

            bool direccionValida = esNuevo
                ? Request.QueryString["id"] == null
                : IdUsuario > 0;

            if (!accionValida || !direccionValida)
            {
                BloquearFormulario("La dirección del usuario no es válida.");
                return;
            }

            if (!IsPostBack)
            {
                ConfigurarFormulario();
            }
        }

        private void ConfigurarFormulario()
        {
            if (Accion == "nuevo")
            {
                litTitulo.Text = "Nuevo usuario";
                return;
            }

            try
            {
                DataTable tabla = DatosUsuarios.Buscar(IdUsuario);

                if (tabla.Rows.Count == 0)
                {
                    BloquearFormulario(
                        "El usuario no existe o ya fue eliminado.");
                    return;
                }

                DataRow usuario = tabla.Rows[0];

                txtNombre.Text = usuario["Nombre"].ToString();
                txtApellido.Text = usuario["Apellido"].ToString();
                txtCorreo.Text = usuario["Correo"].ToString();

                txtFechaNacimiento.Text =
                    Convert.ToDateTime(usuario["FechaNacimiento"])
                    .ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

                if (Accion == "editar")
                {
                    litTitulo.Text = "Editar usuario";
                    btnGuardar.Text = "Guardar cambios";
                }
                else
                {
                    pnlCampos.Enabled = false;
                    btnGuardar.Visible = false;

                    if (Accion == "ver")
                    {
                        litTitulo.Text = "Consultar usuario";
                    }
                    else
                    {
                        litTitulo.Text = "Eliminar usuario";
                        pnlConfirmacion.Visible = true;
                        btnEliminar.Visible = true;
                    }
                }
            }
            catch (SqlException)
            {
                BloquearFormulario(
                    "No se pudo consultar el usuario. Revisa SQL Server.");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!btnGuardar.Visible
                || (Accion != "nuevo" && Accion != "editar"))
            {
                return;
            }

            string nombre = txtNombre.Text.Trim();
            string apellido = txtApellido.Text.Trim();
            string correo = txtCorreo.Text.Trim();

            if (nombre.Length == 0
                || apellido.Length == 0
                || correo.Length == 0)
            {
                MostrarMensaje("Completa nombre, apellido y correo.");
                return;
            }

            if (nombre.Length > 80
                || apellido.Length > 80
                || correo.Length > 150)
            {
                MostrarMensaje(
                    "Nombre y apellido admiten hasta 80 caracteres. "
                    + "El correo admite hasta 150.");
                return;
            }

            try
            {
                MailAddress direccion = new MailAddress(correo);

                if (direccion.Address != correo)
                {
                    MostrarMensaje("Escribe un correo electrónico válido.");
                    return;
                }
            }
            catch (FormatException)
            {
                MostrarMensaje("Escribe un correo electrónico válido.");
                return;
            }

            DateTime fechaNacimiento;

            bool fechaValida = DateTime.TryParseExact(
                txtFechaNacimiento.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out fechaNacimiento);

            if (!fechaValida || fechaNacimiento.Date > DateTime.Today)
            {
                MostrarMensaje(
                    "Selecciona una fecha de nacimiento válida, "
                    + "igual o anterior a hoy.");
                return;
            }

            try
            {
                DatosUsuarios.Guardar(
                    IdUsuario,
                    nombre,
                    apellido,
                    correo,
                    fechaNacimiento);
            }
            catch (SqlException ex)
            {
                if (ex.Number == 50001)
                {
                    BloquearFormulario(
                        "El usuario ya no está disponible. Vuelve a la lista.");
                }
                else
                {
                    MostrarMensaje(
                        "No se pudo guardar. Revisa la conexión "
                        + "y los procedimientos en SQL Server.");
                }

                return;
            }

            Response.Redirect("Index.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (!btnEliminar.Visible
                || Accion != "eliminar"
                || IdUsuario <= 0)
            {
                return;
            }

            try
            {
                DatosUsuarios.Eliminar(IdUsuario);
            }
            catch (SqlException ex)
            {
                if (ex.Number == 50001)
                {
                    BloquearFormulario(
                        "El usuario ya fue eliminado. Vuelve a la lista.");
                }
                else
                {
                    MostrarMensaje(
                        "No se pudo eliminar. Revisa la conexión con SQL Server.");
                }

                return;
            }

            Response.Redirect("Index.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void MostrarMensaje(string mensaje)
        {
            lblMensaje.Text = mensaje;
            lblMensaje.Visible = true;
        }

        private void BloquearFormulario(string mensaje)
        {
            pnlCampos.Enabled = false;
            btnGuardar.Visible = false;
            btnEliminar.Visible = false;
            pnlConfirmacion.Visible = false;
            MostrarMensaje(mensaje);
        }
    }
}