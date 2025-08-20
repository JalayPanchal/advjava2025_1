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

@WebServlet("/Dbproductservlet")
public class Dbproductservlet extends HttpServlet{

		
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
			
			
			
			try {
			
				String driverName = "com.mysql.cj.jdbc.Driver";
				String dbUrl = "jdbc:mysql://localhost:3306/hmtavengers";
				String dbuserName = "root";
				String dbpassword = "root";
				
				Class.forName(driverName);
				
				Connection con = DriverManager.getConnection(dbUrl,dbuserName , dbpassword);
				
				PreparedStatement pstmt = con.prepareStatement("insert into products (productName,category,price,qty) values(?,?,?,?)");
				
				String productName = request.getParameter("productName");
		        String category = request.getParameter("category");
		        String priceStr = request.getParameter("price");
		        String qtyStr = request.getParameter("qty");
				
				
		        pstmt.setString(1, productName);
		        pstmt.setString(2, category);
		        pstmt.setString(3, priceStr);
		        pstmt.setString(4, qtyStr);
				//run
				
				pstmt.executeUpdate();
				System.out.println("Record inserted.......");
				
			}catch(Exception e) {
				e.printStackTrace();
			}
			RequestDispatcher rd = request.getRequestDispatcher("AddProduct.jsp");
			rd.forward(request, response);
			
			
			
		}
}