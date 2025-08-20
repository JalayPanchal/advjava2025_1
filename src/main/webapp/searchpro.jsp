<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Product</title>

    <!-- Bootstrap 4.5 CDN -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- External CSS -->
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>

    <div class="container mt-5">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <h4>Search Product</h4>
            </div>
            <div class="card-body">
                <form action="SearchProServlet" method="post">
                    <div class="form-group">
                        <label for="productName">Enter Product Name:</label>
                        <input type="text" name="productName" class="form-control" id="productName" placeholder="Product Name" required>
                    </div>
                    <button type="submit" class="btn btn-success">Search</button>
                </form>
            </div>
        </div>
    </div>

</body>
</html>
