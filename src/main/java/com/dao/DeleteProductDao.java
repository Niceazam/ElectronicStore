package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;


public class DeleteProductDao
{
	public int deleteProduct(String pcode)
	{
		int rowcount = 0;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("delete from product where pcode = ?");
			pstmt.setString(1, pcode);
			rowcount = pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowcount;
	}

}
