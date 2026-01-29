package org.walkies.user.rental;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.walkies.domain.RentalItemDTO;
import org.walkies.domain.RentalItemVO;

@Service
public class UserRentalService {
	
	@Inject
	private UserRentalPersistence userRentalPersistence;
	
	
	// 용품 대여 등록
	@Transactional
	public void register(RentalItemVO rentalItemVO) throws Exception {
		userRentalPersistence.register(rentalItemVO);
		userRentalPersistence.setRentalAble(rentalItemVO.getIm_no());
	}
	
	// 용품 대여 목록
	public List<RentalItemDTO> getItemRentalList(String mb_id) throws Exception {
		return userRentalPersistence.getItemRentalList(mb_id);
	}

}