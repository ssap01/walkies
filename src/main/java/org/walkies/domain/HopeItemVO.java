package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class HopeItemVO {
	
	private int hi_no;
	private String mb_id;
	private String hi_name;
	private String hi_brand;
	private String hi_manufacturer;
	private String hi_year;
	private int hi_result;
	private Date hi_regdate;
	private Date hi_moddate;

}