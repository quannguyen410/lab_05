using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace lab_05
{
    public partial class TraCuu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize with default values
                txtGiaTu.Text = "200000";
                txtGiaDen.Text = "400000";
            }
        }

        protected void btnTimKiem_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int giaTu = Convert.ToInt32(txtGiaTu.Text);
                int giaDen = Convert.ToInt32(txtGiaDen.Text);

                if (giaTu > giaDen)
                {
                    lblThongBao.Text = "Giá từ phải nhỏ hơn hoặc bằng giá đến!";
                    lblThongBao.CssClass = "alert alert-danger d-block mt-3";
                    lblThongBao.Visible = true;
                    rptHoa.DataSource = null;
                    rptHoa.DataBind();
                    return;
                }

                LoadHoaTheoGia(giaTu, giaDen);
            }
        }

        private void LoadHoaTheoGia(int giaTu, int giaDen)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["HoaTuoiDBConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT MaHoa, TenHoa, Gia, Hinh, MaLoai, NgayDang, SoLuotXem FROM Hoa WHERE Gia >= @GiaTu AND Gia <= @GiaDen ORDER BY Gia";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@GiaTu", giaTu);
                cmd.Parameters.AddWithValue("@GiaDen", giaDen);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                rptHoa.DataSource = reader;
                rptHoa.DataBind();

                reader.Close();

                if (rptHoa.Items.Count == 0)
                {
                    lblThongBao.Text = "Không tìm thấy sản phẩm nào trong khoảng giá này!";
                    lblThongBao.CssClass = "alert alert-warning d-block mt-3";
                    lblThongBao.Visible = true;
                }
                else
                {
                    lblThongBao.Visible = false;
                }
            }
        }
    }
}

