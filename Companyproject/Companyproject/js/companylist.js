
        // Initialize DataTable
    $(document).ready(function () {
            var table = $('#companyTable').DataTable({
        "pageLength": 10,
    "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]],
    "language": {
        "emptyTable": `
    <div class="dataTables_empty">
        <i class="fas fa-building"></i>
        <h3>No companies found</h3>
        <p>Get started by adding your first company</p>
    </div>
    `,
    "info": "Showing _START_ to _END_ of _TOTAL_ companies",
    "infoEmpty": "Showing 0 to 0 of 0 companies",
    "infoFiltered": "(filtered from _MAX_ total companies)",
    "lengthMenu": "Show _MENU_ entries",
    "search": "Search:",
    "paginate": {
        "first": "First",
    "last": "Last",
    "next": "Next",
    "previous": "Previous"
                    }
                },
    "order": [[0, 'asc']], // Default sort by Company Name
    "columns": [
    {
        "data": "companyName",
    "className": "fw-bold"
                    },
    {
        "data": "contactNumber",
    "render": function (data, type, row) {
                            return data || '-';
                        }
                    },
    {
        "data": "email",
    "className": "email-cell",
    "render": function (data, type, row) {
                            return data || '-';
                        }
                    },
    {
        "data": "address",
    "className": "address-cell",
    "render": function (data, type, row) {
                            return data || '-';
                        }
                    },
    {
        "data": "status",
    "render": function (data, type, row) {
                            var statusText = data ? 'Active' : 'Inactive';
    var statusClass = data ? 'status-active' : 'status-inactive';
    return `<span class="status-badge ${statusClass}">${statusText}</span>`;
                        }
                    },
    {
        "data": null,
    "render": function (data, type, row) {
                            return `
    <div class="action-buttons">
        <button class="btn-action btn-edit" onclick="editCompany(${row.companyId})">
            <i class="fas fa-edit"></i> Edit
        </button>
        <button class="btn-action btn-delete" onclick="deleteCompany(${row.companyId})">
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
    $('#searchInput').on('keyup', function () {
        table.search(this.value).draw();
            });

            // You can load data from your server here
            // Example:
            // loadCompanyData();
        });

    // Function to load data from server
    function loadCompanyData() {
        // Replace this with your actual data loading logic
        // Example using AJAX:
        /*
        $.ajax({
            url: 'YourApiEndpoint/GetCompanies',
            type: 'GET',
            success: function(data) {
                var table = $('#companyTable').DataTable();
                table.clear();
                table.rows.add(data).draw();
            },
            error: function(xhr, status, error) {
                console.error('Error loading company data:', error);
            }
        });
        */
    }

    function editCompany(companyId) {
        // Implement edit functionality
        // window.location.href = `editcompany.aspx?id=${companyId}`;
        console.log('Edit company:', companyId);
        }

    function deleteCompany(companyId) {
            if (confirm('Are you sure you want to delete this company? This action cannot be undone.')) {
        // Implement delete functionality
        // Example using AJAX:
        /*
        $.ajax({
            url: `YourApiEndpoint/DeleteCompany/${companyId}`,
            type: 'DELETE',
            success: function(response) {
                // Refresh the table
                loadCompanyData();
            },
            error: function(xhr, status, error) {
                console.error('Error deleting company:', error);
            }
        });
        */
        console.log('Delete company:', companyId);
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
