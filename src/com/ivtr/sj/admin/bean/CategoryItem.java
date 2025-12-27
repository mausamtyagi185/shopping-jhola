package com.ivtr.sj.admin.bean;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name="category_item")
public class CategoryItem {
@Id
@GeneratedValue
@Column(name="id")
private int id;

@Column(name="category_item_name",length=45,unique=true,nullable=false)
private String categoryItemName;

@ManyToOne(cascade = CascadeType.ALL)
@JoinColumn(name="sub_category_id", referencedColumnName="id")
private SubCategory subCategory;

public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public String getCategoryItemName() {
	return categoryItemName;
}

public void setCategoryItemName(String categoryItemName) {
	this.categoryItemName = categoryItemName;
}

public SubCategory getSubCategory() {
	return subCategory;
}

public void setSubCategory(SubCategory subCategory) {
	this.subCategory = subCategory;
}


}
