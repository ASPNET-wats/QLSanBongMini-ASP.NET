using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace QLSanBongMini.Admin
{
    public partial class Default : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminName"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                ltrAdmin.Text = Session["AdminName"].ToString();
                LoadData();
            }
        }

        private void LoadData()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // 1. Load danh sách đơn hàng
                string sql = @"SELECT b.BookingID, u.FullName, u.PhoneNumber, p.PitchName, b.BookingDate, 
                               (CAST(t.StartTime AS VARCHAR(5)) + ' - ' + CAST(t.EndTime AS VARCHAR(5))) AS TimeDisplay, 
                               b.Status FROM Bookings b
                               JOIN Users u ON b.UserID = u.UserID
                               JOIN Pitches p ON b.PitchID = p.PitchID
                               JOIN TimeSlots t ON b.SlotID = t.SlotID ORDER BY b.BookingID DESC";

                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBookings.DataSource = dt;
                gvBookings.DataBind();

                // 2. Thống kê nhanh cho "oai"
                conn.Open();
                ltrTotalBooking.Text = new SqlCommand("SELECT COUNT(*) FROM Bookings", conn).ExecuteScalar().ToString();
                ltrPending.Text = new SqlCommand("SELECT COUNT(*) FROM Bookings WHERE Status = N'Chờ xác nhận'", conn).ExecuteScalar().ToString();

                object rev = new SqlCommand("SELECT SUM(TotalPrice) FROM Bookings WHERE Status != N'Đã hủy'", conn).ExecuteScalar();
                ltrRevenue.Text = rev != DBNull.Value ? string.Format("{0:N0}", rev) : "0";
            }
        }

        protected void btnDuyet_Click(object sender, EventArgs e)
        {
            string id = (sender as LinkButton).CommandArgument;
            ExecuteSql("UPDATE Bookings SET Status = N'Đã xác nhận' WHERE BookingID = " + id);
            LoadData();
        }

        protected void btnXoa_Click(object sender, EventArgs e)
        {
            string id = (sender as LinkButton).CommandArgument;
            ExecuteSql("DELETE FROM Bookings WHERE BookingID = " + id);
            LoadData();
        }

        private void ExecuteSql(string sql)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}