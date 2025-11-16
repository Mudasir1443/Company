<%@ Page Title="Order List" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="orderlist.aspx.cs" Inherits="Companyproject.orderlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <link rel="stylesheet" href="<%=ResolveUrl("~/css/orderlist.css") %>"/>
    
    <style>
        .modal { position: fixed; top:0; left:0; width:100%; height:100%; background: rgba(0,0,0,0.5); display: none; align-items: center; justify-content: center; z-index:1000; }
        .modal.active { display: flex; }
        .modal-content { background:#fff; padding:30px; width:600px; border-radius:12px; box-shadow:0 5px 25px rgba(0,0,0,0.3); }
        .modal-content h2 { margin-bottom:20px; font-weight:600; color:#333; }
        .form-row { display:flex; gap:15px; margin-bottom:10px; }
        .form-group { flex:1; display:flex; flex-direction:column; }
        .form-group input, .form-group select { padding:8px 12px; border-radius:6px; border:1px solid #ccc; margin-top:5px; }
        .modal-actions { display:flex; justify-content:flex-end; gap:10px; margin-top:10px; }
        .controls-card { display:flex; justify-content:space-between; align-items:center; gap:20px; margin-bottom:20px; }
        .search-input { padding:8px 12px; border-radius:6px; border:1px solid #ccc; width:350px; }
        .status-complete { color:#fff; background-color:#28a745; padding:2px 6px; border-radius:4px; text-align:center; }
        .status-pending { color:#fff; background-color:#dc3545; padding:2px 6px; border-radius:4px; text-align:center; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="order-list-container">
        <div class="page-header">
            <div class="page-title">Order Management</div>
            <div class="page-subtitle">View and manage all orders</div>
        </div>

        <div class="controls-card">
            <input type="text" id="searchInput" class="search-input" placeholder="Search orders..."/>
            <button type="button" class="btn btn-success" onclick="location.href='addorders.aspx'">
                <i class="fas fa-plus"></i> Add Order
            </button>
        </div>

        <table id="orderTable" class="display" style="width:100%">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Token</th>
                    <th>Client ID</th>
                    <th>Company</th>
                    <th>Order Name</th>
                    <th>Quantity</th>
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
            <h2>Edit Order</h2>
            <input type="hidden" id="editOrderId" />
            <div class="form-row">
                <div class="form-group">
                    <label>Token</label>
                    <select id="editTokenId"></select>
                </div>
                <div class="form-group">
                    <label>Client ID</label>
                    <input type="text" id="editClientId"/>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Company Name</label>
                    <input type="text" id="editCompanyName"/>
                </div>
                <div class="form-group">
                    <label>Order Name</label>
                    <input type="text" id="editOrderName"/>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Quantity</label>
                    <input type="number" id="editOrderQuantity"/>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="editOrderStatus">
                        <option value="Pending" selected>Pending</option>
                        <option value="Complete">Complete</option>
                    </select>
                </div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-success" onclick="saveOrder()">Update</button>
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
            loadTokens();
            loadOrders();

            $('#searchInput').on('keyup', function () {
                if (table) table.search(this.value).draw();
            });
        });

        function loadTokens() {
            $.ajax({
                type: "POST",
                url: "orderlist.aspx/GetTokens",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (res) {
                    let tokens = res.d;
                    $('#editTokenId').empty();
                    tokens.forEach(t => $('#editTokenId').append(`<option value="${t.TokenId}">${t.ClientToken}</option>`));
                }
            });
        }

        function loadOrders() {
            $.ajax({
                type: "POST",
                url: "orderlist.aspx/GetOrders",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (res) {
                    let data = res.d;

                    if (!table) {
                        table = $('#orderTable').DataTable({
                            data: data,
                            columns: [
                                { data: 'OrderId' },
                                { data: 'ClientToken' },
                                { data: 'ClientId' },
                                { data: 'CompanyName' },
                                { data: 'OrderName' },
                                { data: 'OrderQuantity' },
                                { data: 'OrderStatus', render: d => d == 'Complete' ? '<span class="status-complete">Complete</span>' : '<span class="status-pending">Pending</span>' },
                                {
                                    data: 'OrderId', render: id => `
                                    <button type="button" class="btn btn-warning btn-sm" onclick="editOrder(${id})"><i class="fa fa-edit"></i></button>
                                    <button type="button" class="btn btn-danger btn-sm" onclick="deleteOrder(${id})"><i class="fa fa-trash"></i></button>
                                ` }
                            ]
                        });
                    } else {
                        table.clear().rows.add(data).draw();
                    }
                }
            });
        }

        function editOrder(id) {
            let rowData = table.rows().data().toArray().find(r => r.OrderId == id);
            if (rowData) {
                $("#editOrderId").val(rowData.OrderId);
                $("#editTokenId").val(rowData.TokenId);
                $("#editClientId").val(rowData.ClientId);
                $("#editCompanyName").val(rowData.CompanyName);
                $("#editOrderName").val(rowData.OrderName);
                $("#editOrderQuantity").val(rowData.OrderQuantity);
                // Default Pending if empty or invalid
                $("#editOrderStatus").val(rowData.OrderStatus || "Pending");
                $("#editModal").addClass("active");
            }
        }

        function saveOrder() {
            let model = {
                OrderId: $("#editOrderId").val(),
                TokenId: $("#editTokenId").val(),
                ClientId: $("#editClientId").val(),
                CompanyName: $("#editCompanyName").val(),
                OrderName: $("#editOrderName").val(),
                OrderQuantity: $("#editOrderQuantity").val(),
                OrderStatus: $("#editOrderStatus").val()
            };
            $.ajax({
                type: "POST",
                url: "orderlist.aspx/UpdateOrder",
                data: JSON.stringify({ model: model }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Order updated successfully!");
                    closeModal();
                    loadOrders();
                }
            });
        }

        function deleteOrder(id) {
            if (!confirm("Are you sure to delete this order?")) return;
            $.ajax({
                type: "POST",
                url: "orderlist.aspx/DeleteOrder",
                data: JSON.stringify({ orderId: id }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Order deleted!");
                    loadOrders();
                }
            });
        }

        function closeModal() {
            $("#editModal").removeClass("active");
        }
    </script>
</asp:Content>
