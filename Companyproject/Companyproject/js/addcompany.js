
    function validateForm() {
            var companyName = document.getElementById('<%= txtCompanyName.ClientID %>').value.trim();
    var email = document.getElementById('<%= txtEmail.ClientID %>').value.trim();
    var contactNumber = document.getElementById('<%= txtContactNumber.ClientID %>').value.trim();

    if (companyName === "") {
        alert("Please enter company name.");
    return false;
            }

    // Email validation
    if (email !== "") {
                var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        alert("Please enter a valid email address.");
    return false;
                }
            }

    // Contact number validation
    if (contactNumber !== "") {
                var phoneRegex = /^[\d\s\-\+\(\)]{10,}$/;
    if (!phoneRegex.test(contactNumber)) {
        alert("Please enter a valid contact number.");
    return false;
                }
            }

    return true;
        }

    // Add visual feedback for required fields
    document.addEventListener('DOMContentLoaded', function () {
            var requiredFields = document.querySelectorAll('input[required], textarea[required]');
    requiredFields.forEach(function (field) {
        field.addEventListener('blur', function () {
            if (this.value.trim() === '') {
                this.style.borderColor = 'var(--error)';
                this.style.boxShadow = '0 0 0 4px rgba(231, 76, 60, 0.1)';
            } else {
                this.style.borderColor = 'var(--border-color)';
                this.style.boxShadow = 'none';
            }
        });
            });
        });
