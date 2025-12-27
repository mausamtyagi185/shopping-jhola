package com.ivtr.sj.login.action;

import com.ivtr.sj.login.bean.User;
import com.ivtr.sj.login.dao.CheckDuplicateEmailDAO;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class CheckDuplicateEmail extends ActionSupport{
	
	private User user;
	private int result;
	
	public String execute(){
		System.out.println("1");
		result=new CheckDuplicateEmailDAO().checkDuplicateEmail(user);
		System.out.println("Result : "+result);
		
		return "success";
	}
	
	//getters and setters
	
	public User getUser() {
		return user;
	}
	public void setUser(User user) {
		this.user = user;
	}

	public int getResult() {
		return result;
	}

	public void setResult(int result) {
		this.result = result;
	}
	
}
