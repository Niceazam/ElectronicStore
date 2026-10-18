package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.CustomerBean;

public class CustomerLoginDao
{
	public CustomerBean customerLogin(String cname,String cpass)
	{
		CustomerBean cb = null;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("select * from customer where uname = ? and upass = ?");
			pstmt.setString(1, cname);
			pstmt.setString(2, cpass);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next())
			{
				cb = new CustomerBean();
				cb.setC_name(rs.getString(1));
				cb.setC_pass(rs.getString(2));
				cb.setC_fname(rs.getString(3));
				cb.setC_lname(rs.getString(4));
				cb.setC_address(rs.getString(5));
				cb.setC_mailId(rs.getString(6));
				cb.setC_mobile(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return cb;

	}

}
