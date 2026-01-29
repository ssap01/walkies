package org.walkies.admin;

import javax.inject.Inject;

import org.springframework.stereotype.Service;

@Service
public class AdminService {
	
	@Inject
	private AdminPersistence adminPersistence;
	
	
	public int getMemberCnt() throws Exception {
		return adminPersistence.getMemberCnt();
	}
	
	public int getGenderCnt(String gender) throws Exception {
		return adminPersistence.getGenderCnt(gender);
	}
	

}