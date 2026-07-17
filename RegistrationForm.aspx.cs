using BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ThreeTierArchitecture3
{
    public partial class RegistrationForm : System.Web.UI.Page
    {
        BLL obj=new BLL();
        protected void Page_Load(object sender, EventArgs e)
        {
            BindGridView();
        }
        private void BindGridView()
        {
            SqlConnection con = new SqlConnection("Data Source=DESKTOP-LII9FGA\\SQLEXPRESS; Initial Catalog=registration; Integrated Security=True");
            SqlDataAdapter da = new SqlDataAdapter("select * from register", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string firstName = txtfirstname.Text;
            string lastName = txtlastname.Text;
            string email = txtemail.Text;
            string password = txtpassword.Text;
            string confirmPassword = txtcpassword.Text;
            string mobile=txtmobile.Text;
            int i=obj.InsertUser(firstName, lastName, email, password, confirmPassword, mobile);
            if(i>=0)
            {
                Response.Write("<script>alert('Data Inserted Successfully')</script>");
            }
            else
            {
                Response.Write("<script>alert('Data Not Inserted')</script>");
            }
            BindGridView();
        }

        
    }
}