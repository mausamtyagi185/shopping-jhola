package com.ivtr.sj.util;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

import org.hibernate.Session;
import org.hibernate.cfg.AnnotationConfiguration;

@SuppressWarnings("deprecation")
public class InitiateServletContextListener implements ServletContextListener {


	@Override
	public void contextInitialized(ServletContextEvent event) {
		ServletContext context = event.getServletContext();
		System.setProperty("rootPath", context.getRealPath("/"));
		Session session=new AnnotationConfiguration().configure().buildSessionFactory().openSession();
		context.setAttribute("sessionObject", session);
	}
	
	@Override
	public void contextDestroyed(ServletContextEvent event) {
		ServletContext context = event.getServletContext();
		Session session=(Session)context.getAttribute("sessionObject");
		session.close();
	}


}
