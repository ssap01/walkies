package org.walkies.admin.rental;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.walkies.domain.RentalItemDTO;

@Service
public class AdminRentalService {
	
	@Inject
	private AdminRentalPersistence adminRentalPersistence;
	
	
	// 용품 대여 목록
	public List<RentalItemDTO> getItemRentalList() throws Exception {
		return adminRentalPersistence.getItemRentalList();
	}
	
	// 용품 대여 반납
	@Transactional
	public void setRentalReturn(int ri_no, int im_no) {
		adminRentalPersistence.setRentalReturn(ri_no);
		adminRentalPersistence.setRentalAble(im_no);
	}

}