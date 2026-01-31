<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="deposite.aspx.cs" Inherits="BankManagementSystem.deposite" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%
        string a = Request.Params["d1"];   // account number
        string b = Request.Params["d2"];   // amount to add
       

        Session["accno"] = a;
        Session["amt"] = b;
       

        string path = @"Data Source=SEEMSDEVKATEHP\SQLEXPRESS;
                Initial Catalog=SBIbank;
                Integrated Security=true";


        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("SELECT CAccountno FROM Customerdata WHERE CAccountno = '"+a+"'", con);

        SqlDataReader br=cmd.ExecuteReader();
        if (br.Read())
        {
            br.Close();

            SqlCommand upcmd = new SqlCommand("UPDATE Customerdata SET CAbalance =CAbalance+'"+b+"'  WHERE CAccountno = '"+a+"'", con);

            SqlDataReader sr = upcmd.ExecuteReader();

            sr.Read();
            Response.Redirect("Receptdeposite.aspx");
        }
        else
        {
            br.Close();
            Response.Write("<script>");
            Response.Write("alert('Account Not Found! Create Account!')");
            Response.Write("</script>");
        }

    %>
</body>
</html>
