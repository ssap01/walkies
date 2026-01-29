package org.walkies.user.hope;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.HopeItemVO;

@Repository
public class UserHopePersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.user.hope";
	
	
	// 희망 용품 요청
	public int register(HopeItemVO hopeItemVO) {
		return sqlSession.insert(namespace+".register", hopeItemVO);
	}
	
	// 희망 용품 목록
	public List<HopeItemVO> getHopeItemList(String mb_id) throws Exception {
		return sqlSession.selectList(namespace+".getHopeItemList", mb_id);
	}

}