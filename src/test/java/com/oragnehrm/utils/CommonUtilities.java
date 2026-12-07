package com.oragnehrm.utils;

import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Properties;

public class CommonUtilities {
	
	//to read from property file we are write a method
	public String getProperty(String key)
	{
		
		FileInputStream fis=null;
		try {
			fis=new FileInputStream("src\\test\\resources\\properties\\application.properties");
		} catch (FileNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		Properties prop=new Properties();
		
		try {
			prop.load(fis);
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		};
		
		String value=prop.getProperty(key);
		return value;
		
	}

}
