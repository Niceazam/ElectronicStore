package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CustomerLoginDao;

@SuppressWarnings("serial")
@WebServlet("/custlog")
public class CutomerLoginServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		CustomerLoginDao obj = new CustomerLoginDao();
		CustomerBean cb = obj.customerLogin(req.getParameter("cname"), req.getParameter("cpass"));

		if(cb == null)
        {
//			  req.setAttribute("msg", "Invalid Login Credentials");
//            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
//            HttpSession session = req.getSession();
//            session.setAttribute("custbean", cb);
            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
        }
        else
        {
            HttpSession session = req.getSession();
            session.setAttribute("custbean", cb);
            req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
        }
	}
}
