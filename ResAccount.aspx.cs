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
    public partial class ResAccount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                LoadUserProfile(Session["resid"].ToString());
            }
        }


        private void LoadUserProfile(string resid)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string qry = @"SELECT res_name, res_email, res_address, owner, res_description, res_oc
                       FROM Restaurant WHERE res_id=@resid";
                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@resid", resid);

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtFirstName.Text = dr["res_name"].ToString();
                    txtEmail.Text = dr["res_email"].ToString();
                    txtaddress.Text = dr["res_address"].ToString();
                    txtowner.Text = dr["owner"].ToString();
                    txtdescription.Text = dr["res_description"].ToString();

                    ddlOC.SelectedValue = Convert.ToBoolean(dr["res_oc"]) ? "1" : "0";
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
            Response.Redirect("ResAccount.aspx");
        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            txtFirstName.ReadOnly = false;
            txtEmail.ReadOnly = false;
            txtaddress.ReadOnly = false;
            txtowner.ReadOnly = false;
            txtdescription.ReadOnly = false;
            ddlOC.Enabled = true;

            btnSaveProfile.Visible = true;
            btnCancelEdit.Visible = true;
            btnEditProfile.Visible = false;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            string resid = Session["resid"].ToString();
            string name = txtFirstName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string address = txtaddress.Text.Trim();
            string owner = txtowner.Text.Trim();
            string description = txtdescription.Text.Trim();
            string oc = ddlOC.SelectedValue;

            using (SqlConnection con = new SqlConnection(
               @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                string uqry = @"UPDATE Restaurant 
                        SET res_name=@name, res_email=@mail, res_address=@addr, 
                            owner=@owner, res_description=@desc, res_oc=@oc
                        WHERE res_id=@resid";
                SqlCommand cmd = new SqlCommand(uqry, con);
                cmd.Parameters.AddWithValue("@resid", resid);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@mail", email);
                cmd.Parameters.AddWithValue("@addr", address);
                cmd.Parameters.AddWithValue("@owner", owner);
                cmd.Parameters.AddWithValue("@desc", description);
                cmd.Parameters.AddWithValue("@oc", oc);

                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    Response.Write("<script>alert('Profile updated successfully!');</script>");
                    LoadUserProfile(resid);
                }
                else
                {
                    Response.Write("<script>alert('Update failed!');</script>");
                }
            }

            // Revert to readonly
            txtFirstName.ReadOnly = true;
            txtEmail.ReadOnly = true;
            txtaddress.ReadOnly = true;
            txtowner.ReadOnly = true;
            txtdescription.ReadOnly = true;
            ddlOC.Enabled = false;

            btnSaveProfile.Visible = false;
            btnCancelEdit.Visible = false;
            btnEditProfile.Visible = true;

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
            string resId = Session["resid"].ToString();
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // 1. Check regex for strong password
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

                // 2. Get current password from Restaurant table
                string getPwdQuery = "SELECT res_pw FROM Restaurant WHERE res_id=@res_id";
                SqlCommand getPwdCmd = new SqlCommand(getPwdQuery, con);
                getPwdCmd.Parameters.AddWithValue("@res_id", resId);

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
                string updateQuery = "UPDATE Restaurant SET res_pw=@newPwd WHERE res_id=@res_id";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@newPwd", newPassword);
                updateCmd.Parameters.AddWithValue("@res_id", resId);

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