package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet{

		
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
			
			String productName = request.getParameter("productName");
	        String category = request.getParameter("category");
	        String priceStr =  request.getParameter("price");
	        String qtyStr = request.getParameter("qty");
	        
	        
			try {
		           
	        	Connection c = DbConnection.getConnection();
	        	
	            int price = Integer.parseInt(priceStr);
	            int quantity = Integer.parseInt(qtyStr);


	            PreparedStatement pstmt =c.prepareStatement(
	                    "INSERT INTO products (ProductName, Category, Price, qty) VALUES (?, ?, ?, ?)");
	            
	            pstmt.setString(1, productName);
	            pstmt.setString(2, category);
	            pstmt.setInt(3, price);
	            pstmt.setInt(4, quantity);
	            
	            pstmt.executeUpdate();

	          
	           
	          
	        } 
	        catch (Exception e) 
	        {
	            e.printStackTrace();
	        }
			 response.sendRedirect("addProduct.jsp");						
		}
}
