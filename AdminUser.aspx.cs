using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Deligo
{
    public partial class AdminDeliveryList : System.Web.UI.Page
    {
        public int cusCount = 0;
        public int deliCount = 0;
        public int resCount = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                TotalCount();
                BindRestaurants();
                BindDrivers();
                BindCustomers();
            }
        }

        private void TotalCount()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string cusqry = "select count(*) from users where ustatus='customer'";
                SqlCommand cmd = new SqlCommand(cusqry, con);
                cusCount = (int)cmd.ExecuteScalar();
                lblcus.Text = cusCount.ToString();
                lblcust.Text = cusCount.ToString();

                string deliqry = "select count(*) from deliperson";
                cmd = new SqlCommand(deliqry, con);
                deliCount = (int)cmd.ExecuteScalar();
                lbldelip.Text = deliCount.ToString();
                lbldeliper.Text = deliCount.ToString();

                string resqry = "select count(*) from restaurant";
                cmd = new SqlCommand(resqry, con);
                resCount = (int)cmd.ExecuteScalar();
                lblresacc.Text = resCount.ToString();
                lblresacctotal.Text = resCount.ToString();

                int total = cusCount + deliCount + resCount;
                lbltotaluser.Text = total.ToString();
                con.Close();
            }
        }

        private void BindRestaurants()
        {
            gvRestaurants.DataSource = GetData("SELECT * FROM Restaurant");
            gvRestaurants.DataBind();
        }

        private void BindDrivers()
        {
            gvDrivers.DataSource = GetData("SELECT * FROM deliperson");
            gvDrivers.DataBind();
        }

        private void BindCustomers()
        {
            gvCustomers.DataSource = GetData("SELECT * FROM users where ustatus='customer'");
            gvCustomers.DataBind();
        }

        private DataTable GetData(string query)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        
// Tab switching
protected void btnRestaurantTab_Click(object sender, EventArgs e) {
    TotalCount();
    mvTabs.ActiveViewIndex = 0;
    btnRestaurantTab.Text = "<i class='fas fa-store'></i> Restaurants <span class='tab-count'>" + resCount + "</span>";
    btnRestaurantTab.CssClass = "tab tab-restaurant active";
    btnDriverTab.Text = "<i class='fas fa-motorcycle'></i> Drivers <span class='tab-count'>" + deliCount + "</span>";
    btnDriverTab.CssClass = "tab tab-driver";
    btnCustomerTab.Text = "<i class='fas fa-user-friends'></i> Customers <span class='tab-count'>" + cusCount + "</span>";
    btnCustomerTab.CssClass = "tab tab-customer";
}
protected void btnDriverTab_Click(object sender, EventArgs e) {
    TotalCount();
    mvTabs.ActiveViewIndex = 1;
    btnRestaurantTab.Text = "<i class='fas fa-store'></i> Restaurants <span class='tab-count'>" + resCount + "</span>";
    btnRestaurantTab.CssClass = "tab tab-restaurant";
    btnDriverTab.Text = "<i class='fas fa-motorcycle'></i> Drivers <span class='tab-count'>" + deliCount + "</span>";
    btnDriverTab.CssClass = "tab tab-driver active";
    btnCustomerTab.Text = "<i class='fas fa-user-friends'></i> Customers <span class='tab-count'>" + cusCount + "</span>";
    btnCustomerTab.CssClass = "tab tab-customer";
}
protected void btnCustomerTab_Click(object sender, EventArgs e)
{
    TotalCount();
    mvTabs.ActiveViewIndex = 2;
    btnRestaurantTab.Text = "<i class='fas fa-store'></i> Restaurants <span class='tab-count'>" + resCount + "</span>";
    btnRestaurantTab.CssClass = "tab tab-restaurant";
    btnDriverTab.Text = "<i class='fas fa-motorcycle'></i> Drivers <span class='tab-count'>" + deliCount + "</span>";
    btnDriverTab.CssClass = "tab tab-driver";
    btnCustomerTab.Text = "<i class='fas fa-user-friends'></i> Customers <span class='tab-count'>" + cusCount + "</span>";
    btnCustomerTab.CssClass = "tab tab-customer active";
}

        // ------------------ RESTAURANT ------------------

        protected void btnAddRestaurant_Click(object sender, EventArgs e)
        {
            pnlRestaurantTable.Visible = false;
            pnlRestaurantForm.Visible = true;
        }
        protected void btnCancelRestaurant_Click(object sender, EventArgs e)
        {
            pnlRestaurantForm.Visible = false;
            pnlRestaurantTable.Visible = true;
        }
        protected void btnSaveRestaurant_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(
                @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();

                // Get new restaurant ID
                string getlastresid = "SELECT TOP 1 res_id FROM restaurant ORDER BY res_id DESC";
                SqlCommand cmd = new SqlCommand(getlastresid, con);
                string lastresid = (string)cmd.ExecuteScalar();
                int nextnum = int.Parse(lastresid.Substring(1)) + 1;
                string resid = "r" + nextnum.ToString();  // padded

                // Handle image upload
                string imagePath = null;
                if (fuRestaurantImage.HasFile)
                {
                    string fileName = System.IO.Path.GetFileName(fuRestaurantImage.PostedFile.FileName);
                    string folderPath = Server.MapPath("~/uploads/"); // ensure this folder exists
                    fuRestaurantImage.SaveAs(System.IO.Path.Combine(folderPath, fileName));
                    imagePath = fileName; // store relative path in DB
                }

                // Insert restaurant data
                string query = "INSERT INTO Restaurant (res_id, res_name, res_email, res_pw, res_address, Owner, res_image) " +
                               "VALUES (@Id, @Name, @Email, @pw, @address, @Owner, @Image)";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", resid);
                cmd.Parameters.AddWithValue("@Name", txtRestaurantName.Text);
                cmd.Parameters.AddWithValue("@Email", txtRestaurantEmail.Text);
                cmd.Parameters.AddWithValue("@pw", txtRestaurantpw.Text);
                cmd.Parameters.AddWithValue("@address", txtResAddress.Text);
                cmd.Parameters.AddWithValue("@Owner", txtRestaurantOwner.Text);
                cmd.Parameters.AddWithValue("@Image", (object)imagePath ?? DBNull.Value);

                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('Restaurant insert success!')</script>");
            }

            BindRestaurants();
            pnlRestaurantForm.Visible = false;
            pnlRestaurantTable.Visible = true;
        }


        protected void gvRestaurants_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRestaurant")
            {
                string id = Convert.ToString(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    con.Open();
                    string query = "DELETE FROM Restaurant WHERE res_id = @ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);
                    
                    cmd.ExecuteNonQuery();
                    Response.Write("<script>alert('Restaurant delete success!')</script>");

                }
                BindRestaurants();
            }
        }

        // ------------------ DRIVER ------------------

        protected void btnAddDriver_Click(object sender, EventArgs e)
        {
            pnlDriverTable.Visible = false;
            pnlDriverForm.Visible = true;
        }
        protected void btnCancelDriver_Click(object sender, EventArgs e)
        {
            pnlDriverForm.Visible = false;
            pnlDriverTable.Visible = true;
        }
        protected void btnSaveDriver_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string getlastdpid = "SELECT TOP 1 dpid FROM deliperson ORDER BY dpid DESC";
                SqlCommand cmd = new SqlCommand(getlastdpid, con);

                string lastdpid = (string)cmd.ExecuteScalar();
                int nextnum = int.Parse(lastdpid.Substring(2)) + 1;
                string dpid = "dp" + nextnum.ToString();  // padded

                string query = "INSERT INTO deliperson (dpid, dpname, dpemail, dppassword, dpphone) VALUES (@id, @Name, @Email, @pw, @ph)";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", dpid);
                cmd.Parameters.AddWithValue("@Name", txtDriverName.Text);
                cmd.Parameters.AddWithValue("@Email", txtDriverEmail.Text);
                cmd.Parameters.AddWithValue("@pw", txtDriverPassword.Text);
                cmd.Parameters.AddWithValue("@ph", txtDriverPhone.Text);
                
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Delivery Driver insert success!')</script>");

            }
            BindDrivers();
            pnlDriverForm.Visible = false;
            pnlDriverTable.Visible = true;
        }

        protected void gvDrivers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteDriver")
            {
                string id = Convert.ToString(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    con.Open();
                    string query = "DELETE FROM deliperson WHERE dpid = @ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);
                    
                    cmd.ExecuteNonQuery();
                    Response.Write("<script>alert('Delivery Driver delete success!')</script>");
                }
                BindDrivers();
            }
        }

        protected void btnadmindashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminDashboard.aspx");
        }

        protected void btnadminvieworder_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminViewOrder.aspx");
        }


        protected void btnadminuser_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminUser.aspx");
        }

        protected void btnlogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Index.aspx");
        }
    }
}