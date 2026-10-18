package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.CustomerBean;
import com.dao.CustomerRegisterDao;

@SuppressWarnings("serial")
@WebServlet("/custreg")
public class CustomerRegsitrationServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		CustomerBean cb = new CustomerBean();
		cb.setC_name(req.getParameter("cname"));
		cb.setC_pass(req.getParameter("cpass"));
		cb.setC_fname(req.getParameter("cfname"));
		cb.setC_lname(req.getParameter("clname"));
		cb.setC_address(req.getParameter("cadd"));
		cb.setC_mailId(req.getParameter("cmail"));
		cb.setC_mobile(req.getParameter("cmobile"));
		int rowcount = new CustomerRegisterDao().addCustomer(cb);
		if(rowcount>0)
		{
			req.setAttribute("msg", "Registration Successfull!");
			req.getRequestDispatcher("CustomerRegister.jsp").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "Registration Not Successfull!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
	}

}
