package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.ProductBean;

public class BuyProductDao
{
	public ProductBean buyProduct(String pcode)
	{
		ProductBean pb = null;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("select * from product where pcode = ?");
			pstmt.setString(1, pcode);
			ResultSet rs = pstmt.executeQuery();
			while(rs.next())
			{
				pb = new ProductBean();
				pb.setP_code(rs.getString(1));
				pb.setP_name(rs.getString(2));
				pb.setP_comp(rs.getString(3));
				pb.setP_price(rs.getString(4));
				pb.setP_qnty(rs.getString(5));

			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return pb;
	}

}
