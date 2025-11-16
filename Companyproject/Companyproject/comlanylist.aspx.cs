using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Services;

namespace Companyproject
{
    public partial class comlanylist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        [WebMethod]
        public static List<CompanyModel> GetCompanies()
        {
            List<CompanyModel> list = new List<CompanyModel>();
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM vw_Company", con))
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    list.Add(new CompanyModel
                    {
                        CompanyId = Convert.ToInt32(dr["CompanyId"]),
                        CompanyName = dr["CompanyName"].ToString(),
                        ContactNumber = dr["ContactNumber"].ToString(),
                        Email = dr["Email"].ToString(),
                        Address = dr["Address"].ToString(),
                        Status = Convert.ToInt32(dr["Status"])
                    });
                }
            }
            return list;
        }

        [WebMethod]
        public static string UpdateCompany(CompanyModel model)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("sp_UpdateCompany", con))
            {
                cmd.CommandType = System.Data.CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CompanyId", model.CompanyId);
                cmd.Parameters.AddWithValue("@CompanyName", model.CompanyName);
                cmd.Parameters.AddWithValue("@ContactNumber", model.ContactNumber);
                cmd.Parameters.AddWithValue("@Email", model.Email);
                cmd.Parameters.AddWithValue("@Address", model.Address);
                cmd.Parameters.AddWithValue("@Status", model.Status);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Updated";
        }

        [WebMethod]
        public static string DeleteCompany(int companyId)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand("UPDATE Company SET Status = 0 WHERE CompanyId=@CompanyId", con))
            {
                cmd.Parameters.AddWithValue("@CompanyId", companyId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Deleted";
        }

        public class CompanyModel
        {
            public int CompanyId { get; set; }
            public string CompanyName { get; set; }
            public string ContactNumber { get; set; }
            public string Email { get; set; }
            public string Address { get; set; }
            public int Status { get; set; }
        }
    }
}
