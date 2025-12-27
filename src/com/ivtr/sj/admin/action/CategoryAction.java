package com.ivtr.sj.admin.action;

import java.util.List;

import com.ivtr.sj.admin.bean.Category;
import com.ivtr.sj.admin.bean.CategoryItem;
import com.ivtr.sj.admin.bean.SubCategory;
import com.ivtr.sj.admin.dao.CategoryDao;
import com.opensymphony.xwork2.ActionSupport;

@SuppressWarnings("serial")
public class CategoryAction extends ActionSupport{
private int result;
private CategoryItem categoryItem;
private List<Category> categoryList;
private List<SubCategory> subCategoryList;
private List<CategoryItem> categoryItemList;
	
    public String getAllCategory(){
    	categoryList=new CategoryDao().getAllCategory(categoryList);
    	subCategoryList=new CategoryDao().getAllSubCategory(subCategoryList);
    	categoryItemList=new CategoryDao().getAllCategoryItem(categoryItemList);
    	return SUCCESS;
	}
	
    public String saveOrUpdateCateoryItem(){
    	
    	result=new CategoryDao().saveOrUpdateCateoryItem(categoryItem,result);
    	
    	return SUCCESS;
	} 
    
    public String deleteCateoryItem(){
    	result=new CategoryDao().deleteCateoryItem(categoryItem,result);
    	return SUCCESS;
	} 
    
	//-------------setters & getters-------------
    
    public int getResult() {
		return result;
	}

	public void setResult(int result) {
		this.result = result;
	}
	
    public CategoryItem getCategoryItem() {
		return categoryItem;
	}

	public void setCategoryItem(CategoryItem categoryItem) {
		this.categoryItem = categoryItem;
	}

	public List<Category> getCategoryList() {
		return categoryList;
	}
	
	public void setCategoryList(List<Category> categoryList) {
		this.categoryList = categoryList;
	}

	public List<SubCategory> getSubCategoryList() {
		return subCategoryList;
	}

	public void setSubCategoryList(List<SubCategory> subCategoryList) {
		this.subCategoryList = subCategoryList;
	}

	public List<CategoryItem> getCategoryItemList() {
		return categoryItemList;
	}

	public void setCategoryItemList(List<CategoryItem> categoryItemList) {
		this.categoryItemList = categoryItemList;
	}
	
	
}
