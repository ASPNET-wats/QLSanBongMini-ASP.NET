using System;
using System.Configuration;
using System.Data.SqlClient;

namespace QLSanBongMini
{
    public partial class Index : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config (Tên là MyDbConn)
        protected string connectionString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CapNhatSoLuongSan();
            }
        }

        private void CapNhatSoLuongSan()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    // Truy vấn đếm số lượng sân đang ở trạng thái 'Sẵn sàng'
                    string sql = "SELECT COUNT(*) FROM Pitches WHERE Status = N'Sẵn sàng'";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    conn.Open();

                    // Lấy giá trị duy nhất trả về
                    int totalAvailable = (int)cmd.ExecuteScalar();

                    // Đưa con số vào Literal để hiển thị ra HTML
                    ltrCount.Text = totalAvailable.ToString();
                }
                catch (Exception ex)
                {
                    // Nếu lỗi, mặc định hiển thị 0 hoặc ghi log lỗi
                    ltrCount.Text = "0";
                }
            }
        }
    }
}