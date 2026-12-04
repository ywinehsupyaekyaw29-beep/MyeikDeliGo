using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Deligo
{
    public partial class Login : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(
                @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string uqry = "SELECT * FROM users WHERE uemail=@em AND upw=@pw";
                SqlCommand cmd = new SqlCommand(uqry, con);
                cmd.Parameters.AddWithValue("@em", txtemail.Text);
                cmd.Parameters.AddWithValue("@pw", txtpw.Text);

                SqlDataReader urd = cmd.ExecuteReader();
                string u = "";
                string uid = "";
                if (urd.Read())
                {
                    u = urd["ustatus"].ToString();
                    uid = urd["uid"].ToString();
                }
                urd.Close();

                string resqry = "SELECT * FROM restaurant WHERE res_email=@em AND res_pw=@pw";
                cmd = new SqlCommand(resqry, con);
                cmd.Parameters.AddWithValue("@em", txtemail.Text);
                cmd.Parameters.AddWithValue("@pw", txtpw.Text);

                SqlDataReader resrd = cmd.ExecuteReader();
                bool res = resrd.Read();
                string resid = "";
                if (res) resid = resrd["res_id"].ToString();
                resrd.Close();

                string dpqry = "SELECT * FROM deliperson WHERE dpemail=@em AND dppassword=@pw";
                cmd = new SqlCommand(dpqry, con);
                cmd.Parameters.AddWithValue("@em", txtemail.Text);
                cmd.Parameters.AddWithValue("@pw", txtpw.Text);

                SqlDataReader dprd = cmd.ExecuteReader();
                bool dp = dprd.Read();
                string dpid = "";
                if (dp) dpid = dprd["dpid"].ToString();
                dprd.Close();

                if (u == "admin")
                {
                    Session["uid"] = uid;
                    Response.Redirect("AdminDashboard.aspx");
                }
                else if (res)
                {
                    Session["resid"] = resid;
                    Response.Redirect("RestaurantDashboard.aspx");
                }
                else if (dp)
                {
                    Session["dpid"] = dpid;
                    Response.Redirect("DeliveryPersonDashboard.aspx");
                }
                else if (u == "customer")
                {
                    Session["uid"] = uid;
                    Response.Redirect("CustomerHomePage.aspx");
                }
                else
                {
                    Response.Write("<script>alert('You entered wrong email or password!')</script>");
                }
            }
        }
    }
}
