using System;
using System.Data.SqlClient;

namespace CRUDWeb.pages
{
    public partial class Index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarUsuarios();
            }
        }

        private void CargarUsuarios()
        {
            try
            {
                gvUsuarios.DataSource = DatosUsuarios.Listar();
                gvUsuarios.DataBind();
            }
            catch (SqlException)
            {
                lblMensaje.Text =
                    "No se pudo cargar la lista. Revisa la conexión "
                    + "con SQL Server y la base HPA_CRUDWeb.";

                lblMensaje.Visible = true;
            }
        }
    }
}