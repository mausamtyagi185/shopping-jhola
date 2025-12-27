package com.ivtr.sj.util;

public class Test {
	
	public static void main(String[] args) {
		System.out.println("a : "+a);
	}
	
	static {
		//System.out.println("ggg"+a);
		m1();
		//System.out.println("ggg"+a);
	}
	
	static void m1(){
		System.out.println("hi : "+a);
	}
	
	static int a=10;
}
