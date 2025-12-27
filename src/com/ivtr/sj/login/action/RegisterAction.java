package com.ivtr.sj.login.action;

import com.ivtr.sj.login.bean.User;
import com.ivtr.sj.login.dao.UserDAO;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class RegisterAction extends ActionSupport{
	private int result;
	private User user;
	
	public String execute(){
		//System.out.println("name : "+user.getUserName());
		//System.out.println("email : "+user.getUserEmail());
		//System.out.println("password : "+user.getUserPass());
		
		result=new UserDAO().registerUser(user);
		if(result==0){
			return ERROR;
		}
		
		return SUCCESS;
	}

	//=============getters and settes=============//
	
	
	public int getResult() {
		return result;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public void setResult(int result) {
		this.result = result;
	}

}