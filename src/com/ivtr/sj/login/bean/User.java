package com.ivtr.sj.login.bean;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name="users")
public class User {
	
	@Id
	@GeneratedValue
	@Column(name="id")
	private int id;
	
	@Column(name="user_name",nullable=false, length=50)
	private String userName;
	
	@Column(name="user_email",nullable=false, length=50)
	private String userEmail;
	
	@Column(name="user_pass",nullable=false, length=20)
	private String userPass;
	
	@Column(name="phone_no", length=15)
	private String phoneNo;
	
	@Column(name="gender")
	private char gender;
	
	@Column(name="dob",length=10)
	private String dob;
	
	@Column(name="user_type")
	private int userType;
	
	@OneToMany(mappedBy="user", cascade=CascadeType.ALL)
	private List<UserDetails> address=new ArrayList<UserDetails>();
	
	//===================getters and setters=================//
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getUserName() {
		return userName;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public String getUserEmail() {
		return userEmail;
	}

	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}

	public String getUserPass() {
		return userPass;
	}

	public void setUserPass(String userPass) {
		this.userPass = userPass;
	}

	public String getPhoneNo() {
		return phoneNo;
	}

	public void setPhoneNo(String phoneNo) {
		this.phoneNo = phoneNo;
	}

	public char getGender() {
		return gender;
	}

	public void setGender(char gender) {
		this.gender = gender;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public List<UserDetails> getAddress() {
		return address;
	}

	public void setAddress(List<UserDetails> address) {
		this.address = address;
	}

	public int getUserType() {
		return userType;
	}

	public void setUserType(int userType) {
		this.userType = userType;
	}
	
}
