package org.walkies.board;

import java.util.Date;

import lombok.Data;

@Data
public class ReplyVO {
	
	private int rno;
	private int bno;
	private String writer;
	private String content;
	private Date reg_date;

}