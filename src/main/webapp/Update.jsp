<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<form action="AddProductServlet" method="post">
	ProductName: <input type="text" name="productName"/><br><br>
	category: <input type="text" name="category"/><br><br>
	
	price: <input type="text" name="price"/><br><br>
	qty: <input type="text" name="qty"/><br><br>
	
	<input type="submit" value="submit">
</form>


</body>
</html>