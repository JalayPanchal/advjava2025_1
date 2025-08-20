<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Home Page</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
            background-size: 400% 400%;
            animation: gradientMove 20s ease infinite;
            color: #fff;
        }

        @keyframes gradientMove {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        h1 {
            font-size: 3em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 5px rgba(0,0,0,0.5);
            color: #00bcd4;
        }

        p {
            font-size: 1.2em;
            max-width: 600px;
            text-align: center;
            color: #ccc;
            margin-bottom: 40px;
        }

        a {
            padding: 14px 35px;
            background-color: #00bcd4;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            font-size: 1em;
            border-radius: 8px;
            transition: 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 188, 212, 0.3);
        }

        a:hover {
            background-color: #008c9e;
            box-shadow: 0 8px 25px rgba(0, 188, 212, 0.5);
        }
    </style>
</head>
<body>

    <h1>Welcome to HOME</h1>
   
   <a href="CLogOutServlet">logout</a>
</body>
</html>