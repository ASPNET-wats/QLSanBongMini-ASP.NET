using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace QLSanBongMini
{
    public partial class LienHe : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnGui_Click(object sender, EventArgs e)
        {
            // Kiểm tra thông tin nhập vào
            if (string.IsNullOrWhiteSpace(txtTen.Text) || string.IsNullOrWhiteSpace(txtNoiDung.Text))
            {
                lblMsg.Text = "Vui lòng điền đầy đủ Họ tên và Nội dung!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    // Câu lệnh chèn dữ liệu vào bảng Feedbacks
                    string sql = "INSERT INTO Feedbacks (FullName, Email, Message, CreatedAt) VALUES (@name, @email, @msg, @date)";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@name", txtTen.Text);
                    cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@msg", txtNoiDung.Text);
                    cmd.Parameters.AddWithValue("@date", DateTime.Now);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    // Thông báo thành công
                    lblMsg.Text = "Cảm ơn bạn! Phản hồi của bạn đã được gửi tới Huỳnh Hữu Phước.";
                    lblMsg.ForeColor = System.Drawing.Color.Green;

                    // Xóa nội dung form
                    txtTen.Text = "";
                    txtEmail.Text = "";
                    txtNoiDung.Text = "";
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Lỗi hệ thống: " + ex.Message;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}