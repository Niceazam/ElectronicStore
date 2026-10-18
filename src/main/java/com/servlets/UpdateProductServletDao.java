package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.UpdateCustomerProductDao;

@SuppressWarnings("serial")
@WebServlet("/buyP")
public class UpdateProductServletDao extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		HttpSession session = req.getSession(false);
		if(session==null)
		{
			System.out.println("Session Expired!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else
		{
			String pcode = req.getParameter("pcode");
			String pqnty = req.getParameter("pqnty");
			String rqnty = req.getParameter("rqnty");
			System.out.println(pcode+"   "+pqnty+"   "+rqnty);
			ProductBean pb = new ProductBean();
			pb.setP_code(pcode);
			pb.setP_qnty(pqnty);
			int totalBill = Integer.parseInt(rqnty)*Integer.parseInt(req.getParameter("price"));
			int rowcount = new UpdateCustomerProductDao().updateCP(pb, rqnty);
			if(rowcount>0)
			{
				req.setAttribute("data", "Your Order placed successfully!!");
				req.setAttribute("total", totalBill);
				req.getRequestDispatcher("OrderConfirm.jsp").forward(req, res);
			}
		}
	}

}
