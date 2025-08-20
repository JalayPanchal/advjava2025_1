package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/SearchProServlet")
public class SearchProServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException ,IOException {
		
		String productName = request.getParameter("productName");
		
		
		try {
			
			
			Connection c = DbConnection.getConnection();
			
			PreparedStatement pstmt = c.prepareStatement("select * from products where productName like ?");
			pstmt.setString(1,"%"+productName+"%");
			
			ResultSet rs = pstmt.executeQuery();
			
			request.setAttribute("rs", rs);
			
			RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
			rd.forward(request, response);
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}
	
}

