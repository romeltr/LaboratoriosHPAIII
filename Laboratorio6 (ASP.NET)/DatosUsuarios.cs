using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CRUDWeb
{
    public static class DatosUsuarios
    {
        private static string CadenaConexion
        {
            get
            {
                return ConfigurationManager
                    .ConnectionStrings["ConexionSQL"]
                    .ConnectionString;
            }
        }

        public static DataTable Listar()
        {
            using (SqlConnection conexion =
                new SqlConnection(CadenaConexion))
            using (SqlCommand comando =
                new SqlCommand("dbo.sp_listar", conexion))
            using (SqlDataAdapter adaptador =
                new SqlDataAdapter(comando))
            {
                comando.CommandType = CommandType.StoredProcedure;

                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);

                return tabla;
            }
        }

        public static DataTable Buscar(int idUsuario)
        {
            using (SqlConnection conexion =
                new SqlConnection(CadenaConexion))
            using (SqlCommand comando =
                new SqlCommand("dbo.sp_read", conexion))
            using (SqlDataAdapter adaptador =
                new SqlDataAdapter(comando))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(
                    "@IdUsuario", SqlDbType.Int).Value = idUsuario;

                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);

                return tabla;
            }
        }

        public static void Guardar(
            int idUsuario,
            string nombre,
            string apellido,
            string correo,
            DateTime fechaNacimiento)
        {
            string procedimiento = idUsuario == 0
                ? "dbo.sp_create"
                : "dbo.sp_update";

            using (SqlConnection conexion =
                new SqlConnection(CadenaConexion))
            using (SqlCommand comando =
                new SqlCommand(procedimiento, conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;

                if (idUsuario > 0)
                {
                    comando.Parameters.Add(
                        "@IdUsuario", SqlDbType.Int).Value = idUsuario;
                }

                comando.Parameters.Add(
                    "@Nombre", SqlDbType.NVarChar, 80).Value = nombre;

                comando.Parameters.Add(
                    "@Apellido", SqlDbType.NVarChar, 80).Value = apellido;

                comando.Parameters.Add(
                    "@Correo", SqlDbType.NVarChar, 150).Value = correo;

                comando.Parameters.Add(
                    "@FechaNacimiento", SqlDbType.Date)
                    .Value = fechaNacimiento.Date;

                conexion.Open();
                comando.ExecuteNonQuery();
            }
        }

        public static void Eliminar(int idUsuario)
        {
            using (SqlConnection conexion =
                new SqlConnection(CadenaConexion))
            using (SqlCommand comando =
                new SqlCommand("dbo.sp_delete", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;

                comando.Parameters.Add(
                    "@IdUsuario", SqlDbType.Int).Value = idUsuario;

                conexion.Open();
                comando.ExecuteNonQuery();
            }
        }
    }
}