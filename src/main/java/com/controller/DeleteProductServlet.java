package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;


@WebServlet("/DeleteProductServlet")
public class DeleteProductServlet extends HttpServlet{

		
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			
			int productId = Integer.parseInt(request.getParameter("productId"));
			
			try {
		           
		        	Connection con = DbConnection.getConnection();
		        
		        	
		        	 PreparedStatement ps = con.prepareStatement("DELETE FROM products WHERE productId = ?");
		        	 
		        	  ps.setInt(1, productId);
	
		              int result = ps.executeUpdate();
//		              con.close();
	
		              if (result > 0) {
		                  response.sendRedirect("DBListProductServlet"); // redirect to updated list
		              } else {
		                  response.getWriter().println("Product not found or delete failed.");
		              }
	          	} catch(Exception e) {
	          		e.printStackTrace();
	          	}
	            
		}
		
		
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			
int productId = Integer.parseInt(request.getParameter("productId"));
			
			try {
		           
		        	Connection con = DbConnection.getConnection();
		        
		        	
		        	 PreparedStatement ps = con.prepareStatement("DELETE FROM products WHERE productId = ?");
		        	 
		        	  ps.setInt(1, productId);
	
		              int result = ps.executeUpdate();
//		              con.close();
	
		              if (result > 0) {
		                  response.sendRedirect("DBListProductServlet"); // redirect to updated list
		              } else {
		                  response.getWriter().println("Product not found or delete failed.");
		              }
	          	} catch(Exception e) {
	          		e.printStackTrace();
	          	}
		}
		

}

