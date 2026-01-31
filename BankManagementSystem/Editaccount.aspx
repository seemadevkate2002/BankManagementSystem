<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Editaccount.aspx.cs" Inherits="BankManagementSystem.Editaccount" %>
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
        Response.Write(id);

        %>
    <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Edit Account</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      min-height: 100vh;
      background: linear-gradient(
        rgba(0, 0, 0, 0.6),
        rgba(0, 0, 0, 0.6)
      ),
      url("https://images.unsplash.com/photo-1520607162513-77705c0f0d4a");
      background-size: cover;
      background-position: center;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: Arial, sans-serif;
    }

    .account-card {
      background: #ffffff;
      border-radius: 12px;
      padding: 30px;
      width: 100%;
      max-width: 520px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    }

    .account-card h2 {
      text-align: center;
      margin-bottom: 25px;
      font-weight: 600;
    }

    .btn-custom {
      background-color: #198754;
      border: none;
    }

    .btn-custom:hover {
      background-color: #146c43;
    }
  </style>
</head>
<body>

  <div class="account-card">
    <h2>Edit Account</h2>

    <form action="updateaccount.aspx" method="post">
      <!-- Account ID -->
      <div class="mb-3">
        <label class="form-label">Account ID</label>
        <input type="text" name="t1" value="<%=br["Cid"] %>"  class="form-control" placeholder="Enter account ID" readonly>
      </div>

      <!-- Account Name -->
      <div class="mb-3">
        <label class="form-label">Account Name</label>
        <input type="text"name="t2" value="<%=br["Cname"] %>" class="form-control" placeholder="Enter account name">
      </div>

      <!-- Account Type -->
      <div class="mb-3">
        <label class="form-label">Account Type</label>
        <select name="t3" value="<%=br["Atype"] %>" class="form-select">
          <option selected disabled>Select account type</option>
          <option>Savings</option>
          <option>Current</option>
          <option>Business</option>
          <option>Student</option>
        </select>
      </div>

      <!-- Balance -->
      <div class="mb-3">
        <label class="form-label">Balance</label>
        <input type="number"name="t4" value="<%=br["CAbalance"] %>"  class="form-control" placeholder="Enter balance">
      </div>

      <!-- Account Status -->
      <div class="mb-4">
        <label class="form-label">Account Status</label>
        <select name="t5" value="<%=br["Astatus"] %>" class="form-select">
          <option selected disabled>Select status</option>
          <option>Active</option>
          <option>Inactive</option>
          <option>Suspended</option>
          <option>Closed</option>
        </select>
      </div>

      <!-- Buttons -->
      <div class="d-grid gap-2">
        <button type="submit" class="btn btn-custom text-white">
          Update Account
        </button>
        <a href="Manageaccount.aspx" type="reset" class="btn btn-outline-secondary">
          Cancel
        </a>
      </div>
    </form>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

</body>
</html>
