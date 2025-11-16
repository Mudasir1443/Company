<%@ Page Title="Add Token" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="addtoken.aspx.cs"
    Inherits="Companyproject.addtoken" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="<%=ResolveUrl("~/css/addtoken.css") %>" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="token-container">
        <div class="token-form">
            <div class="form-header">
                <div class="form-title">Token Management</div>
                <div class="form-subtitle">Create and manage digital tokens efficiently</div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="required">Client Token</label>
                    <asp:TextBox ID="txtClientToken" runat="server" CssClass="form-control" Placeholder="Enter unique token ID"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="required">Token Date</label>
                    <asp:TextBox ID="txtTokenDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="required">Quantity</label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Rejected Quantity</label>
                    <asp:TextBox ID="txtRejectedQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="required">Select Company</label>
                    <asp:DropDownList ID="ddlCompany" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label class="required">Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1" Selected="True">Active</asp:ListItem>
                        <asp:ListItem Value="0">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <button type="button" id="btnCreateToken" class="btn-submit">Create Token</button>
        </div>
    </div>

    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%= txtTokenDate.ClientID %>').val(new Date().toISOString().split('T')[0]);

            $('#btnCreateToken').click(function () {
                const clientToken = $('#<%= txtClientToken.ClientID %>').val().trim();
                const tokenDate = $('#<%= txtTokenDate.ClientID %>').val();
                const quantity = parseInt($('#<%= txtQuantity.ClientID %>').val());
                const rejectedQuantity = parseInt($('#<%= txtRejectedQuantity.ClientID %>').val() || 0);
                const companyId = parseInt($('#<%= ddlCompany.ClientID %>').val());
                const status = parseInt($('#<%= ddlStatus.ClientID %>').val());

                if (!clientToken || !tokenDate || !quantity || companyId === 0) {
                    toastr.warning("Please fill all required fields correctly.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "addtoken.aspx/CreateToken",
                    data: JSON.stringify({ clientToken, tokenDate, quantity, rejectedQuantity, companyId, status }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        if (response.d.Success) {
                            toastr.success(response.d.Message);
                            $('#<%= txtClientToken.ClientID %>').val('');
                            $('#<%= txtTokenDate.ClientID %>').val(new Date().toISOString().split('T')[0]);
                            $('#<%= txtQuantity.ClientID %>').val('');
                            $('#<%= txtRejectedQuantity.ClientID %>').val('0');
                            $('#<%= ddlCompany.ClientID %>').val('0');
                            $('#<%= ddlStatus.ClientID %>').val('1');
                        } else {
                            toastr.error(response.d.Message);
                        }
                    }
                });
            });
        });
    </script>
</asp:Content>
