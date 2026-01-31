<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Delete.aspx.cs" Inherits="BankManagementSystem.Delete" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%
        int id = int.Parse(Request.Params["k"]);

        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("delete from Customerdata  where Cid='"+id+"' ", con);
        cmd.ExecuteNonQuery();

        
        Response.Redirect("managecustomer.aspx");

        %>
   
</body>
</html>
