<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="transfer.aspx.cs" Inherits="BankManagementSystem.transfer" %>
<%@import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string fromAcc = Request.Params["t1"];
       string toAcc   = Request.Params["t2"];
       decimal amount = Convert.ToDecimal(Request.Params["t3"]);

       Session["amount"] = amount;
       Session["sendacc"] = fromAcc;
       Session["rcvacc"] = toAcc;

       string path = @"Data Source=SEEMSDEVKATEHP\SQLEXPRESS;Initial Catalog=SBIbank;Integrated Security=true";

       using (SqlConnection con = new SqlConnection(path))
       {
           con.Open();

           try
           {
               // 1. Debit sender only if balance is enough
               SqlCommand Cmd = new SqlCommand("UPDATE Customerdata SET CAbalance = CAbalance - '"+amount+"'  WHERE CAccountno = '"+fromAcc+"' AND CAbalance >= '"+amount+"'",con);

               int debitRows = Cmd.ExecuteNonQuery();

               if (debitRows == 0)  //0=transaction not succesfull or 1=transaction suceesfull
               {
                   Response.Write("<script>alert('Insufficient balance or sender not found');</script>");
                   return;
               }

               // 2. Credit receiver
               SqlCommand upCmd = new SqlCommand("UPDATE Customerdata SET CAbalance = CAbalance +'"+amount+"' WHERE CAccountno = '"+toAcc+"'",con);



               int creditRows = upCmd.ExecuteNonQuery();

               if (creditRows == 0)
               {
                   Response.Write("<script>alert('Receiver account not found');</script>");
                   return;
               }

               Response.Redirect("Recepttransfer.aspx");
           }
           catch
           {
               Response.Write("<script>alert('Transfer failed');</script>");
           }
       }



       %>
</body>
</html>
