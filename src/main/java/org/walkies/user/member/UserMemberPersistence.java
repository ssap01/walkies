package org.walkies.user.member;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.AddressDTO;
import org.walkies.domain.MemberVO;

@Repository
public class UserMemberPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.user.member";
	
	
	// 아이디 중복 확인
	public MemberVO idCheck(String mb_id) {
		return sqlSession.selectOne(namespace+".idcheck", mb_id);
	}
	
	// 닉네임 중복 확인
	public MemberVO nickCheck(String mb_nickname) {
		return sqlSession.selectOne(namespace+".nickcheck", mb_nickname);
	}
	
	// 우편 번호 찾기
	public List<AddressDTO> getZipcode(AddressDTO addressDTO) throws Exception {
		return sqlSession.selectList(namespace+".getZipcode", addressDTO);
	}
	
	// 회원 가입
	public int register(MemberVO memberVO) throws Exception {
		return sqlSession.insert(namespace+".register", memberVO);
	}
	
	// 회원 조회
	public MemberVO getMemberOne(String mb_id) {
		return sqlSession.selectOne(namespace+".getMemberOne", mb_id);
	}
	
	// 회원 수정
	public int modify(MemberVO memberVO) throws Exception {
		return sqlSession.update(namespace+".modify", memberVO);
	}
	
	// 회원 삭제(휴면)
	public int delete(String mb_id) throws Exception {
		return sqlSession.update(namespace+".delete", mb_id);
	}
	
	
	
	
	
	// 로그인
	public MemberVO login(MemberVO memberVO) throws Exception {
		return sqlSession.selectOne(namespace+".login", memberVO);
	}
	
	// 아이디 찾기
	public MemberVO idFind(MemberVO memberVO) throws Exception {
		return sqlSession.selectOne(namespace+".idFind", memberVO);
	}
	
	// 비밀번호 재설정
	public int resetPwd(MemberVO memberVO) throws Exception {
		return sqlSession.update(namespace+".resetPwd", memberVO);
	}

}