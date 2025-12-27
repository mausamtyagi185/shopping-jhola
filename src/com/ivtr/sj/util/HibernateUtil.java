package com.ivtr.sj.util;


import org.hibernate.SessionFactory;
import org.hibernate.cfg.AnnotationConfiguration;

@SuppressWarnings("deprecation")
public class HibernateUtil {
	
	private static final SessionFactory SESSION_FACTORY = buildSessionFactory();  
	  
	private static SessionFactory buildSessionFactory() {  
	  try {  
	   // Create the SessionFactory from hibernate.cfg.xml  
	   return new AnnotationConfiguration().configure().buildSessionFactory();  
	  
	  } catch (Throwable ex) {  
	   System.err.println("Initial SessionFactory creation failed." + ex);  
	   throw new ExceptionInInitializerError(ex);  
	  }  
	 }  
	  
	 public static SessionFactory getSessionFactory() {  
	  return SESSION_FACTORY;  
	 }  
	 
}
