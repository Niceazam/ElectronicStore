package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.AddProductDao;

@SuppressWarnings("serial")
@WebServlet("/aps")
public class AddProductServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		try
		{
			HttpSession session = req.getSession(false);
			if(session==null)
			{
				System.out.println("Session Expired");
				req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
			}
			else
			{
				ProductBean pb = new ProductBean();
				pb.setP_code(req.getParameter("pcode"));
				pb.setP_name(req.getParameter("pname"));
				pb.setP_comp(req.getParameter("pcomp"));
				pb.setP_price(req.getParameter("price"));
				pb.setP_qnty(req.getParameter("pqnty"));


				AddProductDao obj = new AddProductDao();
				int rowcount = obj.insertProduct(pb);
				if(rowcount>0)
				{
					req.setAttribute("msg","Product Added Successfully");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
				}
				else
				{
					req.setAttribute("msg","Product Not Added!!!!");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
				}
			}
		}
		catch(Exception e)
		{
			req.setAttribute("msg", "Duplicate id's not allowed");
			req.getRequestDispatcher("Error.jsp").forward(req, res);
		}
	}
}
