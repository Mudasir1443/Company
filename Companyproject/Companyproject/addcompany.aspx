<%@ Page Title="Add Company" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="addcompany.aspx.cs" Inherits="Companyproject.addcompany" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="/css/addcompany.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="company-container">
        <div class="company-form">
            <div class="form-header">
                <div class="form-title">Company Management</div>
                <div class="form-subtitle">Add and manage company information</div>
            </div>

            <div class="form-group form-group-full">
                <label class="required">Company Name</label>
                <input type="text" id="txtCompanyName" placeholder="Enter company name" />
                <div class="field-hint">Enter the full legal name of the company</div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="tel" id="txtContactNumber" placeholder="Enter contact number" maxlength="11" />
                    <div class="field-hint">Phone number (numbers only, max 11 digits)</div>
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" id="txtEmail" placeholder="Enter email address" />
                    <div class="field-hint">Official company email</div>
                </div>
            </div>

            <div class="form-group form-group-full">
                <label>Address</label>
                <textarea id="txtAddress" placeholder="Enter company address" rows="4"></textarea>
                <div class="field-hint">Full physical address of the company</div>
            </div>

            <button type="button" id="btnSaveCompany" class="btn-submit">Save Company</button>

            <div class="form-footer">
                All fields marked with <span class="required" style="color: var(--error);">*</span> are required
            </div>
        </div>
    </div>

    <script type="text/javascript">
        const txtCompanyName = document.getElementById('txtCompanyName');
        const txtAddress = document.getElementById('txtAddress');
        const txtContactNumber = document.getElementById('txtContactNumber');
        const txtEmail = document.getElementById('txtEmail');
        const btnSaveCompany = document.getElementById('btnSaveCompany');

        // Restrict Contact Number input to digits only and max 11
        txtContactNumber.addEventListener('input', function () {
            this.value = this.value.replace(/\D/g, ''); // remove non-digits
            if (this.value.length > 11) this.value = this.value.slice(0, 11);
        });

        btnSaveCompany.addEventListener('click', function () {
            if (validateForm()) saveCompany();
        });

        function saveCompany() {
            btnSaveCompany.innerHTML = 'Saving...';
            btnSaveCompany.disabled = true;

            const companyData = {
                companyName: txtCompanyName.value.trim(),
                address: txtAddress.value.trim(),
                contactNumber: txtContactNumber.value.trim(),
                email: txtEmail.value.trim()
            };

            $.ajax({
                type: "POST",
                url: "addcompany.aspx/CreateCompany",
                data: JSON.stringify(companyData),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    if (response.d.Success) {
                        toastr.success(response.d.Message);
                        resetForm();
                    } else {
                        toastr.error(response.d.Message);
                    }
                },
                error: function (xhr, status, error) {
                    toastr.error('AJAX Error: ' + xhr.responseText);
                    console.error('AJAX Error:', xhr.responseText);
                },
                complete: function () {
                    btnSaveCompany.innerHTML = 'Save Company';
                    btnSaveCompany.disabled = false;
                }
            });
        }

        function validateForm() {
            let isValid = true;
            $('.error-message').remove();
            $('.form-group').removeClass('error');

            if (!txtCompanyName.value.trim()) {
                showFieldError(txtCompanyName, 'Company Name is required');
                isValid = false;
            }

            if (txtEmail.value && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(txtEmail.value)) {
                showFieldError(txtEmail, 'Please enter a valid email');
                isValid = false;
            }

            if (txtContactNumber.value && txtContactNumber.value.length !== 11) {
                showFieldError(txtContactNumber, 'Contact Number must be 11 digits');
                isValid = false;
            }

            if (!isValid) toastr.warning('Please fix the validation errors');
            return isValid;
        }

        function showFieldError(field, message) {
            const formGroup = field.closest('.form-group');
            formGroup.classList.add('error');
            const errorElement = document.createElement('div');
            errorElement.className = 'error-message';
            errorElement.style.color = 'var(--error)';
            errorElement.style.fontSize = '12px';
            errorElement.style.marginTop = '5px';
            errorElement.textContent = message;
            formGroup.appendChild(errorElement);
        }

        function resetForm() {
            txtCompanyName.value = '';
            txtAddress.value = '';
            txtContactNumber.value = '';
            txtEmail.value = '';
            $('.error-message').remove();
            $('.form-group').removeClass('error');
        }
    </script>
</asp:Content>
