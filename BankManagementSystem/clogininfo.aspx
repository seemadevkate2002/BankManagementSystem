<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="clogininfo.aspx.cs" Inherits="BankManagementSystem.clogininfo" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string a, b;
       a = Request.Params["t1"]; //id
       b = Request.Params["t2"];//password
      

       string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

       SqlConnection con = new SqlConnection(path);
       con.Open();


       SqlCommand cmd = new SqlCommand("select * from Customerdata where cid='"+a+"' and Cpassword='"+b+"'", con);

       SqlDataReader br = cmd.ExecuteReader();
       if(br.Read())
       {

           Response.Redirect("Transaction.aspx");

       }
       else
       {
           Response.Write("<script>");
           Response.Write("alert('Invalid login !! Please Enter valid Credentials')");
           Response.Write("</script>");
          
       }
 %>
       
</body>
</html>
