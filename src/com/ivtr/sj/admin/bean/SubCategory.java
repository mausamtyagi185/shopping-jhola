package com.ivtr.sj.admin.bean;

import java.util.Set;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;
@Entity
@Table(name="sub_category")
public class SubCategory {
@Id
@GeneratedValue
@Column(name="id")
private int id;

@Column(name="sub_category_name",length=45,unique=true,nullable=false)
private String subCategoryName;

@ManyToOne(cascade = CascadeType.ALL)
@JoinColumn(name="category_id", referencedColumnName="id")
private Category category;

@OneToMany(mappedBy="subCategory")//name of reference variable in mapped class
private Set<CategoryItem> categoryItem;

public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public String getSubCategoryName() {
	return subCategoryName;
}

public void setSubCategoryName(String subCategoryName) {
	this.subCategoryName = subCategoryName;
}

public Category getCategory() {
	return category;
}

public void setCategory(Category category) {
	this.category = category;
}

public Set<CategoryItem> getCategoryItem() {
	return categoryItem;
}

public void setCategoryItem(Set<CategoryItem> categoryItem) {
	this.categoryItem = categoryItem;
}


}
