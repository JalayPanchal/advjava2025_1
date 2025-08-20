package com.controller;

import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/DbdeleteServlet")
public class DbdeleteServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String productName = request.getParameter("productName");

        

        try {
           

            Connection conn = DbConnection.getConnection();

            PreparedStatement pstmt = conn.prepareStatement("DELETE FROM products WHERE productName = ?");
            pstmt.setString(1,productName);

           int record =  pstmt.executeUpdate();

           if(record == 0) {
        	   System.out.println("Somthing Went Wrong.");
           }else {
        	   System.out.println(record + " Record deleted successfully.");
           }
           
           response.sendRedirect("DBListServlet");


        } catch (Exception e) {
            e.printStackTrace();
        }
        
    }
}