package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class ItemVO {

	private int im_no;
	private String staff_id;
	private String im_name;
	private String im_brand;
	private String im_manufacturer;
	private String im_year;
	private int im_rental_price;
	private String im_type;
	private String im_thumbnail;
	private String im_content;
	private String im_model_no;
	private String im_serial_no;
	private int im_rental_able;
	private Date im_regdate;
	private Date im_moddate;
	
}