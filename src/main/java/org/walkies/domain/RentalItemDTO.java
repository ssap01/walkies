package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class RentalItemDTO {
	
	private int ri_no;
	private String ri_start_date;
	private String ri_end_date;
	private String ri_return_date;
	private Date ri_regdate;
	private Date ri_moddate;
	
	private int im_no;
	private String im_name;
	private String im_brand;
	private String im_manufacturer;
	private String im_year;
	private int im_rental_price;
	private String im_type;
	private String im_thumbnail;
	private String im_model_no;
	private String im_serial_no;
	private int im_rental_able;
	
	private String mb_id;
	private String mb_name;
	private String mb_nickname;
	private String mb_gender;
	private String mb_mail;
	private String mb_phone;
	private String mb_zipcode;
	private String mb_addr;

}