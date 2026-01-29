package org.walkies.user.hope;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.HopeItemVO;

@Service
public class UserHopeService {
	
	@Inject
	private UserHopePersistence userHopePersistence;
	
	
	// 희망 용품 요청
	public int register(HopeItemVO hopeItemVO) throws Exception {
		return userHopePersistence.register(hopeItemVO);
	}
	
	// 희망 용품 목록
	public List<HopeItemVO> getHopeItemList(String mb_id) throws Exception {
		return userHopePersistence.getHopeItemList(mb_id);
	}

}