<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="CRUDWeb.pages.Index" %>
<asp:Content
    ID="ContenidoIndex"
    ContentPlaceHolderID="ContenidoPrincipal"
    runat="server">

    <div class="d-flex flex-wrap gap-3 justify-content-between align-items-center mb-4">
        <h1 class="h3 mb-0">Lista de usuarios</h1>

        <asp:HyperLink
            ID="lnkNuevoUsuario"
            runat="server"
            NavigateUrl="~/pages/Crud.aspx"
            CssClass="btn btn-primary"
            Text="Agregar usuario" />
    </div>

    <asp:Label
        ID="lblMensaje"
        runat="server"
        Visible="false"
        CssClass="alert alert-danger d-block" />

    <div class="card shadow-sm">
        <div class="card-body">
            <div class="table-responsive">

                <asp:GridView
                    ID="gvUsuarios"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="table table-striped table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No hay usuarios activos registrados."
                    ShowHeaderWhenEmpty="true">

                    <Columns>

                        <asp:BoundField
                            DataField="IdUsuario"
                            HeaderText="ID" />

                        <asp:BoundField
                            DataField="Nombre"
                            HeaderText="Nombre" />

                        <asp:BoundField
                            DataField="Apellido"
                            HeaderText="Apellido" />

                        <asp:BoundField
                            DataField="Correo"
                            HeaderText="Correo" />

                        <asp:BoundField
                            DataField="FechaNacimiento"
                            HeaderText="Nacimiento"
                            DataFormatString="{0:dd/MM/yyyy}" />

                        <asp:HyperLinkField
                            HeaderText="Consultar"
                            Text="Ver"
                            DataNavigateUrlFields="IdUsuario"
                            DataNavigateUrlFormatString="Crud.aspx?id={0}&amp;accion=ver"
                            ControlStyle-CssClass="btn btn-sm btn-outline-secondary" />

                        <asp:HyperLinkField
                            HeaderText="Editar"
                            Text="Editar"
                            DataNavigateUrlFields="IdUsuario"
                            DataNavigateUrlFormatString="Crud.aspx?id={0}&amp;accion=editar"
                            ControlStyle-CssClass="btn btn-sm btn-warning" />

                        <asp:HyperLinkField
                            HeaderText="Eliminar"
                            Text="Eliminar"
                            DataNavigateUrlFields="IdUsuario"
                            DataNavigateUrlFormatString="Crud.aspx?id={0}&amp;accion=eliminar"
                            ControlStyle-CssClass="btn btn-sm btn-outline-danger" />

                    </Columns>
                </asp:GridView>

            </div>
        </div>
    </div>

</asp:Content>