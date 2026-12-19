using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace QLSanBongMini
{
    public partial class DanhSachSan : System.Web.UI.Page
    {
        // Kiểm tra đúng tên MyDbConn trong file Web.config của bạn
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPitches();
            }
        }

        private void LoadPitches()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    // Truy vấn lấy dữ liệu sân bóng bao gồm cả đường dẫn ảnh
                    string sql = @"SELECT p.PitchID, p.PitchName, t.TypeName, t.BasePrice, p.Status, p.ImagePath 
                                   FROM Pitches p 
                                   JOIN PitchTypes t ON p.TypeID = t.TypeID";

                    SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptPitches.DataSource = dt;
                    rptPitches.DataBind();
                }
                catch (Exception ex)
                {
                    // Ghi log lỗi nếu cần thiết
                    Response.Write("Lỗi kết nối: " + ex.Message);
                }
            }
        }
    }
}