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
    public partial class ResOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                LoadOrders(Session["resid"].ToString());
            }
        }
        private void LoadOrders(string resId)
        {
            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = @"
    SELECT o.orderid, o.phone, o.totalamount, o.ordertime, o.status, 
           u.uname AS CustomerName,
           STUFF((
               SELECT ', ' + m.ItemName 
               FROM OrderItems oi
               INNER JOIN MenuItems m ON oi.Itemid = m.Itemid
               WHERE oi.orderid = o.orderid
               FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS Items
    FROM Orders o
    INNER JOIN Users u ON o.uid = u.uid
    WHERE o.res_id = @res_id 
      AND o.status IN ('Pending','DriverCancel','DriverAssigning')
    ORDER BY o.ordertime DESC";


                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                da.SelectCommand.Parameters.AddWithValue("@res_id", resId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptOrders.DataSource = dt;
                rptOrders.DataBind();
            }
        }

        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("ResAccount.aspx");
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView drv = (DataRowView)e.Item.DataItem;
                string status = drv["status"].ToString();

                Label lblConfirm = (Label)e.Item.FindControl("lblconfirm");
                Button btnDone = (Button)e.Item.FindControl("btnDone"); // Find your button

                if (status == "Pending")
                {
                    lblConfirm.Text = ""; // nothing
                    btnDone.Enabled = true;
                }
                else if (status == "DriverCancel")
                {
                    lblConfirm.Text = "Cancel";
                    lblConfirm.ForeColor = System.Drawing.Color.Red;
                    btnDone.Enabled = true;
                }
                else if (status == "DriverAssigning")
                {
                    lblConfirm.Text = "Waiting for confirm";
                    lblConfirm.ForeColor = System.Drawing.Color.Orange;
                    btnDone.Enabled = false;
                }
            }
        }


        protected void btnDone_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            Session["orderId"] = e.CommandArgument.ToString();

            Response.Redirect("ResDriver.aspx");
        }

        }
    }
