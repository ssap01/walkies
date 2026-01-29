package org.walkies.admin.rental;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import org.walkies.domain.RentalItemDTO;

@Repository
public class AdminRentalPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.admin.rental";
	
	
	// 용품 대여 목록
	public List<RentalItemDTO> getItemRentalList() throws Exception {
		return sqlSession.selectList(namespace+".getItemRentalList");
	}
	
	// 용품 대여 반납(반납일 설정)
	public void setRentalReturn(int ri_no) {
		sqlSession.update(namespace+".setRentalReturn", ri_no);
	}
	
	// 용품 대여 반납(용품 상태를 전시로 설정)
	public void setRentalAble(int im_no) {
		sqlSession.update(namespace+".setRentalAble", im_no);
	}

}