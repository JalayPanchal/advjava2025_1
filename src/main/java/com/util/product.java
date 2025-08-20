package com.util;

import java.util.Scanner;

public class product {
	
	public static void main (String [] args)
	{
		 Scanner sc = new Scanner(System.in);


	        System.out.print("Enter price: ");
	        double price = sc.nextDouble();


	        System.out.print("Enter GST %: ");
	        double gst = sc.nextDouble();	
	        
	        
	        double finalprice =price + ( price * gst / 100);
	  

	       
	        System.out.println("Final price with GST :=" + finalprice);

	        sc.close();
	}

}