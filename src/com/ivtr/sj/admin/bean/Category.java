package com.ivtr.sj.admin.bean;

import java.util.Set;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name="category_detail")
public class Category {
	
@Id
@GeneratedValue
@Column(name="id")
private int id;

@Column(name="category_name",length=45,unique=true,nullable=false)
private String categoryName;

@OneToMany(mappedBy="category")//name of reference variable in mapped class
private Set<SubCategory> subCategory;


public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public String getCategoryName() {
	return categoryName;
}

public void setCategoryName(String categoryName) {
	this.categoryName = categoryName;
}

public Set<SubCategory> getSubCategory() {
	return subCategory;
}

public void setSubCategory(Set<SubCategory> subCategory) {
	this.subCategory = subCategory;
}

}
