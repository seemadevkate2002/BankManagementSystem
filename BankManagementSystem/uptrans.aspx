<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="uptrans.aspx.cs" Inherits="BankManagementSystem.uptrans" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string a, b,c;

       a = Request.Params["t1"];//name
       b = Request.Params["t2"];//status
       c = Request.Params["t3"];//id


      
       string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

       SqlConnection con = new SqlConnection(path);
       con.Open();

       SqlCommand cmd = new SqlCommand("update tdata set Cname='"+a+"' , tstatus='"+b+"' where tid='"+c+"' ", con);

       
       cmd.ExecuteNonQuery();

        Response.Redirect("mtransaction.aspx");

      %>
</body>
</html>
