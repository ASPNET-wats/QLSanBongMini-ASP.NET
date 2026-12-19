using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace QLSanBongMini.Admin
{
    public partial class Login : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    // Truy vấn kiểm tra Username và Password dạng Plaintext
                    // Lọc RoleID = 1 để chỉ cho phép Quản trị viên vào hệ thống
                    string sql = "SELECT FullName FROM Users WHERE Username = @user AND Password = @pass AND RoleID = 1";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@user", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@pass", txtPassword.Text.Trim());

                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        // Đăng nhập thành công: Lưu tên vào Session và chuyển trang
                        Session["AdminName"] = result.ToString();
                        Response.Redirect("Default.aspx");
                    }
                    else
                    {
                        lblError.Text = "Sai tài khoản hoặc mật khẩu!";
                    }
                }
                catch (Exception ex)
                {
                    lblError.Text = "Lỗi kết nối: " + ex.Message;
                }
            }
        }
    }
}