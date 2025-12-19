using System;
using System.Web.UI;

namespace lab_05
{
    public partial class Layout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Set active link based on current page
            string currentPage = System.IO.Path.GetFileName(Request.Path).ToLower();
            
            lnkXemHoa.CssClass = "nav-link";
            lnkTraCuu.CssClass = "nav-link";
            lnkThemHoa.CssClass = "nav-link";
            
            if (currentPage.Contains("xemhoa"))
            {
                lnkXemHoa.CssClass = "nav-link active";
            }
            else if (currentPage.Contains("tracuu"))
            {
                lnkTraCuu.CssClass = "nav-link active";
            }
            else if (currentPage.Contains("themhoa"))
            {
                lnkThemHoa.CssClass = "nav-link active";
            }
        }
    }
}

