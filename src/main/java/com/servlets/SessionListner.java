package com.servlets;

import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionAttributeListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

@WebListener
public class SessionListner implements HttpSessionListener,HttpSessionAttributeListener
{
	@Override
	public void sessionCreated(HttpSessionEvent hse)
	{
		System.out.println("Session object created");
		System.out.println("Application deployed into : "+hse.getSession());
	}
	@Override
	public void sessionDestroyed(HttpSessionEvent hse)
	{
		System.out.println("session object desdtroyed");
	}
	@Override
	public void attributeAdded(HttpSessionBindingEvent hsbe)
	{
		System.out.println("Attribute added on session object");
		System.out.println("Attribute name : "+hsbe.getName());
		System.out.println("Attribute value : "+hsbe.getValue());
	}
	@Override
	public void attributeRemoved(HttpSessionBindingEvent hsbe)
	{
		System.out.println("Attribute removed from session object");
	}
}
