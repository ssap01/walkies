package org.walkies.reply.item;

import java.util.Date;

import lombok.Data;

@Data
public class ReplyItemVO {
	
	private int re_no;
	private int im_no;
	private String re_writer;
	private String re_content;
	private Date re_regdate;

}