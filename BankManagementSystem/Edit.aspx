<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Edit.aspx.cs" Inherits="BankManagementSystem.Edit" %>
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

       SqlCommand cmd = new SqlCommand("Select * from Customerdata where Cid='" + id + "'", con);

       SqlDataReader br = cmd.ExecuteReader();
       br.Read();

       //Response.Write(br["Cid"]);
       // Response.Write(br["Cname"]);
       // Response.Write(br["Cid"]);


       %>
    <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bank Customer Edit Form</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1601597111158-2fceff292cdc");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 500px;
        }

        .form-title {
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
            color: #0d6efd;
        }
    </style>
</head>
<body>

    <div class="form-card">
        <h3 class="form-title">Edit Customer Details</h3>

        <form action="Updatecustomer.aspx" method="post">
            <div class="mb-3">
               <input type="hidden" name="t5"  value="<%=br["Cid"] %>" class="form-control" placeholder=""><br />
              
                <label class="form-label">Customer Name</label>

                <input type="text" name="t1" value="<%=br["Cname"] %>" class="form-control" placeholder="Enter customer name">
            </div>

            <div class="mb-3">
                <label class="form-label">Account Number</label>
                <input type="text"name="t2" value="<%=br["CAccountno"] %>" class="form-control" placeholder="Enter account number">
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="t3" value="<%=br["Email"] %>" class="form-control" placeholder="Enter email">
            </div>

            <div class="mb-3">
                <label class="form-label">Mobile Number</label>
                <input type="text" name="t4" value ="<%=br["MobNo"] %>" class="form-control" placeholder="Enter mobile number">
            </div>

          

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-primary">Update</button>
                <a href="managecustomer.aspx" type="reset" class="btn btn-outline-secondary">Cancel</a>
            </div>
        </form>
    </div>

</body>
</html>

</body>
</html>
