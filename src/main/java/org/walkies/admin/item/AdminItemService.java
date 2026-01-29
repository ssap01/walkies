package org.walkies.admin.item;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.ItemVO;

@Service
public class AdminItemService {
	
	@Inject // 스프링 IoC 컨테이너에서 AdminItemPersistence 객체를 주입한다.(용품 CRUD 처리)
	private AdminItemPersistence adminItemPersistence;
	
	
	// 용품 등록
	public int register(ItemVO itemVO) throws Exception {
		return adminItemPersistence.register(itemVO);
	}
	
	// 용품 목록
	public List<ItemVO> getItemList() throws Exception {
		return adminItemPersistence.getItemList();
	}
	
	// 미전시 용품 목록
	public List<ItemVO> getUnableList() throws Exception {
		return adminItemPersistence.getUnableList();
	}
	
	// 용품 조회
	public ItemVO getItemOne(int im_no) throws Exception {
		return adminItemPersistence.getItemOne(im_no);
	}
	
	// 용품 수정
	public int modify(ItemVO itemVO) throws Exception {
		return adminItemPersistence.modify(itemVO);
	}
	
	// 용품 삭제
	public int delete(int im_no) throws Exception {
		return adminItemPersistence.delete(im_no);
	}
	
	// 용품 전시 설정
	public int setRentalAble(int im_no) throws Exception {
		return adminItemPersistence.setRentalAble(im_no);
	}

}