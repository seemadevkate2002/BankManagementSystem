<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Accountadd.aspx.cs" Inherits="BankManagementSystem.Accountadd" %>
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
        b = Request.Params["t2"];//name
        c = Request.Params["t3"];//atype
        d = Request.Params["t4"];//balance
        e = Request.Params["t5"];//status

        string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("INSERT INTO  Customerdata (Cid, Cname, Atype, CAbalance, Astatus) VALUES ('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"')", con);


        cmd.ExecuteNonQuery();

        Response.Redirect("Manageaccount.aspx");


        %>
</body>
</html>
