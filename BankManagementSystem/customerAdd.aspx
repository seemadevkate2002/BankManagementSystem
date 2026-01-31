<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customerAdd.aspx.cs" Inherits="BankManagementSystem.customerAdd" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body><% 
          String a, b,c,d,e,f;
          int count = 6;
          Session["counter"] = count;

          a = Request.Params["t1"];//id
          b = Request.Params["t2"];//name
          c = Request.Params["t3"];//accoutno
          d = Request.Params["t4"];//phone
          e = Request.Params["t5"];//balance
          f = Request.Params["t6"];//email

          string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";

          SqlConnection con = new SqlConnection(path);
          con.Open();

          SqlCommand cmd = new SqlCommand("INSERT INTO  Customerdata (Cid, Cname,CAccountno ,MobNo, CAbalance,Email) VALUES ('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+f+"')", con);


          cmd.ExecuteNonQuery();
          if (Session["counter"] != null)
          {
              int currentcounter = (int)Session["counter"];
              Session["counter"] = currentcounter + 1;
          }

          Response.Redirect("managecustomer.aspx");

    %>
</body>
</html>
