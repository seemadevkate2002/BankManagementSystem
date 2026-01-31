<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="tEdit.aspx.cs" Inherits="BankManagementSystem.tEdit" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Bank Management System</title>

  <!-- Bootstrap CSS -->
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
  >

  <style>
    html, body {
      height: 100%;
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background-image: url("https://images.unsplash.com/photo-1612831455548-7e233f3f1a7e?auto=format&fit=crop&w=1950&q=80"); /* beautiful bank image */
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
      position: relative;
    }

    /* Dark overlay for readability */
    body::before {
      content: "";
      position: absolute;
      inset: 0;
      background: rgba(0, 0, 0, 0.6);
      z-index: 0;
    }

    .content {
      position: relative;
      z-index: 1;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .card {
      border-radius: 15px;
      padding: 2rem;
      background-color: rgba(255, 255, 255, 0.95);
      box-shadow: 0 8px 25px rgba(0,0,0,0.3);
    }

    .form-label {
      font-weight: 600;
    }

    .btn-primary {
      background-color: #007bff;
      border: none;
    }

    .btn-primary:hover {
      background-color: #0056b3;
    }
  </style>
</head>

<body>
<%
    int id = int.Parse(Request.Params["k"]);

    string path = "Data Source=SEEMSDEVKATEHP\\SQLEXPRESS; Initial Catalog=SBIbank; Integrated Security=true";
    SqlConnection con = new SqlConnection(path);
    con.Open();

    SqlCommand cmd = new SqlCommand("SELECT * FROM tdata WHERE tid=@tid", con);
    cmd.Parameters.AddWithValue("@tid", id);

    SqlDataReader br = cmd.ExecuteReader();
    br.Read();
%>

  <div class="content">
    <div class="card" style="width: 400px;">
      <h4 class="text-center mb-4">Update Transaction Status</h4>

      <form action="uptrans.aspx" method="post">
        <input type="hidden" name="t3" value="<%= br["tid"] %>">

        <div class="mb-3">
          <label class="form-label">Customer Name</label>
          <input name="t1" type="text" class="form-control" value="<%= br["Cname"] %>" placeholder="Enter Name">
        </div>

        <div class="mb-3">
          <label class="form-label">Status</label>
          <select name="t2" class="form-select">
            <option selected>Select status</option>
            <option>Pending</option>
            <option>Completed</option>
            <option>Failed</option>
          </select>
        </div>

        <button type="submit" class="btn btn-primary w-100">Update Status</button>
      </form>
    </div>
  </div>
</body>
</html>
