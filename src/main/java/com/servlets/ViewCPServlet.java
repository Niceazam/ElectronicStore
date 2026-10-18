 package com.servlets;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.ViewCPDao;

@SuppressWarnings("serial")
@WebServlet("/viewP")
public class ViewCPServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		HttpSession session = req.getSession(false);
		if(session==null)
		{
			System.out.println("Session Expired!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else
		{
		ArrayList<ProductBean> al = new ViewCPDao().viewProduct();
		session.setAttribute("custlist", al);
		req.getRequestDispatcher("ViewCProduct.jsp").forward(req, res);
		}
	}
}
