package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.CustomerBean;

public class CustomerRegisterDao
{
	public int addCustomer(CustomerBean cb)
	{
		int rowcount = 0;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			pstmt.setString(1, cb.getC_name());
			pstmt.setString(2, cb.getC_pass());
			pstmt.setString(3, cb.getC_fname());
			pstmt.setString(4, cb.getC_lname());
			pstmt.setString(5, cb.getC_address());
			pstmt.setString(6, cb.getC_mailId());
			pstmt.setString(7, cb.getC_mobile());

			rowcount = pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowcount;
	}

}
