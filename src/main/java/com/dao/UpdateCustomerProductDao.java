package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.ProductBean;

public class UpdateCustomerProductDao
{
	public int updateCP(ProductBean pb,String rqnty)
	{
		int rowcount = 0;
		System.out.println(pb.getP_qnty()+"    "+rqnty);
		try
		{
			Connection con = DBConnect.getCon();
			int stock = Integer.parseInt(pb.getP_qnty()) - Integer.parseInt(rqnty);
			System.out.println(stock+"   "+pb.getP_qnty()+"   "+Integer.parseInt(rqnty));
			String act_qnty = String.valueOf(stock);

			System.out.println(act_qnty);
			PreparedStatement pstmt = con.prepareStatement("update product set pqt = ? where pcode = ?");
			pstmt.setString(1, act_qnty);
			pstmt.setString(2, pb.getP_code());
			rowcount = pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowcount;
	}

}
