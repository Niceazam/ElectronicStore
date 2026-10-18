package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.AdminBean;

public class AdminLoginDao
{
	public AdminBean details(String uname, String pass)
	{
		AdminBean ab = null;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("select * from admin where ADMINNAME =? and  ADMINPASSWORD=?");
			pstmt.setString(1, uname);
			pstmt.setString(2, pass);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next())
			{
				ab = new AdminBean();
				//System.out.println("Record Found");
				ab.setU_Name(rs.getString(1));
				ab.setU_Pass(rs.getString(2));
				ab.setU_Fname(rs.getString(3));
				ab.setU_Lname(rs.getString(4));
				ab.setU_Address(rs.getString(5));
				ab.setU_MailId(rs.getString(6));
				ab.setU_Phone(rs.getString(7));

			}
//			else
//			{
//				System.out.println("Record not Found");
//			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return ab;
	}

}
