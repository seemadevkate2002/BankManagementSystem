<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Updatecustomer.aspx.cs" Inherits="BankManagementSystem.Updatecustomer" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%
        string a, b, c, d, e;

         a = Request.Params["t1"];//name
         b = Request.Params["t2"];//accno
         c = Request.Params["t3"];//email
         d = Request.Params["t4"];//mobno
          e = Request.Params["t5"];//id

        
        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("update Customerdata set Cname='"+a+"',CAccountno='"+b+"',Email='"+c+"',MobNO='"+d+"' where Cid='"+e+"' ", con);


        cmd.ExecuteNonQuery();

        Response.Redirect("managecustomer.aspx");

        %>
</body>
</html>
