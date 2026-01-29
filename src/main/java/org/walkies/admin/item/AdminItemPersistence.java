package org.walkies.admin.item;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.ItemVO;

@Repository
public class AdminItemPersistence {
	
	@Inject // 스프링 IoC 컨테이너에서 SqlSession 객체를 주입한다.(용품 CRUD SQL문 수행+결과처리)
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.admin.item";
	// adminItemMapper.xml 파일의 <mapper>와 매핑한다.
	
	
	// 용품 등록
	public int register(ItemVO itemVO) throws Exception {
		return sqlSession.insert(namespace+".register", itemVO);
		// SqlSession 객체의 메소드는 첫번째 매개값으로 adminItemMapper.xml에 매핑한다.
		// 두번째 매개값에 전달한 데이터를 지정한다.
	}
	
	// 용품 목록
	public List<ItemVO> getItemList() throws Exception {
		return sqlSession.selectList(namespace+".getItemList");
	}
	
	// 미전시 용품 목록
	public List<ItemVO> getUnableList() throws Exception {
		return sqlSession.selectList(namespace+".getUnableList");
	}
	
	// 용품 조회
	public ItemVO getItemOne(int im_no) throws Exception {
		return sqlSession.selectOne(namespace+".getItemOne", im_no);
	}
	
	// 용품 수정
	public int modify(ItemVO itemVO) throws Exception {
		return sqlSession.update(namespace+".modify", itemVO);
	}
	
	// 용품 삭제
	public int delete(int im_no) throws Exception {
		return sqlSession.delete(namespace+".delete", im_no);
	}
	
	// 용품 전시 설정
	public int setRentalAble(int im_no) throws Exception {
		return sqlSession.update(namespace+".setRentalAble", im_no);
	}

}