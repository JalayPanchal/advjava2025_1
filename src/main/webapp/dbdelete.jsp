<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Product</title>
    
    <!-- Bootstrap 4.5 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">
    
    <style>
        body {
            background: linear-gradient(to right, #f5f7fa, #c3cfe2);
            font-family: 'Segoe UI', sans-serif;
        }
        .card {
            border-radius: 20px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }
        .btn-theme {
            background: linear-gradient(to right, #ff6e7f, #bfe9ff);
            color: #fff;
            font-weight: bold;
        }
        .btn-theme:hover {
            background: linear-gradient(to right, #ff4e50, #1fddff);
        }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4 bg-light">
                <h2 class="text-center mb-4 text-primary">Delete Product</h2>
                <form action="DbdeleteServlet" method="post">
                    <div class="form-group">
                        <label for="productName">Enter Product Name</label>
                        <input type="text" class="form-control border-primary" id="productName" name="productName" required>
                    </div>
                    <button type="submit" class="btn btn-theme btn-block">Delete Product</button>
                </form>
            </div>
        </div>
    </div>
</div>


</body>
</html>

	