<%@ Page Title="Add Order" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="addorders.aspx.cs"
    Inherits="Companyproject.addorders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%=ResolveUrl("~/css/addorder.css") %>" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="order-container">
        <div class="order-form">
            <div class="form-header">
                <div class="form-title">Order Management</div>
                <div class="form-subtitle">Create and manage orders</div>
            </div>

            <!-- First Row -->
            <div class="form-row">
                <div class="form-group">
                    <label class="required">Token</label>
                    <asp:DropDownList ID="ddlTokenId" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="required">Client Token</label>
                    <asp:TextBox ID="txtClientToken" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="required">Company Name</label>
                    <asp:DropDownList ID="ddlCompany" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
            </div>

            <!-- Second Row -->
            <div class="form-row">
                <div class="form-group">
                    <label class="required">Order Name</label>
                    <asp:TextBox ID="txtOrderName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="required">Order Quantity</label>
                    <asp:TextBox ID="txtOrderQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="required">Order Status</label>
                    <asp:DropDownList ID="ddlOrderStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Active" Selected="True">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <button type="button" id="btnCreateOrder">Create Order</button>
        </div>
    </div>

   <script type="text/javascript">
       $(document).ready(function () {

           // GET CLIENT TOKEN & CLIENT ID
           $('#<%= ddlTokenId.ClientID %>').change(function () {
            var tokenId = $(this).val();

            if (tokenId == "0") {
                $('#<%= txtClientToken.ClientID %>').val('');
                window.clientId = 0;
                return;
            }

            // Get Client Token
            $.ajax({
                type: "POST",
                url: "addorders.aspx/GetClientToken",
                data: JSON.stringify({ tokenId: parseInt(tokenId) }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    $('#<%= txtClientToken.ClientID %>').val(response.d);
                }
            });

            // Get Client ID
            $.ajax({
                type: "POST",
                url: "addorders.aspx/GetClientId",
                data: JSON.stringify({ tokenId: parseInt(tokenId) }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    window.clientId = response.d;
                }
            });
        });

        // CREATE ORDER
        $('#btnCreateOrder').click(function () {
            if (validateForm()) createOrder();
        });

        function validateForm() {
            const tokenId = parseInt($('#<%= ddlTokenId.ClientID %>').val());
            const clientToken = $('#<%= txtClientToken.ClientID %>').val();
            const companyName = $('#<%= ddlCompany.ClientID %>').val();
            const orderName = $('#<%= txtOrderName.ClientID %>').val().trim();
            const orderQuantity = parseInt($('#<%= txtOrderQuantity.ClientID %>').val());

            if (tokenId === 0) { toastr.warning("Select Token"); return false; }
            if (!clientToken) { toastr.warning("Client Token missing"); return false; }
            if (companyName === "0") { toastr.warning("Select Company"); return false; }
            if (!orderName) { toastr.warning("Order Name required"); return false; }
            if (orderQuantity <= 0) { toastr.warning("Quantity must be > 0"); return false; }

            return true;
        }

        function createOrder() {

            const data = {
                tokenId: parseInt($('#<%= ddlTokenId.ClientID %>').val()),
                clientToken: $('#<%= txtClientToken.ClientID %>').val(),
                companyName: $('#<%= ddlCompany.ClientID %>').val(),
                orderName: $('#<%= txtOrderName.ClientID %>').val().trim(),
                orderQuantity: parseInt($('#<%= txtOrderQuantity.ClientID %>').val()),
                status: $('#<%= ddlOrderStatus.ClientID %>').val()
            };

            $.ajax({
                type: "POST",
                url: "addorders.aspx/CreateOrder",
                data: JSON.stringify(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    if (response.d.Success) {
                        toastr.success(response.d.Message);
                        resetForm();
                    } else {
                        toastr.error(response.d.Message);
                    }
                }
            });
        }

        function resetForm() {
            $('#<%= ddlTokenId.ClientID %>').val('0');
            $('#<%= txtClientToken.ClientID %>').val('');
            $('#<%= ddlCompany.ClientID %>').val('0');
            $('#<%= txtOrderName.ClientID %>').val('');
            $('#<%= txtOrderQuantity.ClientID %>').val('0');
            $('#<%= ddlOrderStatus.ClientID %>').val('Active');
        }

    });
   </script>

</asp:Content>
