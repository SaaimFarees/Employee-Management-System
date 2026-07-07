using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Net;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace WebApplication35
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Getdispaly_sp;
        }

        protected void DISPLAY(object sender, EventArgs e)
        {
            getdisplay_sp();
        }

        protected void INSERT(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=EMS;Integrated Security=True");
            int id=int.Parse(TextBox1.Text);
            string name = TextBox2.Text,department=(DropDownList1.SelectedItem.Text),address=TextBox3.Text;
            long phone=long.Parse(TextBox4.Text);
            con.Open();
            SqlCommand cmd = new SqlCommand("exec insert_sp '"+id+"','"+name+"','"+department+"','"+address+"','"+phone+"'",con);
            cmd.ExecuteNonQuery();
            con.Close();
            //Getdisplay_sp();

        }

        protected void UPDATE(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=EMS;Integrated Security=True");
            int id = int.Parse(TextBox1.Text);
            string name = TextBox2.Text, department = (DropDownList1.SelectedItem.Text), address = TextBox3.Text;
            long phone = long.Parse(TextBox4.Text);
            con.Open();
            SqlCommand cmd = new SqlCommand("exec update_sp '" + id + "','" + name + "','" + department + "','" + address + "','" + phone + "'", con);
            cmd.ExecuteNonQuery();
            con.Close();
        }

        protected void DELETE(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=EMS;Integrated Security=True");
            int id = int.Parse(TextBox1.Text);
            con.Open();
            SqlCommand cmd = new SqlCommand("exec delete_sp '" + id + "'", con);
            cmd.ExecuteNonQuery();
            con.Close();
        }
        void getdisplay_sp()
        {
            SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=EMS;Integrated Security=True");
            con.Open();
            SqlCommand cmd = new SqlCommand("exec display_sp",con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();   
            con.Close();
        }

        protected void SEARCH(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=EMS;Integrated Security=True");
            int id = int.Parse(TextBox1.Text);
            con.Open();
            SqlCommand cmd = new SqlCommand("exec search_sp '" + id + "'", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
            con.Close();

        }
    }
}