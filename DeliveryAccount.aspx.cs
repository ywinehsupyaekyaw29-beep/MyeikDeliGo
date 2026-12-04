using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Deligo
{
    public partial class DeliveryAccount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["dpid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                LoadUserProfile(Session["dpid"].ToString());
            }
        }

        private void LoadUserProfile(string dpid)
        {
            using (SqlConnection con = new SqlConnection(
                 @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string qry = @"SELECT dpname, dpemail, dpphone, dpavail 
                               FROM DeliPerson WHERE dpid=@dpid";
                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@dpid", dpid);

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtFirstName.Text = dr["dpname"].ToString();
                    txtEmail.Text = dr["dpemail"].ToString();
                    txtphone.Text = dr["dpphone"].ToString();
                    ddlOC.SelectedValue = Convert.ToBoolean(dr["dpavail"]) ? "1" : "0";
                }
                dr.Close();
            }
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {
            ProfilePanel.Visible = true;
            PasswordPanel.Visible = false;
            btnProfile.Style["color"] = "#2a9d8f";
            btnPassword.Style["color"] = "var(--dark)";
        }

        protected void btnPassword_Click(object sender, EventArgs e)
        {
            ProfilePanel.Visible = false;
            PasswordPanel.Visible = true;
            btnProfile.Style["color"] = "var(--dark)";
            btnPassword.Style["color"] = "#2a9d8f";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Index.aspx");
        }

        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("DeliveryAccount.aspx");
        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            txtFirstName.ReadOnly = false;
            txtEmail.ReadOnly = false;
            txtphone.ReadOnly = false;
            ddlOC.Enabled = true;

            btnSaveProfile.Visible = true;
            btnCancelEdit.Visible = true;
            btnEditProfile.Visible = false;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            string dpid = Session["dpid"].ToString();
            string name = txtFirstName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtphone.Text.Trim();
            string avail = ddlOC.SelectedValue;

            using (SqlConnection con = new SqlConnection(
                 @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string uqry = @"UPDATE DeliPerson 
                                SET dpname=@name, dpemail=@mail, dpphone=@phone, dpavail=@avail
                                WHERE dpid=@dpid";
                SqlCommand cmd = new SqlCommand(uqry, con);
                cmd.Parameters.AddWithValue("@dpid", dpid);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@mail", email);
                cmd.Parameters.AddWithValue("@phone", phone);
                cmd.Parameters.AddWithValue("@avail", avail);

                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    Response.Write("<script>alert('Profile updated successfully!');</script>");
                    LoadUserProfile(dpid);
                }
                else
                {
                    Response.Write("<script>alert('Update failed!');</script>");
                }
            }

            // Revert to readonly
            txtFirstName.ReadOnly = true;
            txtEmail.ReadOnly = true;
            txtphone.ReadOnly = true;
            ddlOC.Enabled = false;

            btnSaveProfile.Visible = false;
            btnCancelEdit.Visible = false;
            btnEditProfile.Visible = true;
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            txtFirstName.ReadOnly = true;
            txtEmail.ReadOnly = true;
            txtphone.ReadOnly = true;

            btnSaveProfile.Visible = false;
            btnCancelEdit.Visible = false;
            btnEditProfile.Visible = true;
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            string dpid = Session["dpid"].ToString();
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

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

                string getPwdQuery = "SELECT dppassword FROM DeliPerson WHERE dpid=@dpid";
                SqlCommand getPwdCmd = new SqlCommand(getPwdQuery, con);
                getPwdCmd.Parameters.AddWithValue("@dpid", dpid);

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

                string updateQuery = "UPDATE DeliPerson SET dppassword=@newPwd WHERE dpid=@dpid";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@newPwd", newPassword);
                updateCmd.Parameters.AddWithValue("@dpid", dpid);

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
