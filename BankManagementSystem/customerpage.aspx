<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customerpage.aspx.cs" Inherits="BankManagementSystem.customerpage" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Customer Dashboard | Bank Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .sidebar {
            height: 100vh;
            background-color: #0d6efd;
            color: white;
        }
        .sidebar a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 8px;
        }
        .sidebar a:hover {
            background-color: #084298;
        }
        .dashboard-card {
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar p-3">
            <h4 class="text-center mb-4">Customer Panel</h4>
            <a href="#"><i class="bi bi-house"></i> Dashboard</a>
            <a href="#"><i class="bi bi-cash-stack"></i> Deposit</a>
            <a href="#"><i class="bi bi-arrow-down-circle"></i> Withdraw</a>
