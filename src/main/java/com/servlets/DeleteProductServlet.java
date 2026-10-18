package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DeleteProductDao;

@SuppressWarnings("serial")
@WebServlet("/delete")
public class DeleteProductServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
	{
		HttpSession session = req.getSession(false);
		if(session==null)
		{
			System.out.println("Session Expired!!");
			req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
		}
		else
		{
			DeleteProductDao obj = new DeleteProductDao();
			int rowcount = obj.deleteProduct(req.getParameter("pcode"));
			if(rowcount>0)
			{
				req.setAttribute("msg", "Product Deleted!!");
				req.getRequestDispatcher("DeleteProduct.jsp").forward(req, res);
			}
			else
			{
				req.setAttribute("msg", "Invalid Pcode!!");
				req.getRequestDispatcher("DeleteProduct.jsp").forward(req, res);
			}

		}
	}

}
