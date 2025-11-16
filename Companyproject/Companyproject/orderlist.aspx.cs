using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Services;

namespace Companyproject
{
    public partial class orderlist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        [WebMethod]
        public static List<TokenModel> GetTokens()
        {
            var list = new List<TokenModel>();
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (var con = new SqlConnection(conStr))
            using (var cmd = new SqlCommand("SELECT TokenId, ClientToken FROM Token WHERE Status=1", con))
            {
                con.Open();
                var dr = cmd.ExecuteReader();
                while (dr.Read())
                    list.Add(new TokenModel
                    {
                        TokenId = Convert.ToInt32(dr["TokenId"]),
                        ClientToken = dr["ClientToken"].ToString()
                    });
            }
            return list;
        }

        [WebMethod]
        public static List<OrderModel> GetOrders()
        {
            var list = new List<OrderModel>();
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (var con = new SqlConnection(conStr))
            using (var cmd = new SqlCommand(
                "SELECT o.OrderId, o.TokenId, o.ClientId, o.CompanyName, o.OrderName, o.OrderQuantity, o.OrderStatus, t.ClientToken FROM Orders o INNER JOIN Token t ON o.TokenId=t.TokenId", con))
            {
                con.Open();
                var dr = cmd.ExecuteReader();
                while (dr.Read())
                    list.Add(new OrderModel
                    {
                        OrderId = Convert.ToInt32(dr["OrderId"]),
                        TokenId = Convert.ToInt32(dr["TokenId"]),
                        ClientToken = dr["ClientToken"].ToString(),
                        ClientId = Convert.ToInt32(dr["ClientId"]),
                        CompanyName = dr["CompanyName"].ToString(),
                        OrderName = dr["OrderName"].ToString(),
                        OrderQuantity = Convert.ToInt32(dr["OrderQuantity"]),
                        OrderStatus = dr["OrderStatus"].ToString()
                    });
            }
            return list;
        }

        [WebMethod]
        public static string UpdateOrder(OrderModel model)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (var con = new SqlConnection(conStr))
            using (var cmd = new SqlCommand("sp_UpdateOrder", con))
            {
                cmd.CommandType = System.Data.CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@OrderId", model.OrderId);
                cmd.Parameters.AddWithValue("@TokenId", model.TokenId);
                cmd.Parameters.AddWithValue("@ClientId", model.ClientId);
                cmd.Parameters.AddWithValue("@CompanyName", model.CompanyName);
                cmd.Parameters.AddWithValue("@OrderName", model.OrderName);
                cmd.Parameters.AddWithValue("@OrderStatus", model.OrderStatus);
                cmd.Parameters.AddWithValue("@OrderQuantity", model.OrderQuantity);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Updated";
        }

        [WebMethod]
        public static string DeleteOrder(int orderId)
        {
            string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
            using (var con = new SqlConnection(conStr))
            using (var cmd = new SqlCommand("sp_DeleteOrder", con))
            {
                cmd.CommandType = System.Data.CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@OrderId", orderId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            return "Deleted";
        }

        public class TokenModel { public int TokenId; public string ClientToken; }
        public class OrderModel
        {
            public int OrderId;
            public int TokenId;
            public string ClientToken;
            public int ClientId;
            public string CompanyName;
            public string OrderName;
            public int OrderQuantity;
            public string OrderStatus;
        }
    }
}
