package org.walkies.admin.staff;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;

@Service
public class AdminStaffService {
	
	@Inject
	private AdminStaffPersistence adminStaffPersistence;
	
	
	// 직원 아이디 중복 확인
	public AdminStaffVO idCheck(String staff_id) throws Exception {
		return adminStaffPersistence.idCheck(staff_id);
	}

	// 직원 등록
	public int register(AdminStaffVO adminStaffVO) throws Exception {
		return adminStaffPersistence.register(adminStaffVO);
	}
	
	// 전체 직원 목록
	public List<AdminStaffVO> getStaffList() throws Exception {
		return adminStaffPersistence.getStaffList();
	}
	
	// 비승인 직원 목록
	public List<AdminStaffVO> getDisapprovalList() throws Exception {
		return adminStaffPersistence.getDisapprovalList();
	}

	// 직원 조회
	public AdminStaffVO getStaffOne(String staff_id) throws Exception {
		return adminStaffPersistence.getStaffOne(staff_id);
	}

	// 부서별 직원 목록
	public List<AdminStaffVO> getPartList(String staff_part) throws Exception {
		return adminStaffPersistence.getPartList(staff_part);
	}

	// 직원 수정
	public int modify(AdminStaffVO adminStaffVO) throws Exception {
		return adminStaffPersistence.modify(adminStaffVO);
	}

	// 직원 삭제
	public int delete(String staff_id) throws Exception {
		return adminStaffPersistence.delete(staff_id);
	}
	
	// 직원 승인
	public void setApproval(String staff_id) throws Exception {
		adminStaffPersistence.setApproval(staff_id);
	}
	
	
	
	// 직원 로그인
	public AdminStaffVO login(AdminStaffVO adminStaffVO) throws Exception {
		return adminStaffPersistence.login(adminStaffVO);
	}
	
	// 직원 아이디 찾기
	public AdminStaffVO idFind(AdminStaffVO adminStaffVO) throws Exception {
		return adminStaffPersistence.idFind(adminStaffVO);
	}
	
	// 직원 비밀번호 재설정
	public int resetPwd(AdminStaffVO adminStaffVO) throws Exception {
		return adminStaffPersistence.resetPwd(adminStaffVO);
	}

}