<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="comlanylist.aspx.cs" Inherits="Companyproject.comlanylist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <link rel="stylesheet" href="<%=ResolveUrl("~/css/companylist.css") %>"/>

    <style>
        .modal { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); display: none; align-items: center; justify-content: center; z-index: 1000; }
        .modal.active { display: flex; }
        .modal-content { background: #fff; padding: 30px; width: 600px; border-radius: 12px; box-shadow: 0 5px 25px rgba(0,0,0,0.3); position: relative; }
        .modal-content h2 { margin-bottom: 20px; font-weight: 600; color: #333; }
        .form-row { display: flex; gap: 15px; margin-bottom: 10px; }
        .form-group { flex: 1; display: flex; flex-direction: column; }
        .form-group input, .form-group select { padding: 8px 12px; border-radius: 6px; border: 1px solid #ccc; margin-top: 5px; }
        .modal-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 10px; }
        .controls-card { display: flex; justify-content: space-between; align-items: center; gap: 20px; margin-bottom: 20px; }
        .search-input { padding: 8px 12px; border-radius: 6px; border: 1px solid #ccc; width: 300px; }
        .status-active { color: #fff; background-color: #28a745; padding: 2px 6px; border-radius: 4px; text-align:center;}
        .status-inactive { color: #fff; background-color: #dc3545; padding: 2px 6px; border-radius: 4px; text-align:center;}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="company-list-container">
        <div class="page-header">
            <div class="page-title">Company Management</div>
            <div class="page-subtitle">View and manage all companies</div>
        </div>

        <div class="controls-card">
            <input type="text" id="searchInput" class="search-input" placeholder="Search companies..."/>
            <button type="button" class="btn btn-success" onclick="location.href='addcompany.aspx'">
                <i class="fas fa-plus"></i> Add Company
            </button>
        </div>

        <table id="companyTable" class="display" style="width:100%">
            <thead>
                <tr>
                    <th>Company Name</th>
                    <th>Contact Number</th>
                    <th>Email</th>
                    <th>Address</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal">
        <div class="modal-content">
            <h2>Edit Company</h2>
            <input type="hidden" id="editCompanyId" />
            <div class="form-row">
                <div class="form-group">
                    <label>Company Name</label>
                    <input type="text" id="editCompanyName" />
                </div>
                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="text" id="editContactNumber" />
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" id="editEmail" />
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" id="editAddress" />
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Status</label>
                    <select id="editStatus">
                        <option value="1">Active</option>
                        <option value="0">Inactive</option>
                    </select>
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-success" onclick="saveCompany()">Update</button>
                <button type="button" class="btn btn-danger" onclick="closeModal()">Close</button>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

    <script>
        let table;

        $(document).ready(function () {
            loadCompanies();

            $('#searchInput').on('keyup', function () {
                if (table) table.search(this.value).draw();
            });
        });

        function loadCompanies() {
            $.ajax({
                type: "POST",
                url: "comlanylist.aspx/GetCompanies",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (res) {
                    let data = res.d.filter(c => c.Status == 1);

                    if (!table) {
                        table = $('#companyTable').DataTable({
                            data: data,
                            columns: [
                                { data: 'CompanyName' },
                                { data: 'ContactNumber' },
                                { data: 'Email' },
                                { data: 'Address' },
                                { data: 'Status', render: d => d == 1 ? '<span class="status-active">Active</span>' : '<span class="status-inactive">Inactive</span>' },
                                {
                                    data: 'CompanyId', render: id => `
                                    <button type="button" class="btn btn-warning btn-sm" onclick="editCompany(${id})"><i class="fa fa-edit"></i></button>
                                    <button type="button" class="btn btn-danger btn-sm" onclick="deleteCompany(${id})"><i class="fa fa-trash"></i></button>
                                ` }
                            ]
                        });
                    } else {
                        table.clear().rows.add(data).draw();
                    }
                }
            });
        }

        function editCompany(id) {
            let rowData = table.rows().data().toArray().find(r => r.CompanyId == id);
            if (rowData) {
                $("#editCompanyId").val(rowData.CompanyId);
                $("#editCompanyName").val(rowData.CompanyName);
                $("#editContactNumber").val(rowData.ContactNumber);
                $("#editEmail").val(rowData.Email);
                $("#editAddress").val(rowData.Address);
                $("#editStatus").val(rowData.Status);
                $("#editModal").addClass("active");
            }
        }

        function saveCompany() {
            let model = {
                CompanyId: $("#editCompanyId").val(),
                CompanyName: $("#editCompanyName").val(),
                ContactNumber: $("#editContactNumber").val(),
                Email: $("#editEmail").val(),
                Address: $("#editAddress").val(),
                Status: $("#editStatus").val()
            };
            $.ajax({
                type: "POST",
                url: "comlanylist.aspx/UpdateCompany",
                data: JSON.stringify({ model: model }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Updated successfully!");
                    closeModal();

                    // Update row inline
                    let rowNode = table.rows().nodes().to$().filter(function () {
                        return $(this).find(`button[onclick='editCompany(${model.CompanyId})']`).length > 0;
                    });
                    if (rowNode.length) {
                        let rowData = table.row(rowNode).data();
                        rowData.CompanyName = model.CompanyName;
                        rowData.ContactNumber = model.ContactNumber;
                        rowData.Email = model.Email;
                        rowData.Address = model.Address;
                        rowData.Status = parseInt(model.Status);
                        table.row(rowNode).data(rowData).invalidate().draw(false);
                    }
                }
            });
        }

        function deleteCompany(id) {
            if (!confirm("Are you sure you want to deactivate this company?")) return;
            $.ajax({
                type: "POST",
                url: "comlanylist.aspx/DeleteCompany",
                data: JSON.stringify({ companyId: id }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Company deactivated!");
                    let rowNode = table.rows().nodes().to$().filter(function () {
                        return $(this).find(`button[onclick='deleteCompany(${id})']`).length > 0;
                    });
                    table.row(rowNode).remove().draw(false);
                }
            });
        }

        function closeModal() {
            $("#editModal").removeClass("active");
        }
    </script>
</asp:Content>
