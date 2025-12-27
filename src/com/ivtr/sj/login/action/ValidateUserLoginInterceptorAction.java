package com.ivtr.sj.login.action;

import java.util.Map;

import com.ivtr.sj.login.bean.User;
import com.opensymphony.xwork2.ActionInvocation;
import com.opensymphony.xwork2.interceptor.AbstractInterceptor;

@SuppressWarnings("serial")
public class ValidateUserLoginInterceptorAction extends AbstractInterceptor{

	@Override
	public String intercept(ActionInvocation invocation) throws Exception{
		
		Map<String, Object> session= invocation.getInvocationContext().getSession();		
		User user=(User) session.get("user");
		if(user==null){
			return "loginFail";
		}else{
			return invocation.invoke();
		}
	}
}
