using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Companyproject
{
    public partial class addorders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTokens();
                LoadCompanies();
            }
        }

        private void LoadTokens()
        {
            string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT TokenId, ClientToken FROM vw_Tokens WHERE Status = 1 ORDER BY ClientToken", con))
            {
                con.Open();
                ddlTokenId.DataSource = cmd.ExecuteReader();
                ddlTokenId.DataTextField = "ClientToken";
                ddlTokenId.DataValueField = "TokenId";
                ddlTokenId.DataBind();
                ddlTokenId.Items.Insert(0, new ListItem("-- Select Token --", "0"));
            }
        }

        private void LoadCompanies()
        {
            string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT CompanyName FROM vw_Company WHERE Status = 1 ORDER BY CompanyName", con))
            {
                con.Open();
                ddlCompany.DataSource = cmd.ExecuteReader();
                ddlCompany.DataTextField = "CompanyName";
                ddlCompany.DataValueField = "CompanyName";
                ddlCompany.DataBind();
                ddlCompany.Items.Insert(0, new ListItem("-- Select Company --", "0"));
            }
        }

        [WebMethod]
        public static string GetClientToken(int tokenId)
        {
            string clientToken = "";
            string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT ClientToken FROM vw_Tokens WHERE TokenId=@TokenId", con))
            {
                cmd.Parameters.AddWithValue("@TokenId", tokenId);
                con.Open();

                object result = cmd.ExecuteScalar();
                if (result != null)
                    clientToken = result.ToString();
            }

            return clientToken;
        }

        [WebMethod]
        public static int GetClientId(int tokenId)
        {
            int clientId = 0;
            string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT ClientToken FROM vw_Tokens WHERE TokenId=@TokenId", con))
            {
                cmd.Parameters.AddWithValue("@TokenId", tokenId);
                con.Open();

                object result = cmd.ExecuteScalar();
                if (result != null)
                    clientId = Convert.ToInt32(result);
            }

            return clientId;
        }

        [WebMethod]
        public static OrderResponse CreateOrder(int tokenId, string clientToken, string companyName, string orderName, int orderQuantity, string status)
        {
            var response = new OrderResponse();

            try
            {
                int clientId = GetClientId(tokenId);

                string connStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("sp_InsertOrder", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@TokenId", tokenId);
                    cmd.Parameters.AddWithValue("@ClientId", clientId);
                    cmd.Parameters.AddWithValue("@CompanyName", companyName);
                    cmd.Parameters.AddWithValue("@OrderName", orderName);
                    cmd.Parameters.AddWithValue("@OrderQuantity", orderQuantity);
                    cmd.Parameters.AddWithValue("@OrderStatus", status);

                    con.Open();
                    int result = cmd.ExecuteNonQuery();

                    response.Success = result > 0;
                    response.Message = result > 0
                        ? "Order created successfully!"
                        : "Failed to create order.";
                }
            }
            catch (Exception ex)
            {
                response.Success = false;
                response.Message = ex.Message;
            }

            return response;
        }
    }

    public class OrderResponse
    {
        public bool Success { get; set; }
        public string Message { get; set; }
    }
}
