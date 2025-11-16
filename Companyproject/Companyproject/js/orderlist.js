
        // Initialize DataTable
    $(document).ready(function() {
            var table = $('#orderTable').DataTable({
        "pageLength": 10,
    "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]],
    "language": {
        "emptyTable": `
    <div class="dataTables_empty">
        <i class="fas fa-shopping-cart"></i>
        <h3>No orders found</h3>
        <p>Get started by creating your first order</p>
    </div>
    `,
    "info": "Showing _START_ to _END_ of _TOTAL_ orders",
    "infoEmpty": "Showing 0 to 0 of 0 orders",
    "infoFiltered": "(filtered from _MAX_ total orders)",
    "lengthMenu": "Show _MENU_ entries",
    "search": "Search:",
    "paginate": {
        "first": "First",
    "last": "Last",
    "next": "Next",
    "previous": "Previous"
                    }
                },
    "order": [[0, 'desc']], // Default sort by Order ID descending
    "columns": [
    {
        "data": "orderId",
    "className": "fw-bold"
                    },
    {
        "data": "tokenId"
                    },
    {
        "data": "clientId"
                    },
    {
        "data": "companyName",
    "className": "company-cell"
                    },
    {
        "data": "orderName",
    "className": "order-name-cell"
                    },
    {
        "data": "orderQuantity",
    "className": "text-center"
                    },
    {
        "data": "orderStatus",
    "render": function(data, type, row) {
                            var statusClass = data.toLowerCase() === 'active' ? 'status-active' : 'status-disactive';
    return `<span class="status-badge ${statusClass}">${data}</span>`;
                        }
                    },
    {
        "data": null,
    "render": function(data, type, row) {
                            return `
    <div class="action-buttons">
        <button class="btn-action btn-edit" onclick="editOrder(${row.orderId})">
            <i class="fas fa-edit"></i> Edit
        </button>
        <button class="btn-action btn-delete" onclick="deleteOrder(${row.orderId})">
            <i class="fas fa-trash"></i> Delete
        </button>
    </div>
    `;
                        },
    "orderable": false,
    "className": "text-center"
                    }
    ]
            });

    // Custom search functionality
    $('#searchInput').on('keyup', function() {
        table.search(this.value).draw();
            });

            // You can load data from your server here
            // Example:
            // loadOrderData();
        });

    // Function to load data from server
    function loadOrderData() {
        // Replace this with your actual data loading logic
        // Example using AJAX:
        /*
        $.ajax({
            url: 'YourApiEndpoint/GetOrders',
            type: 'GET',
            success: function(data) {
                var table = $('#orderTable').DataTable();
                table.clear();
                table.rows.add(data).draw();
            },
            error: function(xhr, status, error) {
                console.error('Error loading order data:', error);
            }
        });
        */
    }

    function editOrder(orderId) {
        // Implement edit functionality
        // window.location.href = `editorder.aspx?id=${orderId}`;
        console.log('Edit order:', orderId);
        }

    function deleteOrder(orderId) {
            if (confirm('Are you sure you want to delete this order? This action cannot be undone.')) {
        // Implement delete functionality
        // Example using AJAX:
        /*
        $.ajax({
            url: `YourApiEndpoint/DeleteOrder/${orderId}`,
            type: 'DELETE',
            success: function(response) {
                // Refresh the table
                loadOrderData();
            },
            error: function(xhr, status, error) {
                console.error('Error deleting order:', error);
            }
        });
        */
        console.log('Delete order:', orderId);
            }
        }

    // Export functions if needed
    function exportToExcel() {
        // Implement Excel export
        console.log('Export to Excel');
        }

    function exportToPDF() {
        // Implement PDF export
        console.log('Export to PDF');
        }
