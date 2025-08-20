<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	

    <form action="Studentdataservlet" method="post">
        <label for="name">Name:</label>
        <input type="text"  name="firstname" required>
        
<br><br>
        <label for="std">Standard:</label>
        <input type="text"  name="Standard" required>
       
<br><br> 
        <label for="gender">Gender:</label>
        <br>
        <input type="radio" name="gender" value="Male" required>
        <label for="male">Male</label>
        <br>
        <input type="radio"  name="gender" value="Female">
        <label for="female">Female</label>
        <br>
        <input type="radio" name="gender" value="Other">
        <label for="other">Other</label>
<br><br>
        <label for="city">City:</label>
        <input type="text"  name="city" required>

        <input type="submit" value="Submit">
    </form>
</body>
</html>

