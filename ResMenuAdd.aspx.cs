using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace Deligo
{
    public partial class ResMenuAdd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null){
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                BindMenuItems();
            }
        }
        private void BindMenuItems()
        {
            string resid = Session["resid"].ToString();

            using (SqlConnection con = new SqlConnection(
               @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = "SELECT Itemid, ItemName, ItemDesc, Itemprice, Isavail, Itemimg FROM MenuItems WHERE res_id=@resid";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@resid", resid);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                rptMenuItems.DataSource = dr;
                rptMenuItems.DataBind();
            }
        }

        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("ResAccount.aspx");
        }

        protected void rptMenuItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string itemId = e.CommandArgument.ToString();

            if (e.CommandName == "DeleteItem")
            {
                using (SqlConnection con = new SqlConnection(
                   @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    string query = "DELETE FROM MenuItems WHERE Itemid=@id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", itemId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                BindMenuItems();
            }
            else if (e.CommandName == "EditItem")
            {
                LoadItemForEdit(itemId);
            }
        }

        protected void SaveMenuItem(object sender, EventArgs e)
        {
            try
            {
                // 1. Generate unique ItemId
                string itemId = Guid.NewGuid().ToString();
                string resid = Session["resid"].ToString();

                // 2. Get values from form
                string name = itemName.Text.Trim();
                string desc = itemdesc.Text.Trim();
                int price = int.Parse(itemPrice.Text.Trim());
                string category = Category.SelectedValue;
                bool isAvailable = (AvailableList.SelectedValue == "Yes");

                // 3. Handle image upload
                string fileName = null;
                if (itemImage.HasFile)
                {
                    string ext = Path.GetExtension(itemImage.FileName);
                    fileName = itemId + ext; // store image as ItemId.ext
                    string savePath = Server.MapPath("~/uploads/") + fileName;

                    // Ensure uploads folder exists
                    Directory.CreateDirectory(Server.MapPath("~/uploads/"));
                    itemImage.SaveAs(savePath);
                }

                // 4. Insert into database
                using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    string query = @"INSERT INTO MenuItems
                                (Itemid, res_id, ItemName, ItemDesc, Itemprice, Category, Isavail, Itemimg)
                                VALUES (@Itemid, @ResId, @ItemName, @ItemDesc, @ItemPrice, @Category, @IsAvail, @Itemimg)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Itemid", itemId);
                    cmd.Parameters.AddWithValue("@ResId", resid); // TODO: replace with session/restaurant id
                    cmd.Parameters.AddWithValue("@ItemName", name);
                    cmd.Parameters.AddWithValue("@ItemDesc", desc);
                    cmd.Parameters.AddWithValue("@ItemPrice", price);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@IsAvail", isAvailable);
                    cmd.Parameters.AddWithValue("@Itemimg", (object)fileName ?? DBNull.Value);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // 5. Redirect or show success message
                Response.Redirect(Request.RawUrl); // reload page to refresh menu list
            }
            catch (Exception ex)
            {
                // log error
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }

        private void LoadItemForEdit(string itemId)
        {
            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = "SELECT * FROM MenuItems WHERE Itemid = @Itemid";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Itemid", itemId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    editItemId.Value = reader["Itemid"].ToString();
                    editName.Text = reader["ItemName"].ToString();
                    editDesc.Text = reader["ItemDesc"].ToString();
                    editPrice.Text = reader["Itemprice"].ToString();
                    editCategory.SelectedValue = reader["Category"].ToString();
                    editAvailable.SelectedValue = (Convert.ToBoolean(reader["Isavail"])) ? "Yes" : "No";
                }
            }

            // open the modal via JS
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "document.getElementById('editFormModal').style.display='flex';", true);
        }
        protected void UpdateMenuItem(object sender, EventArgs e)
        {
            try
            {
                string itemId = editItemId.Value;
                string name = editName.Text.Trim();
                string desc = editDesc.Text.Trim();
                int price = int.Parse(editPrice.Text.Trim());
                string category = editCategory.SelectedValue;
                bool isAvailable = (editAvailable.SelectedValue == "Yes");

                // Handle image upload
                string fileName = null;
                if (editImage.HasFile)
                {
                    string ext = Path.GetExtension(editImage.FileName);
                    fileName = itemId + ext; // overwrite using same ItemId name
                    string savePath = Server.MapPath("~/uploads/") + fileName;

                    Directory.CreateDirectory(Server.MapPath("~/uploads/"));
                    editImage.SaveAs(savePath);
                }

                using (SqlConnection conn = new SqlConnection(
                     @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    string query = @"
                UPDATE MenuItems
                SET ItemName=@ItemName, 
                    ItemDesc=@ItemDesc, 
                    Itemprice=@ItemPrice, 
                    Category=@Category, 
                    Isavail=@IsAvail
                    " + (fileName != null ? ", Itemimg=@Itemimg" : "") + @"
                WHERE Itemid=@Itemid";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Itemid", itemId);
                    cmd.Parameters.AddWithValue("@ItemName", name);
                    cmd.Parameters.AddWithValue("@ItemDesc", desc);
                    cmd.Parameters.AddWithValue("@ItemPrice", price);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@IsAvail", isAvailable);

                    if (fileName != null)
                        cmd.Parameters.AddWithValue("@Itemimg", fileName);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // Refresh page to show updated item
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }


    }
}