
        // Token List DataTable
    var tokenTable;

    $(document).ready(function () {
        // Initialize DataTable
        tokenTable = $('#tokenTable').DataTable({
            "pageLength": 10,
            "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]],
            "language": {
                "emptyTable": `
                        <div class="dataTables_empty">
                            <i class="fas fa-key"></i>
                            <h3>No tokens found</h3>
                            <p>No tokens have been created yet</p>
                        </div>
                    `,
                "info": "Showing _START_ to _END_ of _TOTAL_ tokens",
                "infoEmpty": "Showing 0 to 0 of 0 tokens",
                "infoFiltered": "(filtered from _MAX_ total tokens)",
                "lengthMenu": "Show _MENU_ entries",
                "search": "Search:",
                "paginate": {
                    "first": "First",
                    "last": "Last",
                    "next": "Next",
                    "previous": "Previous"
                }
            },
            "order": [[1, 'desc']], // Default sort by Token Date descending
            "columns": [
                {
                    "data": "clientToken",
                    "className": "fw-bold"
                },
                { "data": "tokenDate" },
                { "data": "quantity" },
                {
                    "data": "rejectedQty",
                    "render": function (data, type, row) {
                        return data || '0';
                    }
                },
                { "data": "company" },
                {
                    "data": "status",
                    "render": function (data, type, row) {
                        var statusText = '';
                        var statusClass = '';

                        switch (data) {
                            case '1': statusText = 'Active'; statusClass = 'status-active'; break;
                            case '2': statusText = 'Inactive'; statusClass = 'status-inactive'; break;
                            case '3': statusText = 'Pending'; statusClass = 'status-pending'; break;
                            case '4': statusText = 'Expired'; statusClass = 'status-expired'; break;
                            default: statusText = 'Unknown'; statusClass = 'status-inactive';
                        }

                        return `<span class="status-badge ${statusClass}">${statusText}</span>`;
                    }
                },
                {
                    "data": null,
                    "render": function (data, type, row) {
                        return `
                                <div class="action-buttons">
                                    <button class="btn-action btn-edit" onclick="editToken(${row.id})">
                                        <i class="fas fa-edit"></i> Edit
                                    </button>
                                    <button class="btn-action btn-delete" onclick="deleteToken(${row.id})">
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
        tokenTable.search(this.value).draw();
            });

    // Load initial data from your backend
    loadTokenData();
        });

    // Function to load data from your backend
    function loadTokenData() {
        // Replace this with your actual data loading logic
        // Example using AJAX:
        /*
        $.ajax({
            url: 'YourApiEndpoint/GetTokens',
            type: 'GET',
            success: function(data) {
                tokenTable.clear();
                tokenTable.rows.add(data).draw();
            },
            error: function(xhr, status, error) {
                console.error('Error loading token data:', error);
            }
        });
        */

        // Clear any existing data
        tokenTable.clear().draw();
        }

    function refreshTokenList() {
        loadTokenData();
    $('#searchInput').val('');
        }

    function editToken(tokenId) {
        // Implement edit functionality
        // window.location.href = `edittoken.aspx?id=${tokenId}`;
        alert(`Edit token with ID: ${tokenId}`);
        }

    function deleteToken(tokenId) {
            if (confirm('Are you sure you want to delete this token? This action cannot be undone.')) {
        // Implement delete functionality
        // Example using AJAX:
        /*
        $.ajax({
            url: `YourApiEndpoint/DeleteToken/${tokenId}`,
            type: 'DELETE',
            success: function(response) {
                // Refresh the table
                loadTokenData();
            },
            error: function(xhr, status, error) {
                console.error('Error deleting token:', error);
            }
        });
        */
        alert(`Delete token with ID: ${tokenId}`);
    loadTokenData(); // Refresh the table
            }
        }