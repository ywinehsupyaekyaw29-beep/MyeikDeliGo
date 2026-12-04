using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Text;
namespace Deligo
{
    public partial class CusAccount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx"); // not logged in, go back to home
            }
            if (!IsPostBack)
            {
                BindOrders();
                LoadUserProfile(Session["uid"].ToString());
            }
        }

        private void BindOrders()
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                // Fetch orders with restaurant info
                string query = @"
                SELECT o.orderid, o.ordertime, o.totalamount, o.status, r.res_name
                FROM Orders o
                INNER JOIN Restaurant r ON o.res_id = r.res_id
                where o.uid = @uid ORDER BY o.ordertime DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@uid", Session["uid"].ToString());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Add ItemsList column (concatenate items for each order)
                dt.Columns.Add("ItemsList", typeof(string));
                foreach (DataRow row in dt.Rows)
                {
                    row["ItemsList"] = GetOrderItems(row["orderid"].ToString());
                }

                rptOrders.DataSource = dt;
                rptOrders.DataBind();
            }
        }

        private string GetOrderItems(string orderId)
        {
            StringBuilder items = new StringBuilder();

            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = @"
                SELECT m.ItemName, oi.Quantity
                FROM OrderItems oi
                INNER JOIN MenuItems m ON oi.Itemid = m.Itemid
                WHERE oi.orderid = @orderid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@orderid", orderId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    if (items.Length > 0) items.Append(", ");
                    items.Append(dr["ItemName"].ToString());
                    if (Convert.ToInt32(dr["Quantity"]) > 1)
                    {
                        items.Append(" x" + dr["Quantity"].ToString());
                    }
                }
            }
            return items.ToString();
        }

        protected string GetStatusCss(object statusObj)
        {
            string status = statusObj.ToString().ToLower();
            switch (status)
            {
                case "delivered": return "status-delivered";
                case "pending": return "status-pending";
                case "driverassigning": return "status-driverassigning";
                case "outofdelivery": return "status-outofdelivery";
                case "drivercancel": return "status-drivercancel";
                default: return "status-other";
            }
        }


        protected void btnDetails_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            string orderId = e.CommandArgument.ToString();
            LoadOrderDetails(orderId);
            pnlOrderDetails.Visible = true;
        }


        private void LoadOrderDetails(string orderId)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                // Get order + customer info
                string qry = @"SELECT o.OrderID, o.ordertime, o.Status, o.Subtotal, o.DeliFee, o.TotalAmount,
                              c.uname, c.uemail, o.Address, o.phone
                       FROM Orders o
                       INNER JOIN users c ON o.uid = c.uid
                       WHERE o.OrderID = @OrderID";

                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblModalOrderId.Text = dr["OrderID"].ToString();
                    lblOrderDate.Text = Convert.ToDateTime(dr["ordertime"]).ToString("dd MMM yyyy, hh:mm tt");
                    lblOrderStatus.Text = dr["Status"].ToString();
                    lblCustomerName.Text = dr["uname"].ToString();
                    lblCustomerPhone.Text = dr["Phone"].ToString();
                    lblCustomerEmail.Text = dr["uemail"].ToString();
                    lblCustomerAddress.Text = dr["Address"].ToString();
                    lblSubtotal.Text = string.Format("{0:N0} MMK", dr["Subtotal"]);
                    lblDeliveryFee.Text = string.Format("{0:N0} MMK", dr["DeliFee"]);
                    lblOrderTotal.Text = string.Format("{0:N0} MMK", dr["TotalAmount"]);
                }
                dr.Close();

                // Get order items
                string qryItems = @"SELECT m.ItemName, oi.Quantity, m.itemprice, (oi.Quantity * m.itemprice) AS Total
                            FROM OrderItems oi
                            INNER JOIN MenuItems m ON oi.ItemID = m.ItemID
                            WHERE oi.OrderID = @OrderID";

                SqlDataAdapter da = new SqlDataAdapter(qryItems, con);
                da.SelectCommand.Parameters.AddWithValue("@OrderID", orderId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvOrderItems.DataSource = dt;
                gvOrderItems.DataBind();
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlOrderDetails.Visible = false;
        }

        private void LoadUserProfile(string uid)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string qry = "SELECT uname, uemail FROM users WHERE uid=@uid";
                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@uid", uid);

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {

                    txtFirstName.Text = dr["uname"].ToString();
                    txtEmail.Text = dr["uemail"].ToString();
                }
                dr.Close();
            }
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {
            ProfilePanel.Visible = true;
            OrdersPanel.Visible = false;
            PasswordPanel.Visible = false;
            btnProfile.Style["color"] = "#2a9d8f";
            btnOrders.Style["color"] = "var(--dark)";
            btnPassword.Style["color"] = "var(--dark)";
        }

        protected void btnOrders_Click(object sender, EventArgs e)
        {
            ProfilePanel.Visible = false;
            OrdersPanel.Visible = true;
            PasswordPanel.Visible = false;
            btnProfile.Style["color"] = "var(--dark)";
            btnOrders.Style["color"] = "#2a9d8f";
            btnPassword.Style["color"] = "var(--dark)";
        }

        protected void btnPassword_Click(object sender, EventArgs e)
        {
            ProfilePanel.Visible = false;
            OrdersPanel.Visible = false;
            PasswordPanel.Visible = true;
            btnProfile.Style["color"] = "var(--dark)";
            btnOrders.Style["color"] = "var(--dark)";
            btnPassword.Style["color"] = "#2a9d8f";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Index.aspx");
        }


        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            txtFirstName.ReadOnly = false;
            txtEmail.ReadOnly = false;

            btnSaveProfile.Visible = true;
            btnCancelEdit.Visible = true;
            btnEditProfile.Visible = false;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {


            txtFirstName.ReadOnly = true;
            txtEmail.ReadOnly = true;

            btnSaveProfile.Visible = false;
            btnCancelEdit.Visible = false;
            btnEditProfile.Visible = true;
            
            string name = txtFirstName.Text.Trim();
            string email = txtEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(
                @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string uqry = "UPDATE users SET uname=@uname, uemail=@uemail WHERE uid=@uid";
                SqlCommand cmd = new SqlCommand(uqry, con);
                cmd.Parameters.AddWithValue("@uid", Session["uid"].ToString());
                cmd.Parameters.AddWithValue("@uemail", email);
                cmd.Parameters.AddWithValue("@uname", name);

                int rows = cmd.ExecuteNonQuery(); // run the query

                if (rows > 0)
                {
                    Response.Write("<script>alert('UID=" + Session["uid"].ToString() + ", Name=" + name + ", Email=" + email + "');</script>");
                    //Response.Write("<script>alert('Profile updated successfully!');</script>");
                    LoadUserProfile(Session["uid"].ToString());
                }
                else
                {
                    Response.Write("<script>alert('Update failed!');</script>");
                }
            }

        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            txtFirstName.ReadOnly = true;
            txtEmail.ReadOnly = true;

            btnSaveProfile.Visible = false;
            btnCancelEdit.Visible = false;
            btnEditProfile.Visible = true;
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            string uid = Session["uid"].ToString();
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // 1. Check regex for strong password
            // At least 8 characters, 1 uppercase, 1 lowercase, 1 number, 1 special character
            string passwordPattern = @"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$";
            if (!System.Text.RegularExpressions.Regex.IsMatch(newPassword, passwordPattern))
            {
                Response.Write("<script>alert('Password must be at least 8 chars, include upper, lower, number and special char.');</script>");
                return;
            }

            if (newPassword != confirmPassword)
            {
                Response.Write("<script>alert('New password and Confirm password do not match!');</script>");
                return;
            }

            using (SqlConnection con = new SqlConnection(
                @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();

                // 2. Get current password from DB
                string getPwdQuery = "SELECT upw FROM users WHERE uid=@uid";
                SqlCommand getPwdCmd = new SqlCommand(getPwdQuery, con);
                getPwdCmd.Parameters.AddWithValue("@uid", uid);

                string oldPassword = Convert.ToString(getPwdCmd.ExecuteScalar());

                if (oldPassword != currentPassword)
                {
                    Response.Write("<script>alert('Current password is incorrect!');</script>");
                    return;
                }

                if (oldPassword == newPassword)
                {
                    Response.Write("<script>alert('New password cannot be the same as old password!');</script>");
                    return;
                }

                // 3. Update password
                string updateQuery = "UPDATE users SET upw=@newPwd WHERE uid=@uid";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@newPwd", newPassword);
                updateCmd.Parameters.AddWithValue("@uid", uid);

                int rows = updateCmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    Response.Write("<script>alert('Password updated successfully!');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Failed to update password!');</script>");
                }
            }
        } 

    }
}