package org.walkies.user.rental;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.RentalItemDTO;
import org.walkies.domain.RentalItemVO;

@Repository
public class UserRentalPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace = "org.walkies.mappers.user.rental";
	
	
	// 용품 대여 등록
	public void register(RentalItemVO rentalItemVO) throws Exception {
		sqlSession.insert(namespace+".register", rentalItemVO);
	}
	
	// 용품 상태 변경(대여중)
	public void setRentalAble(int im_no) throws Exception {
		sqlSession.update(namespace+".setRentalAble", im_no);
	}
	
	// 용품 대여 목록
	public List<RentalItemDTO> getItemRentalList(String mb_id) throws Exception {
		return sqlSession.selectList(namespace+".getItemRentalList", mb_id);
	}

}