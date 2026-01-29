package org.walkies.user.pet;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.walkies.domain.ItemVO;
import org.walkies.domain.MemberVO;

@Service
public class UserPetService {
	
	@Inject
	private UserPetPersistence userPetPersistence;
	
	// 마이펫 등록
	public void register(PetVO petVO) throws Exception {
		userPetPersistence.register(petVO);
	}

    // 마이펫 목록 조회
    public List<PetVO> getPetList(String mb_id) throws Exception {
        return userPetPersistence.getPetList(mb_id);
    }
    
	// 마이펫 조회
	public PetVO getPetOne(int pet_no) throws Exception {
		return userPetPersistence.getPetOne(pet_no);
	}
    
	// 마이펫 수정
	public int modify(PetVO petVO) throws Exception {
		return userPetPersistence.modify(petVO);
	}
	
	// 마이펫 삭제
	public int delete(int pet_no) throws Exception {
		return userPetPersistence.delete(pet_no);
	}
	
}
