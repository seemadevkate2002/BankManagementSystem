<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>State Bank of India - Personal Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f7fa;
        }

        /* SBI Blue */
        .sbi-blue {
            background-color: #0d47a1;
        }

        .sbi-text-blue {
            color: #0d47a1;
        }

        /* Running Text */
        .news-ticker {
            background: #ffeb3b;
            overflow: hidden;
            white-space: nowrap;
        }


        .news-ticker span {
            display: inline-block;
            padding-left: 100%;
            animation: ticker 15s linear infinite;
            font-weight: 600;
        }

        @keyframes ticker {
            0% { transform: translateX(0); }
            100% { transform: translateX(-100%); }
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(to right, #0d47a1, #1976d2);
            color: white;
            padding: 60px 20px;
        }

        .service-card {
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .service-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        footer {
            background: #0d47a1;
            color: white;
            padding: 20px 0;
        }
        
    </style>
</head>

<body>

<!-- Top Header -->
<div class="sbi-blue text-white text-center py-2">
    <strong>State Bank of India</strong> – The Banker to Every Indian
</div>

<!-- Running Text -->
<div class="news-ticker py-2">
    <span>
        🔔 Important Notice: KYC update mandatory | 🚀  SBI – Bank anytime, anywhere |
        💳 Apply for SBI Credit Card online | 📢 Beware of fraud calls – SBI never asks for OTP
    </span>
</div>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold sbi-text-blue" href="#">SBI</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

     <br />
    </div>
</nav>

<!-- Hero Section -->
<section class="hero text-center">
    <div class="container">
        <h1 class="fw-bold">Welcome to State Bank of India</h1>
        <p class="lead">Safe • Secure • Trusted Banking for Every Indian</p>
        <a href="index.aspx" class="btn btn-warning btn-lg me-2">Login to Internet Banking</a>
  
    </div>
</section>
     <br /> <br /> <br /> <br /> <br /> <br /><br /> <br /><br />
    <div style="background-color:lawngreen" class="news-ticker py-2">
    <span class="bodystyle">
        State Bank of India | 📢 Personal Banking  | 🚀 Corporate Banking | 💳 Bussines Banking
    </span>
</div>
   

<!-- Footer -->
<footer class="text-center">
    <div class="container">
        <p class="mb-1">© 2026 State Bank of India</p>
        <small>This is a demo website created for learning purposes.</small>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
