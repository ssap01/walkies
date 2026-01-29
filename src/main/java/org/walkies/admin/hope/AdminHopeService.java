package org.walkies.admin.hope;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.HopeItemDTO;

@Service
public class AdminHopeService {
	
	@Inject
	private AdminHopePersistence adminHopePersistence;
	
	
	// 희망 용품 요청 목록
	public List<HopeItemDTO> getHopeItemList() throws Exception {
		return adminHopePersistence.getHopeItemList();
	}
	
	// 희망 용품 입고 완료 변경
	public int setStock(int hi_no) throws Exception {
		return adminHopePersistence.setStock(hi_no);
	}

}