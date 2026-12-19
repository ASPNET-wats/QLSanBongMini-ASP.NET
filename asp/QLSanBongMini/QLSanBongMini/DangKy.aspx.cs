using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace QLSanBongMini
{
    public partial class DangKy : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadThongTinSan();
                LoadKhungGio();
                txtNgayDat.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void LoadThongTinSan()
        {
            string id = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(id))
            {
                using (SqlConnection conn = new SqlConnection(strConn))
                {
                    string sql = "SELECT PitchName FROM Pitches WHERE PitchID = @id";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null) lblTenSan.Text = result.ToString();
                }
            }
        }

        private void LoadKhungGio()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT SlotID, CAST(StartTime AS VARCHAR(5)) + ' - ' + CAST(EndTime AS VARCHAR(5)) AS TimeDisplay FROM TimeSlots";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlKhungGio.DataSource = dt;
                ddlKhungGio.DataTextField = "TimeDisplay";
                ddlKhungGio.DataValueField = "SlotID";
                ddlKhungGio.DataBind();
            }
        }

        protected void btnDatSan_Click(object sender, EventArgs e)
        {
            string idSan = Request.QueryString["id"];
            if (string.IsNullOrEmpty(idSan)) return;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    conn.Open();
                    int userId;

                    // 1. Kiểm tra xem số điện thoại này đã có trong bảng Users chưa
                    string sqlCheck = "SELECT UserID FROM Users WHERE PhoneNumber = @phone";
                    SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn);
                    cmdCheck.Parameters.AddWithValue("@phone", txtSDT.Text);
                    object result = cmdCheck.ExecuteScalar();

                    if (result != null)
                    {
                        // Nếu đã tồn tại, lấy UserID cũ
                        userId = (int)result;
                    }
                    else
                    {
                        // Nếu chưa tồn tại, mới thực hiện INSERT User mới
                        string sqlUser = "INSERT INTO Users(FullName, PhoneNumber, RoleID, Username, Password) " +
                                         "OUTPUT INSERTED.UserID VALUES (@name, @phone, 3, @phone, '123')";
                        SqlCommand cmdUser = new SqlCommand(sqlUser, conn);
                        cmdUser.Parameters.AddWithValue("@name", txtHoTen.Text);
                        cmdUser.Parameters.AddWithValue("@phone", txtSDT.Text);
                        userId = (int)cmdUser.ExecuteScalar();
                    }

                    // 2. Lưu thông tin đặt sân vào bảng Bookings với userId đã tìm được
                    string sqlBooking = "INSERT INTO Bookings(UserID, PitchID, BookingDate, SlotID, Status) " +
                                       "VALUES (@uid, @pid, @date, @slot, N'Chờ xác nhận')";
                    SqlCommand cmdBooking = new SqlCommand(sqlBooking, conn);
                    cmdBooking.Parameters.AddWithValue("@uid", userId);
                    cmdBooking.Parameters.AddWithValue("@pid", idSan);
                    cmdBooking.Parameters.AddWithValue("@date", txtNgayDat.Text);
                    cmdBooking.Parameters.AddWithValue("@slot", ddlKhungGio.SelectedValue);
                    cmdBooking.ExecuteNonQuery();

                    ltrThongBao.Text = "<p class='msg-success'>Đăng ký thành công! Hệ thống đã ghi nhận lịch đặt của bạn.</p>";
                }
                catch (Exception ex)
                {
                    ltrThongBao.Text = "<p style='color:red;'>Lỗi hệ thống: " + ex.Message + "</p>";
                }
            }
        }
    }
}