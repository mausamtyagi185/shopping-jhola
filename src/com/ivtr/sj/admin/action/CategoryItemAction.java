package com.ivtr.sj.admin.action;

import java.util.List;

import com.ivtr.sj.admin.bean.CategoryItem;
import com.ivtr.sj.admin.dao.CategoryDao;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class CategoryItemAction extends ActionSupport{
private int id;	
private List<CategoryItem> categoryItemList;

public String retreiveCategoryItemListBySubCategory(){
	
	categoryItemList=new CategoryDao().getCategoryItemListBySubCategory(categoryItemList,id);
	
	return SUCCESS;
}

//---------------------------setter & getter----------------------------

public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public List<CategoryItem> getCategoryItemList() {
	return categoryItemList;
}

public void setCategoryItemList(List<CategoryItem> categoryItemList) {
	this.categoryItemList = categoryItemList;
}


}
