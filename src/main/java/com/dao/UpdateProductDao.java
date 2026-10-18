package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.ProductBean;

public class UpdateProductDao
{
	public int updateProduct(ProductBean pb)
	{
		int rowcount = 0;
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("update product set pprice = ?,pqt = ? where pcode = ?");
			pstmt.setString(1, pb.getP_price());
			pstmt.setString(2, pb.getP_qnty());
			pstmt.setString(3, pb.getP_code());

			rowcount = pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowcount;
	}

}
