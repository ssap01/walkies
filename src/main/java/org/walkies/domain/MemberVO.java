package org.walkies.domain;

import java.util.Date;

import lombok.Data;

@Data
public class MemberVO {
	
	private String mb_id;
	private String mb_pw;
	private String mb_name;
	private String mb_nickname;
	private String mb_gender;
	private String mb_mail;
	private String mb_phone;
	private String mb_zipcode;
	private String mb_addr;
	private int mb_state;
	private Date mb_regdate;
	private Date mb_moddate;

}