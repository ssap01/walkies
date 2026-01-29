package org.walkies.user.pet;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.domain.ItemVO;

@Repository
public class UserPetPersistence {

	@Inject 
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.user.pet";
	
	
	public void register(PetVO petVO) {
		sqlSession.insert(namespace+".register", petVO);
	}
	
    // 마이펫 목록 조회
    public List<PetVO> getPetList(String mb_id) {
        return sqlSession.selectList(namespace + ".getPetList", mb_id);
    }
    
	// 마이펫 조회
	public PetVO getPetOne(int pet_no) throws Exception {
		return sqlSession.selectOne(namespace+".getPetOne", pet_no);
	}
	
	// 마이펫 수정
	public int modify(PetVO petVO) throws Exception {
		return sqlSession.update(namespace+".modify", petVO);
	}
    
	// 마이펫 삭제
	public int delete(int pet_no) throws Exception {
		return sqlSession.delete(namespace+".delete", pet_no);
	}
	
}
