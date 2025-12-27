package com.ivtr.sj.login.action;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;

import org.apache.struts2.interceptor.ServletRequestAware;

import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class GetSavedUserInfoAction extends ActionSupport implements ServletRequestAware {
   
	private HttpServletRequest servletRequest;
	private String userId;
	private String password;

	public String execute() {
		
		 // Get User Id and Password from cookie
		for(Cookie i : servletRequest.getCookies()){System.out.println(i.getName()+"==========");
	      if (i.getName().equals("userId"))
	    	  userId=i.getValue();System.out.println(userId);
	      }
	    for(Cookie p : servletRequest.getCookies()){System.out.println(p.getName()+"==========");
	      if (p.getName().equals("password"))
	    	  password=p.getValue();System.out.println(password);
	      }
	      
	  return "success";
	      
	}
	
	
    //==================getter and setters===========================
      
	public String getUserId() {
	return userId;
	}
	
	public void setUserId(String userId) {
		this.userId = userId;
	}
	
	public String getPassword() {
		return password;
	}
	
	public void setPassword(String password) {
		this.password = password;
	}
	
	@Override
	public void setServletRequest(HttpServletRequest servletRequest) {
		this.servletRequest = servletRequest;
		
	}
	
	
}
