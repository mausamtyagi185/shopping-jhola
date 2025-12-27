package com.ivtr.sj.admin.dao;


import java.util.List;

import javax.servlet.ServletContext;

import org.apache.log4j.Logger;
import org.apache.struts2.ServletActionContext;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.ivtr.sj.admin.bean.Category;
import com.ivtr.sj.admin.bean.CategoryItem;
import com.ivtr.sj.admin.bean.SubCategory;

public class CategoryDao {
  
  Transaction tx=null;
  Session session=null;
  SessionFactory factory=null;
  
  static Logger log = Logger.getLogger(CategoryDao.class.getName());
  
//-----------------------Get All Category List-----------------------------
  
@SuppressWarnings("unchecked")
public List<Category> getAllCategory(List<Category> categoryList){
	  
		ServletContext context = ServletActionContext.getServletContext();
		session = (Session)context.getAttribute("sessionObject");
		
		    try {
		       
			        categoryList=session.createQuery("From Category").list();
			        
	        }
	        catch (Exception e) {
	           log.error("[getAllCategory] Exception:-  Unable to Get All Category List",e);
	           //e.printStackTrace(); 
	        }
	  
	  return categoryList;
  }

//-----------------------Get All Sub Category List-----------------------------

@SuppressWarnings("unchecked")
public List<SubCategory> getAllSubCategory(List<SubCategory> subCategoryList){
	  
		ServletContext context = ServletActionContext.getServletContext();
		session = (Session)context.getAttribute("sessionObject");
		
		    try {
		        
			        subCategoryList=session.createQuery("From SubCategory").list();
			        
	        }
	        catch (Exception e) {
	           log.error("[getAllSubCategory] Exception:-  Unable to Get All Sub Category List",e);
	           //e.printStackTrace(); 
	        }
	  
	  return subCategoryList;
}

//-----------------------Get All Category Item List-----------------------------

@SuppressWarnings("unchecked")
public List<CategoryItem> getAllCategoryItem(List<CategoryItem> categoryItemList){
	  
		ServletContext context = ServletActionContext.getServletContext();
		session = (Session)context.getAttribute("sessionObject");
		
		    try {
		        
			        categoryItemList=session.createQuery("From CategoryItem").list();
			       
	        }
	        catch (Exception e) {
	           log.error("[getAllCategoryItem] Exception:-  Unable to Get All Category Item List",e);
	           //e.printStackTrace(); 
	        }
	  
	  return categoryItemList;
}

//-----------------------Get All Sub Category List By Category-----------------------------

@SuppressWarnings("unchecked")
public List<SubCategory> getSubCategoryListByCategory(List<SubCategory> subCategoryList,int id){
	
	ServletContext context = ServletActionContext.getServletContext();
	session = (Session)context.getAttribute("sessionObject");
    
    try {
       
	    subCategoryList=session.createQuery("From SubCategory where category.id="+id).list();
	       
    }
    catch (Exception e) {
       log.error("[getSubCategoryListByCategory] Exception:-  Unable to Get All Sub Category List",e);
       //e.printStackTrace(); 
    }

   return subCategoryList;
}


//-----------------------Get All Category Item List By Sub Category-----------------------------

@SuppressWarnings("unchecked")
public List<CategoryItem> getCategoryItemListBySubCategory(List<CategoryItem> categoryItemList,int id){
	
	ServletContext context = ServletActionContext.getServletContext();
	session = (Session)context.getAttribute("sessionObject");
  
  try {
     
	   categoryItemList=session.createQuery("From CategoryItem where subCategory.id="+id).list();
	   
  }
  catch (Exception e) {
     log.error("[getCategoryItemListBySubCategory] Exception:-  Unable to Get All Category Item List",e);
     //e.printStackTrace(); 
  }

 return categoryItemList;
}

//-----------------------Save Or Update Category Item-----------------------------

public int saveOrUpdateCateoryItem(CategoryItem categoryItem,int result){
	
	ServletContext context = ServletActionContext.getServletContext();
	session = (Session)context.getAttribute("sessionObject");

try {
	
    tx=session.beginTransaction();
    
       SubCategory subCategory=(SubCategory)session.createQuery("From SubCategory where id="+categoryItem.getSubCategory().getId()).uniqueResult();
       categoryItem.setSubCategory(subCategory);
       if(categoryItem.getId()==0){
	     session.save(categoryItem);
	     result=1;
       }else{
    	   session.createQuery("update CategoryItem set categoryItemName='"+categoryItem.getCategoryItemName()+"' where id="+categoryItem.getId()).executeUpdate(); 
    	   result=2;
       }
       
       session.clear();
	   
	tx.commit();
	
	log.info("[saveOrUpdateCateoryItem] Exception:-  Category Item Updated Successfully");
}
catch (Exception e) {
	result=3; 
   log.error("[saveOrUpdateCateoryItem] Exception:-  Unable to Save Or Update Category Item",e);
   //e.printStackTrace(); 
}

return result;
}

//-----------------------Delete Category Item-----------------------------

public int deleteCateoryItem(CategoryItem categoryItem,int result){
	
	ServletContext context = ServletActionContext.getServletContext();
	session = (Session)context.getAttribute("sessionObject");

try {
	
    tx=session.beginTransaction();
  
	   session.createQuery("delete from CategoryItem where id="+categoryItem.getId()).executeUpdate();
	
	tx.commit();
	
	result=4; 
	
	log.info("[deleteCateoryItem] Exception:-  Category Item Deleted Successfully");
}
catch (Exception e) {
	result=5; 
 log.error("[deleteCateoryItem] Exception:-  Unable to Delete Category Item",e);
 //e.printStackTrace(); 
}

return result;
}

//-------------------------------------------------------------------------------------

}
