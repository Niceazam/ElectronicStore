package com.servlets;

import javax.servlet.ServletRequestAttributeEvent;
import javax.servlet.ServletRequestAttributeListener;
import javax.servlet.ServletRequestEvent;
import javax.servlet.ServletRequestListener;
//import javax.servlet.annotation.WebListener;

//@WebListener
public class RequestListener implements ServletRequestListener,ServletRequestAttributeListener
{

	@Override
	public void requestInitialized(ServletRequestEvent sre)
	{
		System.out.println("Request Object Created");
		System.out.println("Application deployed into : "+sre.getServletRequest().getServerName());
	}
	@Override
	public void requestDestroyed(ServletRequestEvent sre)
	{
		System.out.println("Request Object destroyed");
	}
	@Override
	public void attributeAdded(ServletRequestAttributeEvent srae)
	{
		System.out.println("Attribute added on servletrequest Object");
		System.out.println("Attribute name: "+srae.getName());
		System.out.println("Attribute value: "+srae.getValue());
	}
	@Override
	public void attributeRemoved(ServletRequestAttributeEvent srae)
	{
		System.out.println("Attribute removed from servletrequest Object");
		System.out.println("Attribute name: "+srae.getName());
	}

}
