 
        function validateForm() {
            var clientToken = document.getElementById('<%= txtClientToken.ClientID %>').value.trim();
            var quantity = document.getElementById('<%= txtQuantity.ClientID %>').value.trim();
            var tokenDate = document.getElementById('<%= txtTokenDate.ClientID %>').value;
            var status = document.getElementById('<%= ddlStatus.ClientID %>').value;

            if (clientToken === "" || quantity === "" || tokenDate === "" || status === "0") {
                alert("Please fill all required fields including date and status.");
                return false;
            }
            
            // Additional validation for quantity
            if (quantity <= 0) {
                alert("Quantity must be a positive number.");
                return false;
            }
            
            return true;
        }
        
        // Add visual feedback for required fields
        document.addEventListener('DOMContentLoaded', function() {
            var requiredFields = document.querySelectorAll('input[required], select[required]');
            requiredFields.forEach(function(field) {
                field.addEventListener('blur', function() {
                    if (this.value.trim() === '' || this.value === '0') {
                        this.style.borderColor = 'var(--error)';
                        this.style.boxShadow = '0 0 0 4px rgba(198, 40, 40, 0.1)';
                    } else {
                        this.style.borderColor = 'var(--border-color)';
                        this.style.boxShadow = 'none';
                    }
                });
            });
            
            // Add today's date as default for token date
            var today = new Date();
            var dd = String(today.getDate()).padStart(2, '0');
            var mm = String(today.getMonth() + 1).padStart(2, '0');
            var yyyy = today.getFullYear();
            today = yyyy + '-' + mm + '-' + dd;
            document.getElementById('<%= txtTokenDate.ClientID %>').value = today;
            
            // Status dropdown styling
            var statusDropdown = document.getElementById('<%= ddlStatus.ClientID %>');
            if (statusDropdown) {
                // Add status indicators to options
                var options = statusDropdown.options;
                for (var i = 0; i < options.length; i++) {
                    var option = options[i];
                    if (option.value === "1") {
                        option.className = "status-active";
                        option.text = "● Active";
                    } else if (option.value === "2") {
                        option.className = "status-inactive";
                        option.text = "● Inactive";
                    } else if (option.value === "3") {
                        option.className = "status-pending";
                        option.text = "● Pending";
                    } else if (option.value === "4") {
                        option.className = "status-expired";
                        option.text = "● Expired";
                    }
                }

                statusDropdown.addEventListener('change', function () {
                    var selectedOption = this.options[this.selectedIndex];
                    if (selectedOption.value === "1") {
                        this.style.borderLeft = "4px solid var(--success)";
                    } else if (selectedOption.value === "2") {
                        this.style.borderLeft = "4px solid var(--error)";
                    } else if (selectedOption.value === "3") {
                        this.style.borderLeft = "4px solid #ff9800";
                    } else if (selectedOption.value === "4") {
                        this.style.borderLeft = "4px solid #9e9e9e";
                    } else {
                        this.style.borderLeft = "4px solid var(--border-color)";
                    }
                });
            }
        });
    