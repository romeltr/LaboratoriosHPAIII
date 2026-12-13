<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Crud.aspx.cs" Inherits="CRUDWeb.pages.Crud" %>
<asp:Content
    ID="ContenidoCrud"
    ContentPlaceHolderID="ContenidoPrincipal"
    runat="server">

    <div class="card shadow-sm mx-auto" style="max-width: 760px;">
        <div class="card-body p-4">

            <h1 class="h3 mb-4">
                <asp:Literal ID="litTitulo" runat="server"
                    Text="Nuevo usuario" />
            </h1>

            <asp:Label
                ID="lblMensaje"
                runat="server"
                Visible="false"
                CssClass="alert alert-danger d-block" />

            <asp:Panel ID="pnlCampos" runat="server">

                <div class="row g-3">

                    <div class="col-md-6">
                        <asp:Label
                            runat="server"
                            AssociatedControlID="txtNombre"
                            CssClass="form-label"
                            Text="Nombre" />

                        <asp:TextBox
                            ID="txtNombre"
                            runat="server"
                            CssClass="form-control"
                            MaxLength="80" />
                    </div>

                    <div class="col-md-6">
                        <asp:Label
                            runat="server"
                            AssociatedControlID="txtApellido"
                            CssClass="form-label"
                            Text="Apellido" />

                        <asp:TextBox
                            ID="txtApellido"
                            runat="server"
                            CssClass="form-control"
                            MaxLength="80" />
                    </div>

                    <div class="col-12">
                        <asp:Label
                            runat="server"
                            AssociatedControlID="txtCorreo"
                            CssClass="form-label"
                            Text="Correo electrónico" />

                        <asp:TextBox
                            ID="txtCorreo"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Email"
                            MaxLength="150" />
                    </div>

                    <div class="col-md-6">
                        <asp:Label
                            runat="server"
                            AssociatedControlID="txtFechaNacimiento"
                            CssClass="form-label"
                            Text="Fecha de nacimiento" />

                        <asp:TextBox
                            ID="txtFechaNacimiento"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Date" />
                    </div>

                </div>

            </asp:Panel>

            <asp:Panel
                ID="pnlConfirmacion"
                runat="server"
                Visible="false"
                CssClass="alert alert-warning mt-4">

                ¿Deseas eliminar este usuario? Se marcará como inactivo
                y se registrará la fecha de eliminación.

            </asp:Panel>

            <div class="d-flex flex-wrap gap-2 mt-4">

                <asp:Button
                    ID="btnGuardar"
                    runat="server"
                    Text="Guardar"
                    CssClass="btn btn-primary"
                    OnClick="btnGuardar_Click" />

                <asp:Button
                    ID="btnEliminar"
                    runat="server"
                    Text="Confirmar eliminación"
                    CssClass="btn btn-danger"
                    Visible="false"
                    OnClick="btnEliminar_Click" />

                <asp:HyperLink
                    ID="lnkVolver"
                    runat="server"
                    NavigateUrl="~/pages/Index.aspx"
                    Text="Volver a la lista"
                    CssClass="btn btn-outline-secondary" />

            </div>

        </div>
    </div>

</asp:Content>