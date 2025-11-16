
        function validateForm() {
           <%-- var tokenId = document.getElementById('<%= ddlTokenId.ClientID %>').value;--%>
            var clientId = document.getElementById('<%= txtClientId.ClientID %>').value.trim();
            var companyName = document.getElementById('<%= txtCompanyName.ClientID %>').value.trim();
            var orderName = document.getElementById('<%= txtOrderName.ClientID %>').value.trim();
            var orderQuantity = document.getElementById('<%= txtOrderQuantity.ClientID %>').value.trim();

            if (tokenId === "0") {
                alert("Please select a token.");
                return false;
            }
            
            if (clientId === "") {
                alert("Please enter client ID.");
                return false;
            }
            
            if (companyName === "") {
                alert("Please enter company name.");
                return false;
            }
            
            if (orderName === "") {
                alert("Please enter order name.");
                return false;
            }
            
            if (orderQuantity === "" || orderQuantity <= 0) {
                alert("Please enter a valid order quantity greater than 0.");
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
                        this.style.boxShadow = '0 0 0 4px rgba(231, 76, 60, 0.1)';
                    } else {
                        this.style.borderColor = 'var(--border-color)';
                        this.style.boxShadow = 'none';
                    }
                });
            });
        });
