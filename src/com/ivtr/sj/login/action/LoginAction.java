package com.ivtr.sj.login.action;

import java.util.Map;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletResponse;

import org.apache.struts2.interceptor.ServletResponseAware;
import org.apache.struts2.interceptor.SessionAware;

import com.ivtr.sj.login.bean.User;
import com.ivtr.sj.login.dao.UserDAO;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class LoginAction extends ActionSupport implements SessionAware,ServletResponseAware{

	private HttpServletResponse servletResponse;
	private Map<String, Object> session;
	private User user;
	private boolean rememberMe;
	private String AccessTime;
	private String result=null;
	
	public String execute(){
		
		System.out.println("UserEmail : "+user.getUserEmail());
		System.out.println("Password : "+user.getUserPass());
		
		user=new UserDAO().loginUser(user);
		if(user==null){
			return "loginFail";
		}else{
			session.put("user", user);
			
			if(rememberMe==true){				
				// Set User Id and password in cookie
			    Cookie userIdInfo = new Cookie("userId", user.getUserEmail());System.out.println(user.getUserEmail());
			    userIdInfo.setMaxAge(60*60*24*365); // Set cookie for a year
			    servletResponse.addCookie(userIdInfo);
			    
			    Cookie userPassInfo = new Cookie("password", user.getUserPass());System.out.println(user.getUserPass());
			    userPassInfo.setMaxAge(60*60*24*365); // Set cookie for a year
			    servletResponse.addCookie(userPassInfo);
				
			}
			
			if(user.getUserType()==0){
				return "user";
	        }else if(user.getUserType()==1){
	        	return "seller";
	        }else if(user.getUserType()==2){
	        	return "admin";
	        }else{
	        	return "loginFail";
	        }
		}
	}
	
	public String logout(){
	    session.remove("user");
		return SUCCESS;		
	}	

	//setters and getters
	
	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	@Override
	public void setServletResponse(HttpServletResponse servletResponse) {
		this.servletResponse = servletResponse;
		
	}

	@Override
	public void setSession(Map<String, Object> session) {
		this.session = session;
		
	}

	public boolean isRememberMe() {
		return rememberMe;
	}

	public void setRememberMe(boolean rememberMe) {
		this.rememberMe = rememberMe;
	}

	public String getAccessTime() {
		return AccessTime;
	}

	public void setAccessTime(String accessTime) {
		AccessTime = accessTime;
	}

	public String getResult() {
		return result;
	}

	public void setResult(String result) {
		this.result = result;
	}

	public HttpServletResponse getServletResponse() {
		return servletResponse;
	}

	public Map<String, Object> getSession() {
		return session;
	}
	
}