package org.walkies.admin.staff;

import java.util.Date;

import lombok.Data;

@Data
public class AdminStaffVO {
	
	private String staff_id;
	private String staff_pw;
	private String staff_name;
	private String staff_gender;
	private String staff_part;
	private String staff_position;
	private String staff_mail;
	private String staff_phone;
	private int staff_approval; // 관리자 승인 여부(1:승인, 0:미승인)
	private Date staff_regdate; // 관리자 등록일
	private Date staff_moddate; // 관리자 수정일

}