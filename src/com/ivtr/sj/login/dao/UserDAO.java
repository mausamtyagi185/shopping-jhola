package com.ivtr.sj.login.dao;

import java.util.List;

import javax.servlet.ServletContext;

import org.apache.log4j.Logger;
import org.apache.struts2.ServletActionContext;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.ivtr.sj.login.bean.User;
import com.ivtr.sj.util.HibernateUtil;

public class UserDAO {
	static Logger log=Logger.getLogger(UserDAO.class.getName());
	SessionFactory factory=HibernateUtil.getSessionFactory();	
	Session session=null;
	Transaction tx = null;
	
	public int registerUser(User register){
		int i=0;	
		
		ServletContext context = ServletActionContext.getServletContext();
		session = (Session)context.getAttribute("sessionObject");
	    
		session=factory.openSession();
		
		try{
			
			tx=session.beginTransaction();
			i=(Integer) session.save(register);
			//System.out.println("##########-----"+i);
			tx.commit();
			
			log.info("[registerUser] User Registered Successfully.");
			
		}catch (Exception e) {
			log.error("[registerUser] Exception:- Unable to register user",e);
			//e.printStackTrace();
			tx.rollback();
		}
		
		return i;
	}
	
	@SuppressWarnings("rawtypes")
	public User loginUser(User user){
		
		session=factory.openSession();
		
		try{
			
			tx=session.beginTransaction();
			List list=session.createQuery("From User where userEmail='"+user.getUserEmail()+"' and userPass='"+user.getUserPass()+"'").list();
			if(list.size()==1){
				user=(User)list.get(0);
			}else{
				user=null;
			}
			tx.commit();
			
			log.info("[registerUser] User Registered Successfully.");
			
		}catch (Exception e) {
			log.error("[registerUser] Exception:- Unable to register user",e);
			//e.printStackTrace();
			tx.rollback();
		}		
		return user;
	}
	
	@SuppressWarnings("rawtypes")
	public int getAccountDetails(String userEmail, String password){
		int i=0;		
		
		session=factory.openSession();
		
		try{
			
			tx=session.beginTransaction();
			List list=session.createQuery("From User where userEmail='"+userEmail+"' and userPass='"+password+"'").list();
			if(list.size()>0){
				i=1;
			}
			tx.commit();
			
			log.info("[registerUser] User Registered Successfully.");
			
		}catch (Exception e) {
			log.error("[registerUser] Exception:- Unable to register user",e);
			//e.printStackTrace();
			tx.rollback();
		}		
		return i;
	}
}
