using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Services;

namespace Companyproject
{
    public partial class tokenlists : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        [WebMethod]
        public static List<TokenModel> GetTokens()
        {
            List<TokenModel> list = new List<TokenModel>();
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM vw_Tokens WHERE Status=1", con)) // Only active tokens
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    list.Add(new TokenModel
                    {
                        TokenId = Convert.ToInt32(dr["TokenId"]),
                        ClientToken = dr["ClientToken"].ToString(),
                        TokenWithDate = Convert.ToDateTime(dr["TokenDate"]).ToString("yyyy-MM-ddTHH:mm"),
                        Quantity = Convert.ToInt32(dr["Quantity"]),
                        RejectedQuantity = Convert.ToInt32(dr["RejectedQuantity"]),
                        CompanyName = dr["CompanyName"].ToString(),
                        Status = Convert.ToInt32(dr["Status"]),
                        CompanyId = Convert.ToInt32(dr["CompanyId"])
                    });
                }
            }
            return list;
        }

        [WebMethod]
        public static TokenModel GetTokenById(int tokenId)
        {
            TokenModel model = new TokenModel();
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM Token WHERE TokenId=@TokenId", con))
            {
                cmd.Parameters.AddWithValue("@TokenId", tokenId);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    model.TokenId = tokenId;
                    model.ClientToken = dr["ClientToken"].ToString();
                    model.TokenWithDate = Convert.ToDateTime(dr["TokenWithDate"]).ToString("yyyy-MM-ddTHH:mm");
                    model.Quantity = Convert.ToInt32(dr["Quantity"]);
                    model.RejectedQuantity = Convert.ToInt32(dr["RejectedQuantity"]);
                    model.Status = Convert.ToInt32(dr["Status"]);
                    model.CompanyId = Convert.ToInt32(dr["CompanyId"]);
                }
            }
            return model;
        }

        [WebMethod]
        public static string UpdateToken(TokenModel model)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE Token SET 
                    ClientToken=@ClientToken,
                    TokenWithDate=@TokenWithDate,
                    Quantity=@Quantity,
                    RejectedQuantity=@RejectedQuantity,
                    CompanyId=@CompanyId,
                    Status=@Status
                WHERE TokenId=@TokenId
            ", con))
            {
                cmd.Parameters.AddWithValue("@ClientToken", model.ClientToken);
                DateTime tokenDate;
                if (!DateTime.TryParse(model.TokenWithDate, out tokenDate)) tokenDate = DateTime.Now;
                cmd.Parameters.AddWithValue("@TokenWithDate", tokenDate);
                cmd.Parameters.AddWithValue("@Quantity", model.Quantity);
                cmd.Parameters.AddWithValue("@RejectedQuantity", model.RejectedQuantity);
                cmd.Parameters.AddWithValue("@CompanyId", model.CompanyId);
                cmd.Parameters.AddWithValue("@Status", model.Status);
                cmd.Parameters.AddWithValue("@TokenId", model.TokenId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Updated";
        }

        [WebMethod]
        public static string DeleteToken(int tokenId)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("UPDATE Token SET Status = 0 WHERE TokenId=@TokenId", con))
            {
                cmd.Parameters.AddWithValue("@TokenId", tokenId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Deleted";
        }
    }

    public class TokenModel
    {
        public int TokenId { get; set; }
        public string ClientToken { get; set; }
        public string TokenWithDate { get; set; }
        public int Quantity { get; set; }
        public int RejectedQuantity { get; set; }
        public int CompanyId { get; set; }
        public string CompanyName { get; set; }
        public int Status { get; set; }
    }
}
