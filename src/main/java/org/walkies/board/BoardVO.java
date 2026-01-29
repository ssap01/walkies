package org.walkies.board;

import java.util.Date;
import java.util.List;

import lombok.Data;

@Data
public class BoardVO {
	
	private int bno;
	private String writer;
	private String title;
	private String content;
	private int viewCnt;
	private int replyCnt;
	private Date reg_date;
	private Date mod_date;

}