package org.walkies.admin.member;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.MemberVO;

@Repository
public class AdminMemberPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private String namespace = "org.walkies.mappers.admin.member";
	
	
	// 회원 목록
	public List<MemberVO> getMemberList() throws Exception {
		return sqlSession.selectList(namespace+".getMemberList");
	}
	
	// 비회원 목록
	public List<MemberVO> getNonMemberList() throws Exception {
		return sqlSession.selectList(namespace+".getNonMemberList");
	}
	
	// 회원 복원
	public int restore(String mb_id) throws Exception {
		return sqlSession.update(namespace+".restore", mb_id);
	}

}