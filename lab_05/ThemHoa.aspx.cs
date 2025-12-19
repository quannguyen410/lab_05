using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;

namespace lab_05
{
    public partial class ThemHoa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoai();
                // Set default date to today
                txtNgayCapNhat.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void LoadLoai()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["HoaTuoiDBConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT MaLoai, TenLoai FROM Loai ORDER BY TenLoai";
                SqlCommand cmd = new SqlCommand(query, conn);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                ddlLoai.DataSource = reader;
                ddlLoai.DataTextField = "TenLoai";
                ddlLoai.DataValueField = "MaLoai";
                ddlLoai.DataBind();

                reader.Close();
            }
        }

        protected void btnThemMoi_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Upload image
                    string fileName = "";
                    if (fileHinh.HasFile)
                    {
                        string uploadFolder = Server.MapPath("~/Uploads/Hinh_San_Pham/");
                        if (!Directory.Exists(uploadFolder))
                        {
                            Directory.CreateDirectory(uploadFolder);
                        }

                        string extension = Path.GetExtension(fileHinh.FileName);
                        fileName = Guid.NewGuid().ToString() + extension;
                        string filePath = Path.Combine(uploadFolder, fileName);
                        fileHinh.SaveAs(filePath);
                    }

                    // Insert into database
                    string connectionString = ConfigurationManager.ConnectionStrings["HoaTuoiDBConnectionString"].ConnectionString;

                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();

                        // Insert new flower (MaHoa is IDENTITY, so don't include it in INSERT)
                        string insertQuery = @"INSERT INTO Hoa (TenHoa, Gia, Hinh, MaLoai, NgayDang, SoLuotXem) 
                                             VALUES (@TenHoa, @Gia, @Hinh, @MaLoai, @NgayDang, @SoLuotXem)";
                        SqlCommand insertCmd = new SqlCommand(insertQuery, conn);
                        insertCmd.Parameters.AddWithValue("@TenHoa", txtTenHoa.Text.Trim());
                        insertCmd.Parameters.AddWithValue("@Gia", Convert.ToInt32(txtGia.Text));
                        insertCmd.Parameters.AddWithValue("@Hinh", fileName);
                        insertCmd.Parameters.AddWithValue("@MaLoai", Convert.ToInt32(ddlLoai.SelectedValue));
                        insertCmd.Parameters.AddWithValue("@NgayDang", Convert.ToDateTime(txtNgayCapNhat.Text));
                        insertCmd.Parameters.AddWithValue("@SoLuotXem", 0);

                        int result = insertCmd.ExecuteNonQuery();

                        if (result > 0)
                        {
                            lblThongBao.Text = "Thêm hoa mới thành công!";
                            lblThongBao.CssClass = "alert alert-success d-block mt-3";
                            lblThongBao.Visible = true;

                            // Clear form
                            txtTenHoa.Text = "";
                            txtGia.Text = "";
                            txtNgayCapNhat.Text = DateTime.Now.ToString("yyyy-MM-dd");
                            ddlLoai.SelectedIndex = 0;
                        }
                        else
                        {
                            lblThongBao.Text = "Có lỗi xảy ra khi thêm hoa!";
                            lblThongBao.CssClass = "alert alert-danger d-block mt-3";
                            lblThongBao.Visible = true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblThongBao.Text = "Lỗi: " + ex.Message;
                    lblThongBao.CssClass = "alert alert-danger d-block mt-3";
                    lblThongBao.Visible = true;
                }
            }
        }
    }
}

