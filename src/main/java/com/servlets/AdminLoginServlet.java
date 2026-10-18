package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.AdminBean;
import com.dao.AdminLoginDao;

@SuppressWarnings("serial")
@WebServlet("/adminlog")
public class AdminLoginServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
    {
        AdminLoginDao dao = new AdminLoginDao();
        AdminBean ab = dao.details(req.getParameter("uname"), req.getParameter("upass"));

        if(ab != null)
        {
            HttpSession session = req.getSession();
            session.setAttribute("adminbean", ab);
            req.getRequestDispatcher("AdminHome.jsp").forward(req, res);
        }
        else
        {
            req.setAttribute("msg", "Invalid Login Credentials");
            req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
        }
    }
}
