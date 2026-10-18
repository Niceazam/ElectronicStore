package com.servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.UpdateProductDao;

@SuppressWarnings("serial")
@WebServlet("/upd")
public class UpdateProductServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		HttpSession session = req.getSession(false);
		if(session==null)
		{
			System.out.println("Session Expired!!");
			req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
		}
		else
		{
			String pcode = req.getParameter("pcode");
			@SuppressWarnings("unchecked")
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("prolist");
			ProductBean pb = null;
			Iterator<ProductBean> i = al.iterator();
			while(i.hasNext())
			{
				pb = i.next();
				if(pcode.equals(pb.getP_code()))
				{
					break;
				}
			}
			pb.setP_price(req.getParameter("price"));
			pb.setP_qnty(req.getParameter("pqnty"));
			UpdateProductDao obj = new UpdateProductDao();
			int rowcount = obj.updateProduct(pb);
			if(rowcount>0)
			{
				req.setAttribute("msg", "Products Updated");
				req.getRequestDispatcher("UpdateProduct.jsp").forward(req, res);
			}
		}
	}

}
