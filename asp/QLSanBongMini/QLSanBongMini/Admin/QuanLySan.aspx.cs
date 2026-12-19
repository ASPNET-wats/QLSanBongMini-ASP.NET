using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.IO;

namespace QLSanBongMini.Admin
{
    public partial class QuanLySan : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminName"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack) LoadPitches();
        }

        private void LoadPitches()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Pitches", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvPitches.DataSource = dt;
                gvPitches.DataBind();
            }
        }

        protected void gvPitches_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvPitches.EditIndex = e.NewEditIndex;
            LoadPitches();
        }

        protected void gvPitches_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvPitches.EditIndex = -1;
            LoadPitches();
        }

        protected void gvPitches_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvPitches.Rows[e.RowIndex];
            int pitchId = Convert.ToInt32(gvPitches.DataKeys[e.RowIndex].Value);

            string name = (row.FindControl("txtPitchName") as TextBox).Text;
            string status = (row.FindControl("ddlStatus") as DropDownList).SelectedValue;

            FileUpload fu = (FileUpload)row.FindControl("fuImage");
            string imagePath = (row.FindControl("hdOldImage") as HiddenField).Value;

            if (fu.HasFile)
            {
                string fileName = Path.GetFileName(fu.FileName);
                string folderPath = Server.MapPath("~/images/");
                if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                fu.SaveAs(folderPath + fileName);
                imagePath = "images/" + fileName;
            }

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "UPDATE Pitches SET PitchName=@name, Status=@status, ImagePath=@img WHERE PitchID=@id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@img", imagePath);
                cmd.Parameters.AddWithValue("@id", pitchId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvPitches.EditIndex = -1;
            LoadPitches();
            lblMsg.Text = "Cập nhật thành công!";
            lblMsg.ForeColor = System.Drawing.Color.Green;
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = (sender as LinkButton).CommandArgument;
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                try
                {
                    conn.Open();
                    // Xóa các đơn đặt sân liên quan trước để tránh lỗi khóa ngoại
                    string sql = "DELETE FROM Bookings WHERE PitchID = @id; DELETE FROM Pitches WHERE PitchID = @id;";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();

                    lblMsg.Text = "Đã xóa sân!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Lỗi: " + ex.Message;
                }
            }
            LoadPitches();
        }
    }
}