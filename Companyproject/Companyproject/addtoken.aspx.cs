using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace Companyproject
{
    public partial class addtoken : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadCompanies();
        }

        private void LoadCompanies()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("SELECT CompanyId, CompanyName FROM vw_Company WHERE Status = 1 ORDER BY CompanyName", con))
                {
                    con.Open();
                    ddlCompany.DataSource = cmd.ExecuteReader();
                    ddlCompany.DataTextField = "CompanyName";
                    ddlCompany.DataValueField = "CompanyId";
                    ddlCompany.DataBind();
                    ddlCompany.Items.Insert(0, new ListItem("-- Select Company --", "0"));
                }
            }
            catch (Exception ex) { System.Diagnostics.Debug.WriteLine(ex.Message); }
        }

        [WebMethod]
        public static AjaxResponse CreateToken(string clientToken, string tokenDate, int quantity, int rejectedQuantity, int companyId, int status)
        {
            var response = new AjaxResponse();
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("sp_InsertToken", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@ClientToken", clientToken);
                    cmd.Parameters.AddWithValue("@TokenDate", DateTime.Parse(tokenDate));
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    cmd.Parameters.AddWithValue("@RejectedQuantity", rejectedQuantity);
                    cmd.Parameters.AddWithValue("@CompanyId", companyId);
                    cmd.Parameters.AddWithValue("@Status", status);

                    con.Open();
                    int result = cmd.ExecuteNonQuery();
                    response.Success = result > 0;
                    response.Message = result > 0 ? "Token created successfully!" : "Failed to create token";
                }
            }
            catch (Exception ex) { response.Success = false; response.Message = ex.Message; }

            return response;
        }
    }

    public class AjaxResponse
    {
        public bool Success { get; set; }
        public string Message { get; set; }
    }
}
