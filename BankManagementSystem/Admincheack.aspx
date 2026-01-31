<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admincheack.aspx.cs" Inherits="BankManagementSystem.Admincheack" %>

<%@ Import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%
        string a = Request.Params["t1"];
        string b = Request.Params["t2"];

        string query = "SELECT COUNT(*) FROM Customerdata";//for no of customers

        string query1 = "SELECT COUNT(*) FROM tdata";        //for no of transactions

        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        if (a == "seema" && b == "admin123")
        {
            SqlCommand cmd = new SqlCommand(query, con);
            SqlCommand cmd1 = new SqlCommand(query1, con);

            int count = (int)cmd.ExecuteScalar();   // get count of customer
            int count1 = (int)cmd1.ExecuteScalar();  //get count of transactions
            Session["count"] = count;               // store in session
            Session["count1"] = count1;

            Response.Redirect("Admindashboardd.aspx");
        }
        else
        {
            Response.Write("<script>");
            Response.Write("alert('Invalid login !! Please Enter valid Credentials')");
            Response.Write("</script>");
        }

        con.Close();
    %>
</body>
</html>
