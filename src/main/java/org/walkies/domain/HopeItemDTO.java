package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class HopeItemDTO {
	
	private int hi_no;
	private String hi_name;
	private String hi_brand;
	private String hi_manufacturer;
	private String hi_year;
	private int hi_result;
	private Date hi_regdate;
	private Date hi_moddate;
	
	private String mb_id;
	private String mb_name;
	private String mb_nickname;
	private String mb_phone;

}