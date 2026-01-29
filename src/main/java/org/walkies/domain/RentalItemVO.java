package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class RentalItemVO {
	
	private int ri_no;
	private int im_no;
	private String mb_id;
	private String ri_start_date;
	private String ri_end_date;
	private String ri_return_date;
	private Date ri_regdate;
	private Date ri_moddate;

}