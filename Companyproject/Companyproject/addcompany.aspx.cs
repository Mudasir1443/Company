using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;
using System.Web.Script.Services;

namespace Companyproject
{
    public partial class addcompany : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static MyAjaxResponse CreateCompany(string companyName, string address, string contactNumber, string email)
        {
            var response = new MyAjaxResponse();

            try
            {
                if (string.IsNullOrWhiteSpace(companyName))
                {
                    response.Success = false;
                    response.Message = "Company Name is required";
                    return response;
                }

                string connectionString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand("sp_InsertCompany", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@CompanyName", companyName);
                    cmd.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(address) ? (object)DBNull.Value : address);
                    cmd.Parameters.AddWithValue("@ContactNumber", string.IsNullOrEmpty(contactNumber) ? (object)DBNull.Value : contactNumber);
                    cmd.Parameters.AddWithValue("@Email", string.IsNullOrEmpty(email) ? (object)DBNull.Value : email);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    response.Success = true; // If no exception, we assume success
                    response.Message = "Company created successfully!";
                }
            }
            catch (SqlException sqlEx)
            {
                response.Success = false;
                response.Message = sqlEx.Number == 2627
                    ? "Company name already exists."
                    : "Database error: " + sqlEx.Message;

                System.Diagnostics.Debug.WriteLine("SQL Exception: " + sqlEx.ToString());
            }
            catch (Exception ex)
            {
                response.Success = false;
                response.Message = "An error occurred: " + ex.Message;
                System.Diagnostics.Debug.WriteLine("Exception: " + ex.ToString());
            }

            return response;
        }
    }

    [Serializable]
    public class MyAjaxResponse
    {
        public bool Success { get; set; }
        public string Message { get; set; }
        public object Data { get; set; }
    }
}
