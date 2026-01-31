<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Savewithdraw.aspx.cs" Inherits="BankManagementSystem.Savewithdraw" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   
    <%
        String x, y, z;
        x = Request.Params["a"];//amt 
        y = Request.Params["b"];//date
        z = Request.Params["c"];//accno
             Response.Write(x + " hellot");
        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("insert into  tdata (tamt,tdate,accno) values('"+x+"','"+y+"','"+z+"')", con);


        cmd.ExecuteNonQuery();
   

        %>
</body>
</html>
