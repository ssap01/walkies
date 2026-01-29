package org.walkies.admin;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;

@Repository
public class AdminPersistence {
	
	@Inject
	private SqlSession sqlSession; // 쿼리문을 수행하고 결괏값을 처리한다.
	
	private static String namespace="org.walkies.mappers.admin"; // adminMapper.xml 파일에 매핑한다.
	
	
	public int getMemberCnt() {
		return sqlSession.selectOne(namespace+".getMemberCnt");
	}
	
	public int getGenderCnt(String gender) throws Exception {
		return sqlSession.selectOne(namespace+".getGenderCnt", gender);
	}

}