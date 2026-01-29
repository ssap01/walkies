package org.walkies.admin.staff;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;

@Repository
public class AdminStaffPersistence {
	
	@Inject
	private SqlSession sqlSession;
	// root-context.xml에서 스프링에 등록한 SqlSession 객체(SQL문을 수행+결과반환)를 주입한다.
	
	private static String namespace="org.walkies.mappers.admin.staff";
	// adminStaffMapper.xml 파일의 <mapper>에 매핑(mapping)한다.
	

	// 직원 아이디 중복 확인
	public AdminStaffVO idCheck(String staff_id) throws Exception {
		return sqlSession.selectOne(namespace+".idcheck", staff_id);
		// 첫번째 매개값 : xxxMapper.xml 파일에 매핑한다. 두번째 매개값 : 전달하는 데이터이다.
	}
	
	// 직원 등록
	public int register(AdminStaffVO adminStaffVO) throws Exception {
		return sqlSession.insert(namespace+".register", adminStaffVO);
	}
	
	// 전체 직원 목록
	public List<AdminStaffVO> getStaffList() throws Exception {
		return sqlSession.selectList(namespace + ".getStaffList");
	}
	
	// 비승인 직원 목록
	public List<AdminStaffVO> getDisapprovalList() throws Exception {
		return sqlSession.selectList(namespace + ".getDisapprovalList");
	}
	
	// 직원 조회
	public AdminStaffVO getStaffOne(String staff_id) throws Exception {
		return sqlSession.selectOne(namespace + ".getStaffOne", staff_id);
	}

	// 부서별 직원 목록
	public List<AdminStaffVO> getPartList(String staff_part) throws Exception {
		return sqlSession.selectList(namespace + ".getPartList", staff_part);
	}

	// 직원 수정
	public int modify(AdminStaffVO adminStaffVO) throws Exception {
		return sqlSession.update(namespace + ".modify", adminStaffVO);
	}

	// 직원 삭제
	public int delete(String staff_id) throws Exception {
		return sqlSession.delete(namespace + ".delete", staff_id);
	}
	
	// 직원 승인
	public void setApproval(String staff_id) throws Exception {
		sqlSession.update(namespace + ".setApproval", staff_id);
	}
	
	
	
	// 직원 로그인
	public AdminStaffVO login(AdminStaffVO adminStaffVO) throws Exception {
		return sqlSession.selectOne(namespace+".login", adminStaffVO);
	}
	
	// 직원 아이디 찾기
	public AdminStaffVO idFind(AdminStaffVO adminStaffVO) throws Exception {
		return sqlSession.selectOne(namespace+".idFind", adminStaffVO);
	}
	
	// 직원 비밀번호 재설정
	public int resetPwd(AdminStaffVO adminStaffVO) throws Exception {
		return sqlSession.update(namespace+".resetPwd", adminStaffVO);
	}

}