package com.util;

import java.sql.Connection;

import java.sql.DriverManager;

public class DbConnection {
	
	
	public static Connection getConnection(){

		System.out.println("hi.......");
		
		//DbConnection open
		
		
			
			String driverName = "com.mysql.cj.jdbc.Driver";
			String dbUrl = "jdbc:mysql://localhost:3306/hmtavengers";
			String userName = "root";
			String password = "root";
			
			
			try {
			
				//step 1 load driver into memory
				
				Class.forName(driverName);
				
				//step 2
				
				Connection c = DriverManager.getConnection(dbUrl,userName,password);
				return c;
			
			
			}catch(Exception e)
			{
				e.printStackTrace();
			}
			return null;
		}
}