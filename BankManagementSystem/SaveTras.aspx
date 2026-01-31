<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SaveTras.aspx.cs" Inherits="BankManagementSystem.SaveTras" %>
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
       
        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection conn = new SqlConnection(path);
        conn.Open();
        
        SqlCommand ucmd = new SqlCommand("insert into  tdata (tamt,tdate,accno) values('" + x + "','" + y + "','" + z + "')", conn);


         ucmd.ExecuteNonQuery();
   

        %>
</body>
</html>
