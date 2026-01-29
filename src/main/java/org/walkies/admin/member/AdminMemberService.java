package org.walkies.admin.member;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.MemberVO;

@Service
public class AdminMemberService {
	
	@Inject
	private AdminMemberPersistence adminMemberPersistence;
	
	
	// 회원 목록
	public List<MemberVO> getMemberList() throws Exception {
		return adminMemberPersistence.getMemberList();
	}
	
	// 비회원 목록
	public List<MemberVO> getNonMemberList() throws Exception {
		return adminMemberPersistence.getNonMemberList();
	}
	
	// 회원 복원
	public int restore(String mb_id) throws Exception {
		return adminMemberPersistence.restore(mb_id);
	}

}