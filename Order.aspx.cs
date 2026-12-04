using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Web.Script.Serialization;

namespace Deligo
{
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null)
            {
                Response.Redirect("CusViewRes.aspx"); // not logged in, go back to home
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtPhone.Text) || string.IsNullOrWhiteSpace(txtAddress.Text))
            {
                // must input phone and address
                Response.Write("<script>alert('Phone and Address are required!');</script>");
                return;
            }

            string orderId = Guid.NewGuid().ToString();
            string resid = Session["resid"].ToString();
            string uid = Session["uid"].ToString();
            int totalAmount = Convert.ToInt32(hfGrandTotal.Value);

            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();

                // --- Insert into Orders ---
                string insertOrder = @"INSERT INTO Orders(orderid, res_id, uid, totalamount, status, subtotal, delifee, address, phone) 
                                       VALUES(@orderid, @resid, @uid, @totalamount, 'Pending', @subtotal, @delifee, @address, @phone)";
                using (SqlCommand cmd = new SqlCommand(insertOrder, con))
                {
                    cmd.Parameters.AddWithValue("@orderid", orderId);
                    cmd.Parameters.AddWithValue("@resid", resid);
                    cmd.Parameters.AddWithValue("@uid", uid);
                    cmd.Parameters.AddWithValue("@totalamount", totalAmount);
                    cmd.Parameters.AddWithValue("@subtotal", totalAmount - 2000);
                    cmd.Parameters.AddWithValue("@delifee", 2000);
                    cmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@phone", txtPhone.Text.Trim());
                    cmd.ExecuteNonQuery();
                }

                // --- Deserialize cart items ---
                string cartJson = hfCartData.Value;
                JavaScriptSerializer js = new JavaScriptSerializer();
                dynamic cartItems = js.Deserialize<dynamic>(cartJson);

                // --- Insert into OrderItems ---
                foreach (var item in cartItems)
                {
                    string orderItemId = Guid.NewGuid().ToString();
                    string itemId = item["id"];
                    int quantity = Convert.ToInt32(item["quantity"]);

                    string insertItem = @"INSERT INTO OrderItems(orderitem_id, orderid, Itemid, Quantity) 
                                          VALUES(@orderitem_id, @orderid, @itemid, @qty)";
                    using (SqlCommand cmd = new SqlCommand(insertItem, con))
                    {
                        cmd.Parameters.AddWithValue("@orderitem_id", orderItemId);
                        cmd.Parameters.AddWithValue("@orderid", orderId);
                        cmd.Parameters.AddWithValue("@itemid", itemId);
                        cmd.Parameters.AddWithValue("@qty", quantity);
                        cmd.ExecuteNonQuery();
                    }
                }
            }

            // ✅ Clear cart after confirm
            ClientScript.RegisterStartupScript(this.GetType(), "orderSuccess",
    "localStorage.removeItem('cart'); localStorage.removeItem('cartTotal'); alert('Order placed successfully!'); window.location='CusRes.aspx';", true);

        
        }
    }
}