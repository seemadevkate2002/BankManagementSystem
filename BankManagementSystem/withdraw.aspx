<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="withdraw.aspx.cs" Inherits="BankManagementSystem.withdraw" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string a = Request.Params["w1"];   // account number
       string b = Request.Params["w2"];   // withdrawal amount

       Session["X"] = a;
       Session["y"] = b;
       decimal withdrawAmount = Convert.ToDecimal(b);

       string path = @"Data Source=SEEMSDEVKATEHP\SQLEXPRESS;
                Initial Catalog=SBIbank;
                Integrated Security=true";

       using (SqlConnection con = new SqlConnection(path))
       {
           con.Open();

           // Get current balance
           SqlCommand cmd = new SqlCommand(
               "SELECT CAbalance FROM Customerdata WHERE CAccountno = '"+a+"'",
               con);



           SqlDataReader br = cmd.ExecuteReader();

           if (br.Read())
           {
               decimal currentBalance = Convert.ToDecimal(br["CAbalance"]);
               br.Close();

               if (currentBalance >= withdrawAmount)
               {
                   // Withdraw amount
                   SqlCommand upcmd = new SqlCommand(
                       "UPDATE Customerdata SET CAbalance = CAbalance -'"+b+"' WHERE CAccountno = '"+a+"'",
                       con);


                   upcmd.ExecuteNonQuery();

                   Response.Redirect("Receptwithdrwa.aspx");
               }
               else
               {
                   Response.Write("<script>");
                   Response.Write("alert('Insufficient Balance!!!')");
                   Response.Write("</script>");


               }
           }
           else
           {
               br.Close();


               Response.Write("<script>");
               Response.Write("alert('Account not found!!!')");
               Response.Write("</script>");



           }
       }


       %>
</body>
</html>
