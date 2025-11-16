<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="tokenlists.aspx.cs"
    Inherits="Companyproject.tokenlists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <link rel="stylesheet" href="<%=ResolveUrl("~/css/tokenlist.css") %>"/>

    <style>
        .modal { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); display: none; align-items: center; justify-content: center; z-index: 1000; }
        .modal.active { display: flex; }
        .modal-content { background: #fff; padding: 30px; width: 600px; border-radius: 12px; box-shadow: 0 5px 25px rgba(0,0,0,0.3); position: relative; }
        .modal-content h2 { margin-bottom: 20px; font-weight: 600; color: #333; }
        .form-row { display: flex; gap: 15px; margin-bottom: 10px; }
        .form-group { flex: 1; display: flex; flex-direction: column; }
        .form-group input, .form-group select { padding: 8px 12px; border-radius: 6px; border: 1px solid #ccc; margin-top: 5px; }
        .modal-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 10px; }
        .search-group { position: relative; width: 400px; }
        .search-input { width: 100%; padding: 8px 40px 8px 12px; border-radius: 6px; border: 1px solid #ccc; }
        .search-group .fas.fa-search { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); color: #666; }
        .controls-card { display: flex; justify-content: space-between; align-items: center; gap: 20px; }
        .controls-card > div { display: flex; align-items: center; gap: 15px; }

        .status-active { color: #fff; background-color: #28a745; padding: 2px 6px; border-radius: 4px; }
        .status-inactive { color: #fff; background-color: #dc3545; padding: 2px 6px; border-radius: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="token-container">

    <div class="page-header">
        <div class="page-title"><i class="fas fa-key"></i> Token Management</div>
        <div class="page-subtitle">View and manage all tokens</div>
    </div>

    <!-- Controls -->
    <div class="controls-card">
        <div class="search-group">
            <input type="text" id="searchInput" class="search-input" placeholder="Search tokens..." />
            <i class="fas fa-search"></i>
        </div>
        <div>
            <button class="btn btn-primary" type="button" onclick="refreshTokenList()"><i class="fas fa-sync-alt"></i> Refresh</button>
            <button class="btn btn-success" type="button" onclick="openAddModal()"><i class="fas fa-plus"></i> Add Token</button>
        </div>
    </div>

    <!-- Data Table -->
    <div class="data-card">
        <table id="tokenTable" class="display">
            <thead>
                <tr>
                    <th>Client Token</th>
                    <th>Token Date</th>
                    <th>Quantity</th>
                    <th>Rejected Qty</th>
                    <th>Company</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>
    </div>
</div>

<!-- EDIT MODAL -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <h2><i class="fas fa-edit"></i> Edit Token</h2>
        <input type="hidden" id="editTokenId" />

        <div class="form-row">
            <div class="form-group">
                <label>Client Token</label>
                <input type="text" id="editClientToken" />
            </div>
            <div class="form-group">
                <label>Token Date</label>
                <input type="datetime-local" id="editTokenDate" />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Quantity</label>
                <input type="number" id="editQuantity" />
            </div>
            <div class="form-group">
                <label>Rejected Qty</label>
                <input type="number" id="editRejectedQty" />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Company ID</label>
                <input type="number" id="editCompanyId" />
            </div>
            <div class="form-group">
                <label>Status</label>
                <select id="editStatus">
                    <option value="1">Active</option>
                    <option value="0">Inactive</option>
                </select>
            </div>
        </div>

        <div class="modal-actions">
            <button type="button" class="btn btn-success" onclick="saveToken()">Update</button>
            <button type="button" class="btn btn-danger" onclick="closeModal()">Cancel</button>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

<script>
    let table;

    $(document).ready(function () {
        loadTokens();
        $('#searchInput').on('keyup', function () {
            if (table) table.search(this.value).draw();
        });

        $(document).on('click', function (e) {
            if ($(e.target).is('#editModal')) closeModal();
        });
    });

    function loadTokens() {
        $.ajax({
            type: "POST",
            url: "tokenlists.aspx/GetTokens",
            data: '{}',
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                let data = response.d;

                // Only active tokens
                data = data.filter(t => t.Status == 1);

                if (!table) {
                    table = $("#tokenTable").DataTable({
                        data: data,
                        columns: [
                            { data: "ClientToken" },
                            { data: "TokenWithDate", render: d => d ? new Date(d).toLocaleString() : '-' },
                            { data: "Quantity" },
                            { data: "RejectedQuantity" },
                            { data: "CompanyName" },
                            { data: "Status", render: d => d == 1 ? '<span class="status-active">Active</span>' : '<span class="status-inactive">Inactive</span>' },
                            {
                                data: "TokenId", render: id => `
                                <button class="btn btn-warning btn-sm" type="button" onclick="editToken(${id})"><i class="fa fa-edit"></i></button>
                                <button class="btn btn-danger btn-sm" type="button" onclick="deleteToken(${id})"><i class="fa fa-trash"></i></button>
                            `
                            }
                        ]
                    });
                } else {
                    table.clear().rows.add(data).draw();
                }
            }
        });
    }

    function editToken(id) {
        $.ajax({
            type: "POST",
            url: "tokenlists.aspx/GetTokenById",
            data: JSON.stringify({ tokenId: id }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (t) {
                let data = t.d || t;
                $("#editTokenId").val(data.TokenId);
                $("#editClientToken").val(data.ClientToken);
                $("#editTokenDate").val(data.TokenWithDate ? new Date(data.TokenWithDate).toISOString().slice(0, 16) : '');
                $("#editQuantity").val(data.Quantity);
                $("#editRejectedQty").val(data.RejectedQuantity);
                $("#editCompanyId").val(data.CompanyId);
                $("#editStatus").val(data.Status);
                $("#editModal").addClass("active");
            }
        });
    }

    function openAddModal() {
        $("#editTokenId").val('');
        $("#editClientToken").val('');
        $("#editTokenDate").val('');
        $("#editQuantity").val('');
        $("#editRejectedQty").val('');
        $("#editCompanyId").val('');
        $("#editStatus").val('1');
        $("#editModal").addClass("active");
    }

    function saveToken() {
        let model = {
            TokenId: $("#editTokenId").val(),
            ClientToken: $("#editClientToken").val(),
            TokenWithDate: $("#editTokenDate").val(),
            Quantity: $("#editQuantity").val(),
            RejectedQuantity: $("#editRejectedQty").val(),
            CompanyId: $("#editCompanyId").val(),
            Status: $("#editStatus").val()
        };

        $.ajax({
            type: "POST",
            url: "tokenlists.aspx/UpdateToken",
            data: JSON.stringify({ model: model }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function () {
                alert("Token updated successfully!");
                closeModal();

                // Update row inline
                let rowNode = table.rows().nodes().to$().filter(function () {
                    return $(this).find("button[onclick='editToken(" + model.TokenId + ")']").length > 0;
                });

                if (rowNode.length) {
                    let rowData = table.row(rowNode).data();
                    rowData.ClientToken = model.ClientToken;
                    rowData.TokenWithDate = model.TokenWithDate;
                    rowData.Quantity = parseInt(model.Quantity);
                    rowData.RejectedQuantity = parseInt(model.RejectedQuantity);
                    rowData.CompanyId = parseInt(model.CompanyId);
                    // Keep original CompanyName
                    rowData.Status = parseInt(model.Status);
                    table.row(rowNode).data(rowData).invalidate().draw(false);
                }
            }
        });
    }

    function deleteToken(id) {
        if (!confirm("Are you sure you want to delete this token?")) return;

        $.ajax({
            type: "POST",
            url: "tokenlists.aspx/DeleteToken",
            data: JSON.stringify({ tokenId: id }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function () {
                alert("Token marked as Inactive!");
                let row = table.row($(`#tokenTable button[onclick='deleteToken(${id})']`).parents('tr'));
                row.remove().draw(false);
            }
        });
    }

    function refreshTokenList() {
        if (table) { table.clear().draw(); table.destroy(); table = null; }
        loadTokens();
    }

    function closeModal() { $("#editModal").removeClass("active"); }
</script>
</asp:Content>
