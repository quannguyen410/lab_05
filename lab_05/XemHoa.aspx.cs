using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace lab_05
{
    public partial class XemHoa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoai();
                LoadHoa(1); // Default to category ID = 1 (Hoa tươi bó)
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
                
                // Set default to MaLoai = 1 (Hoa tươi bó)
                if (ddlLoai.Items.FindByValue("1") != null)
                {
                    ddlLoai.SelectedValue = "1";
                }
            }
        }

        private void LoadHoa(int maLoai)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["HoaTuoiDBConnectionString"].ConnectionString;
            
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT MaHoa, TenHoa, Gia, Hinh, MaLoai, NgayDang, SoLuotXem FROM Hoa WHERE MaLoai = @MaLoai ORDER BY TenHoa";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@MaLoai", maLoai);
                
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                
                rptHoa.DataSource = reader;
                rptHoa.DataBind();
                
                reader.Close();
            }
        }

        protected void ddlLoai_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlLoai.SelectedValue != null && !string.IsNullOrEmpty(ddlLoai.SelectedValue))
            {
                int maLoai = Convert.ToInt32(ddlLoai.SelectedValue);
                LoadHoa(maLoai);
            }
        }
    }
}

