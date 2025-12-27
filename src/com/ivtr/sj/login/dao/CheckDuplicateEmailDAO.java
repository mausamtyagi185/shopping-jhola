package com.ivtr.sj.login.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.ivtr.sj.login.bean.User;
import com.ivtr.sj.util.HibernateUtil;


public class CheckDuplicateEmailDAO {
	SessionFactory sessionFactory=null;
	Session session=null;
	Transaction tx=null;
	
	public int checkDuplicateEmail(User user){
		
		int i=0;
		
		sessionFactory=HibernateUtil.getSessionFactory();
		session=sessionFactory.openSession();
		
		try{
			tx=session.beginTransaction();
			
			i=session.createQuery("from User where userEmail='"+user.getUserEmail()+"'").list().size();
			
			tx.commit();
		}catch (Exception e) {
			e.printStackTrace();
		}finally{
			try{
				if(session!=null)session.close();
				if(sessionFactory!=null)sessionFactory.close();
			}catch (Exception e) {
				e.printStackTrace();
			}
		}
		return i; 
	}
}
