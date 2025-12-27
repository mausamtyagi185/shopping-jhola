package com.ivtr.sj.util;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.TimeZone;

public class ChangeDateFormat {
	public static String format(String oldFormat,String newFormat,String dateString ) throws ParseException {
		String newDateString;
		SimpleDateFormat sdf = new SimpleDateFormat(oldFormat);
		Date d = sdf.parse(dateString);
		sdf.setTimeZone(TimeZone.getTimeZone("Asia/Kolkata"));
		sdf.applyPattern(newFormat);
		newDateString = sdf.format(d);
		return newDateString;
	}
}
