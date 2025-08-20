package com.controller;

import java.io.IOException;
import java.net.Authenticator.RequestorType;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/DBUpdateProductServlet")
public class DBUpdateProductServlet extends HttpServlet{

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String productName = request.getParameter("productName");
		String category = request.getParameter("category");
	    Integer price = Integer.parseInt(request.getParameter("price"));
	    Integer qty = Integer.parseInt(request.getParameter("qty"));
	    Integer productId = Integer.parseInt(request.getParameter("productId"));
	    
	    
	    try {
	    	
	    	Connection con = DbConnection.getConnection();
	    	PreparedStatement pstmt = con.prepareStatement(
	    			"update products set productName = ?  , category = ? , price = ? , qty = ? where productId = ?");
	    	
	    	pstmt.setString(1, productName);
	    	pstmt.setString(2, category);
	    	pstmt.setInt(3, price);
	    	pstmt.setInt(4, qty);
	    	pstmt.setInt(5, productId);
	    	
	    	pstmt.executeUpdate();
	    	
	    	response.sendRedirect("DBListProductServlet");
	    	
	    }catch(Exception e) {
	    	e.printStackTrace();
	    }
		
	}
}
