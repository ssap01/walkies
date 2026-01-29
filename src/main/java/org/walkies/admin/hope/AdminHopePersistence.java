package org.walkies.admin.hope;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.HopeItemDTO;

@Repository
public class AdminHopePersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace = "org.walkies.mappers.admin.hope";

	
	// 희망 용품 요청 목록
	public List<HopeItemDTO> getHopeItemList() throws Exception {
		return sqlSession.selectList(namespace+".getHopeItemList");
	}
	
	// 희망 용품 입고 완료 변경
	public int setStock(int hi_no) throws Exception {
		return sqlSession.update(namespace+".setStock", hi_no);
	}
	
}