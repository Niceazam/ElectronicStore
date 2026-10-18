package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.bean.ProductBean;

public class ViewProductDao
{
	ArrayList<ProductBean> al = new ArrayList<>();
	public ArrayList<ProductBean> retrieveProduct()
	{
		try
		{
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("select * from product");
			ResultSet rs = pstmt.executeQuery();
			while(rs.next())
			{
				ProductBean bean = new ProductBean();
				bean.setP_code(rs.getString(1));
				bean.setP_name(rs.getString(2));
				bean.setP_comp(rs.getString(3));
				bean.setP_price(rs.getString(4));
				bean.setP_qnty(rs.getString(5));
				al.add(bean);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return al;
	}

}
