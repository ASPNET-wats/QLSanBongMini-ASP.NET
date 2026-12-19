using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace QLSanBongMini.Admin
{
    public partial class PhanHoi : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminName"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack) LoadFeedbacks();
        }

        private void LoadFeedbacks()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Lấy các phản hồi mới nhất lên đầu
                string sql = "SELECT * FROM Feedbacks ORDER BY CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvFeedbacks.DataSource = dt;
                gvFeedbacks.DataBind();
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = (sender as LinkButton).CommandArgument;
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "DELETE FROM Feedbacks WHERE FeedbackID = @id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            LoadFeedbacks(); // Tải lại danh sách sau khi xóa
        }
    }
}