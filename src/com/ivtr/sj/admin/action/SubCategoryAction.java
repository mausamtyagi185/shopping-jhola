package com.ivtr.sj.admin.action;

import java.util.List;

import com.ivtr.sj.admin.bean.SubCategory;
import com.ivtr.sj.admin.dao.CategoryDao;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class SubCategoryAction  extends ActionSupport{
private int id;	
private List<SubCategory> subCategoryList;
	
	public String retreiveSubCategoryListByCategory(){
    	subCategoryList=new CategoryDao().getSubCategoryListByCategory(subCategoryList,id);
    	return SUCCESS;
	}
	
//---------------------------setter & getter----------------------------

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}
	
	public List<SubCategory> getSubCategoryList() {
		return subCategoryList;
	}
	
	public void setSubCategoryList(List<SubCategory> subCategoryList) {
		this.subCategoryList = subCategoryList;
	}

	
}
