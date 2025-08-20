package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.RequestDispatcher;

@WebServlet("/AddUserServlet")
public class AddUserServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String firstName = request.getParameter("firstName");
	    String lastName  = request.getParameter("lastName");
	    String email     = request.getParameter("email");
	    String password  = request.getParameter("password");

	    String message = "";

	    String driverName = "com.mysql.cj.jdbc.Driver";
	    String dbUrl = "jdbc:mysql://localhost:3306/hmtavengers";
	    String dbUserName = "root";
	    String dbPassword = "root";

	    try {
	    	
	        Class.forName(driverName);
	        Connection dbConnection = DriverManager.getConnection(dbUrl, dbUserName, dbPassword);

	        PreparedStatement pstmt = dbConnection.prepareStatement(
	            "INSERT INTO users (firstName, lastName, email, password) VALUES (?, ?, ?, ?)");

	        pstmt.setString(1, firstName);
	        pstmt.setString(2, lastName);
	        pstmt.setString(3, email);
	        pstmt.setString(4, password); 

	        int result = pstmt.executeUpdate();

	        if (result > 0) {
	        	
	            message = "User added successfully!";
	        
	        } else {
	        
	        	message = "Failed to add user.";
	        
	        }

	        pstmt.close();
	        dbConnection.close();

	    } catch (Exception e) {
	        
	    	e.printStackTrace();
	    }

	    request.setAttribute("message", message);
	    request.setAttribute("firstName", firstName);
	    request.setAttribute("lastName", lastName);
	    request.setAttribute("email", email);
	    request.setAttribute("password", password); 

	    RequestDispatcher rd = request.getRequestDispatcher("DisplayUser.jsp");
	    rd.forward(request, response);
	

	}


}