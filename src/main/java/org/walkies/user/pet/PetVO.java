package org.walkies.user.pet;

import java.util.Date;

import lombok.Data;

@Data
public class PetVO {

	private int pet_no;
	private String mb_id;
	private String pet_name;
	private String pet_breed;
	private String pet_birth;
	private String pet_weight;
	private String pet_gender;
	private Date pet_regdate;
	private Date pet_moddate;

}
