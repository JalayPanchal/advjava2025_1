<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>
<!-- ✅ Bootstrap 4.5 CSS CDN -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body class="container mt-5">

    <h2 class="mb-4">Add Product</h2>

    <form action="Dbproductservlet" method="post" class="border p-4 rounded shadow-sm bg-light">
        <div class="form-group">
            <label for="productName">Product Name:</label>
            <input type="text" name="productName" class="form-control" id="productName" required>
        </div>
        
        <div class="form-group">
            <label for="category">Category:</label>
            <input type="text" name="category" class="form-control" id="category" required>
        </div>
        
        <div class="form-group">
            <label for="price">Price:</label>
            <input type="text" name="price" class="form-control" id="price" required>
        </div>
        
        <div class="form-group">
            <label for="qty">Quantity:</label>
            <input type="text" name="qty" class="form-control" id="qty" required>
        </div>
        
        <button type="submit" class="btn btn-primary">Submit</button>
    </form>

</body>
</html>
