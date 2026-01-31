<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CInfo.aspx.cs" Inherits="BankManagementSystem.CInfo" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%
        String a, b,c,d,e;
        a = Request.Params["t1"];//id
        b = Request.Params["t2"];//psw
        c = Request.Params["t3"];//accno
        d = Request.Params["t4"];//name
        e = Request.Params["t5"];//balance

        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("insert into  Customerdata (Cid,Cpassword,CAccountno,Cname,CAbalance) values('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"')", con);


        cmd.ExecuteNonQuery();
        
         Response.Write("<script>");
         Response.Write("alert('Account Created Succesfully!!')");
         Response.Write("</script>");
          
        

        %>
</body>
</html>
