<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="updateaccount.aspx.cs" Inherits="BankManagementSystem.updateaccount" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string a, b, c, d, e;

 
 b = Request.Params["t2"];//name
 c = Request.Params["t3"];//type
 d = Request.Params["t4"];//balance
  e = Request.Params["t5"];//status
a = Request.Params["t1"];//id

string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

SqlConnection con = new SqlConnection(path);
con.Open();

SqlCommand cmd = new SqlCommand("update Customerdata set Cname='"+b+"',Atype='"+c+"',CAbalance='"+d+"',Astatus='"+e+"' where Cid='"+a+"' ", con);


cmd.ExecuteNonQuery();

Response.Redirect("Manageaccount.aspx");
       %>
</body>
</html>
