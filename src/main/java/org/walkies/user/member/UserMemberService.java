package org.walkies.user.member;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.AddressDTO;
import org.walkies.domain.MemberVO;

@Service
public class UserMemberService {
	
	@Inject
	private UserMemberPersistence userMemberPersistence;	
	
	
	// 아이디 중복 확인
	public MemberVO idCheck(String mb_id) throws Exception {
		return userMemberPersistence.idCheck(mb_id);
	}
	
	// 닉네임 중복 확인
	public MemberVO nickCheck(String mb_nickname) throws Exception {
		return userMemberPersistence.nickCheck(mb_nickname);
	}
	
	// 우편 번호 찾기
	public List<AddressDTO> getZipcode(AddressDTO addressDTO) throws Exception {
		return userMemberPersistence.getZipcode(addressDTO);
	}
	
	// 회원 가입
	public int register(MemberVO memberVO) throws Exception {
		return userMemberPersistence.register(memberVO);
	}
	
	// 회원 조회
	public MemberVO getMemberOne(String mb_id) throws Exception {
		return userMemberPersistence.getMemberOne(mb_id);
	}
	
	// 회원 수정
	public int modify(MemberVO memberVO) throws Exception {
		return userMemberPersistence.modify(memberVO);
	}
	
	// 회원 삭제(휴면)
	public int delete(String mb_id) throws Exception {
		return userMemberPersistence.delete(mb_id);
	}
	
	
	
	
	
	// 로그인
	public MemberVO login(MemberVO memberVO) throws Exception {
		return userMemberPersistence.login(memberVO);
	}
	
	// 아이디 찾기
	public MemberVO idFind(MemberVO memberVO) throws Exception {
		return userMemberPersistence.idFind(memberVO);
	}
	
	// 비밀번호 재설정
	public int resetPwd(MemberVO memberVO) throws Exception {
		return userMemberPersistence.resetPwd(memberVO);
	}

}