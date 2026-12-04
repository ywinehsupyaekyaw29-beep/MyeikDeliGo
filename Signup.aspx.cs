using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Text.RegularExpressions;

namespace Deligo
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsignup_Click(object sender, EventArgs e)
        {
            string name = txtname.Text.Trim();
            string email = txtemail.Text.Trim();
            string password = txtpw.Text;
            string confirmPassword = txtcpw.Text;

            // ======= Server-side validation =======
            // Name validation: letters only, at least 2 characters
            Regex nameRegex = new Regex(@"^[A-Za-z\s]{2,}$");
            if (!nameRegex.IsMatch(name))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a valid name (letters only, at least 2 characters).');", true);
                return;
            }

            // Email validation
            Regex emailRegex = new Regex(@"^[\w.-]+@[\w.-]+\.\w{2,}$");
            if (!emailRegex.IsMatch(email))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a valid email address.');", true);
                return;
            }

            // Password validation
            Regex passwordRegex = new Regex(@"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*]).{8,}$");
            if (!passwordRegex.IsMatch(password))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Password must be at least 8 characters, include uppercase, lowercase, number, and special character.');", true);
                return;
            }

            // Confirm password
            if (password != confirmPassword)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Passwords do not match.');", true);
                return;
            }

            // ======= Database operations =======
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // 1. Check if name or email exists in users
                string checkuqry = "SELECT COUNT(*) FROM users WHERE uname=@name OR uemail=@email";
                using (SqlCommand checkcmd = new SqlCommand(checkuqry, con))
                {
                    checkcmd.Parameters.AddWithValue("@name", name);
                    checkcmd.Parameters.AddWithValue("@email", email);
                    int userExist = Convert.ToInt32(checkcmd.ExecuteScalar());

                    if (userExist > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Your name or email is already used in users!');", true);
                        return;
                    }
                }

                // 2. Check if name or email exists in restaurants
                string checkresqry = "SELECT COUNT(*) FROM restaurant WHERE res_name=@name OR res_email=@email";
                using (SqlCommand checkcmd = new SqlCommand(checkresqry, con))
                {
                    checkcmd.Parameters.AddWithValue("@name", name);
                    checkcmd.Parameters.AddWithValue("@email", email);
                    int resExist = Convert.ToInt32(checkcmd.ExecuteScalar());

                    if (resExist > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Your name or email is already used in restaurants!');", true);
                        return;
                    }
                }

                // 3. Get last user ID (LEN sorting fixes the u10, u11 bug)
                string getlastuid = "SELECT TOP 1 uid FROM users ORDER BY LEN(uid) DESC, uid DESC";
                string lastuid = "u0";

                using (SqlCommand cmd = new SqlCommand(getlastuid, con))
                {
                    object lastUidObj = cmd.ExecuteScalar();
                    if (lastUidObj != null && lastUidObj != DBNull.Value)
                    {
                        lastuid = lastUidObj.ToString();
                    }
                }

                // 4. Generate next UID (e.g., u9 -> 9+1 -> u10)
                int nextnum = int.Parse(lastuid.Substring(1)) + 1;
                string uid = "u" + nextnum.ToString();

                // 5. Insert new user
                string insqry = "INSERT INTO Users (uid, uname, uemail, upw, ustatus) VALUES (@uid, @uname, @uemail, @upw, @ustatus)";
                using (SqlCommand insCmd = new SqlCommand(insqry, con))
                {
                    insCmd.Parameters.AddWithValue("@uid", uid);
                    insCmd.Parameters.AddWithValue("@uname", name);
                    insCmd.Parameters.AddWithValue("@uemail", email);
                    insCmd.Parameters.AddWithValue("@upw", password);
                    insCmd.Parameters.AddWithValue("@ustatus", "customer");
                    insCmd.ExecuteNonQuery();
                }

                Response.Redirect("Login.aspx");
            }
        }
    }
}