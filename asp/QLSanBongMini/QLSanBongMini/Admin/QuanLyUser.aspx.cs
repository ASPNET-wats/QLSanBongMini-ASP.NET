using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace QLSanBongMini.Admin
{
    public partial class QuanLyUser : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminName"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack) LoadUsers();
        }

        private void LoadUsers()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT u.*, r.RoleName FROM Users u JOIN Roles r ON u.RoleID = r.RoleID";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            LoadUsers();
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvUsers.Rows[e.RowIndex];
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

            string fullName = (row.FindControl("txtFullName") as TextBox).Text;
            string phone = (row.FindControl("txtPhone") as TextBox).Text;
            string pass = (row.FindControl("txtPass") as TextBox).Text;
            string roleId = (row.FindControl("ddlRole") as DropDownList).SelectedValue;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "UPDATE Users SET FullName=@name, PhoneNumber=@phone, Password=@pass, RoleID=@rid WHERE UserID=@id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@name", fullName);
                cmd.Parameters.AddWithValue("@phone", phone);
                cmd.Parameters.AddWithValue("@pass", pass);
                cmd.Parameters.AddWithValue("@rid", roleId);
                cmd.Parameters.AddWithValue("@id", userId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            gvUsers.EditIndex = -1;
            LoadUsers();
            lblMsg.Text = "Cập nhật thành công!";
            lblMsg.ForeColor = System.Drawing.Color.Green;
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string userId = (sender as LinkButton).CommandArgument;
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    conn.Open();
                    // Xóa các đơn đặt sân của khách này trước, sau đó xóa User
                    string sql = "DELETE FROM Bookings WHERE UserID = @id; DELETE FROM Users WHERE UserID = @id;";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@id", userId);
                    cmd.ExecuteNonQuery();

                    lblMsg.Text = "Đã xóa tài khoản và dữ liệu liên quan!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Lỗi: " + ex.Message;
                }
            }
            LoadUsers();
        }
    }
}