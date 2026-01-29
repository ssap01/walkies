package org.walkies.admin.staff;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/staff/*")
// 사용자 URL 요청이 /admin/staff/*이면 모두 AdminStaffController로 매핑한다.
public class AdminStaffController {
	
	@Inject // IoC 컨테이너에서 의존성 주입한다.
	private AdminStaffService adminStaffService;
	// 클래스 영역에 클래스형으로 인스턴스 변수를 선언하면 의존 관계가 성립되며, 이 경우 IoC 컨테이너에서 의존성 주입을 해야한다.
	
	@Inject
	private BCryptPasswordEncoder bCryptPasswordEncoder;
	// 비밀번호 암호화를 위해 의존성 주입한다.
	
	
	// 아이디 중복 확인(Ajax 비동기식 처리)
	@PostMapping("/idcheck")
	// 사용자 URL 요청이 /admin/staff/idcheck이면 idCheck()로 매핑한다.
	@ResponseBody
	// ★Ajax에서 클라이언트로 응답 데이터를 전송하기 위해 @ResponseBody를 사용한다.
	public String idCheck(HttpServletRequest request) throws Exception {
		// 매개 변수를 클래스형으로 선언하면 객체(request)가 자동으로 수집된다.
		String staff_id = request.getParameter("staff_id");
		// ★Ajax에서 staff_id로 전달한 값(staff_id 입력폼에 입력한 값)을 얻는다.
		AdminStaffVO adminStaffVO = adminStaffService.idCheck(staff_id);
		// staff_id 입력폼에 입력한 아이디의 중복 여부를 조회한다.
		String result = null;
		
		if (adminStaffVO != null) result = "success";
		// 아이디 중복일 때 success 메시지를 ajax()의 data 변수에 전달한다.
		
		return result; // ★반환 값을 ajax()의 { }에 있는 success 속성의 data 변수에 전달한다.
	}
	
	// 직원 가입 : 화면 처리
	@GetMapping("/register")
	// 사용자 URL 요청이 /admin/staff/register이면 register()로 매핑한다.
	public void register() throws Exception {}
	// 메소드의 반환값이 없으면 사용자 URL 요청(/admin/staff/register)에 해당하는 JSP 파일을 응답 파일로 지정한다.
	
	// 직원 가입 : 데이터 처리
	@PostMapping("/register")
	// 사용자 URL 요청이 /admin/staff/register이고, 전송 방식이 post 이면 register(AdminStaffVO adminStaffVO)로 매핑한다.
	public String register(AdminStaffVO adminStaffVO) throws Exception {
		// register.jsp에서 입력폼에 입력한 값들이 AdminStaffVO 객체에 자동으로 저장되고, register()의 매개변수로 자동 수집된다.
		String url = null;
		int result = 0;
		
		String staff_pw = adminStaffVO.getStaff_pw();
		// staff_pw 입력폼에 입력한 비밀번호 값을 얻는다.
		String staff_ecd_pw = bCryptPasswordEncoder.encode(staff_pw);
		// staff_pw 입력폼에 입력한 비밀번호 값을 암호화한다.
		adminStaffVO.setStaff_pw(staff_ecd_pw);
		// 암호화한 비밀번호 값(staff_ecd_pw)을 AdminStaffVO 객체에 설정한다.
		
		result = adminStaffService.register(adminStaffVO);
		// AdminStaffService의 register()로 AdminStaffVO 객체를 전달한다.
		
		if (result != 0) {
			url = "/admin/staff/register_ok";
		} else {
			url = "/admin/staff/register_ng";
		}
		
		return url; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 승인 직원 목록
	@GetMapping("/list")
	// 사용자 URL 요청이 /admin/staff/list이면 getStaffList()로 매핑한다.
	public void getStaffList(Model model) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(Model 객체 자동 수집)
		List<AdminStaffVO> staffList = adminStaffService.getStaffList();
		// tbl_staff 테이블에 있는 직원 정보를 AdminStaffVO에 저장한 후 List에 추가한다. 모든 직원 정보를 List에 추가하면 반환하여 staffList에 저장한다.
		model.addAttribute("staffList", staffList);
		// Model 객체의 addAttribute()는 첫번째 매개값 : 이름, 두번째 매개값 : 전달값이다.
		// Model은 View(JSP)로 'staffList'라는 이름으로 전체 직원 목록(staffList)을 자동 전달한다.
		// list.jsp에서는 staffList 이름으로 전체 직원 목록을 사용한다.
	}
	// 메소드의 반환값이 없으면 사용자 URL 요청(/admin/staff/list)에 해당하는 JSP 파일을 응답 파일로 지정한다.
	
	// 비승인 직원 목록
	@GetMapping("/disapproval_list")
	// 사용자 URL 요청이 /admin/staff/disapproval_list이면 getDisapprovalList()로 매핑한다.
	public void getDisapprovalList(Model model) throws Exception {
		List<AdminStaffVO> staffList = adminStaffService.getDisapprovalList();
		// 비승인 직원 목록을 얻어 staffList 변수에 저장한다.
		model.addAttribute("staffList", staffList);
		// Model 객체의 addAttribute()는 첫번째 매개값 : 이름, 두번째 매개값 : 전달값이다.
		// Model은 View(JSP)로 'staffList'라는 이름으로 비승인 직원 목록(staffList)을 자동 전달한다.
		// list.jsp에서는 staffList 이름으로 비승인 직원 목록을 사용한다.
	}
	// 메소드의 반환값이 없으면 사용자 URL 요청(/admin/staff/disapproval_list)에 해당하는 JSP 파일을 응답 파일로 지정한다.
	
	// 마이 페이지
	@GetMapping("/mypage")
	// 사용자 URL 요청이 /admin/staff/mypage이면 mypage(HttpSession session)로 매핑한다.
	public String mypage(HttpSession session) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(HttpSession 객체 자동 수집), 로그인 유지 상태를 확인하기 위해 HttpSession 객체를 수집한다.
		AdminStaffVO sessionStaffVO = (AdminStaffVO) session.getAttribute("staff");
		// 세션명(staff)으로 세션 정보(sessionStaffVO)를 얻는다.
		String url = null;
		
		if (sessionStaffVO != null) { // 로그인 상태
			url = "/admin/staff/mypage"; // mypage.jsp로 응답 페이지를 설정한다.
		} else { // 로그아웃 상태
			url = "redirect:/admin/staff/login"; // login.jsp로 응답 페이지를 설정한다.
		}
		
		return url; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 부서별 직원 목록
	@GetMapping("/partlist")
	// 사용자 URL 요청이 /admin/staff/partlist이면 getPartList()로 매핑한다.
	public String getPartList(@RequestParam("staff_part") String staff_part, Model model) throws Exception {
		// 사용자 URL 요청에 전달 데이터 정보가 포함(/admin/staff/partlist?staff_part=${staff.staff_part})된 경우 @RequestParam으로 전달 받는다.
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(Model 객체 자동 수집)
		List<AdminStaffVO> staffList = adminStaffService.getPartList(staff_part);
		// tbl_staff 테이블에서 전달한 부서에 해당하는 직원 정보를 AdminStaffVO에 저장한 후 List에 추가한다. 모든 직원 정보를 List에 추가하면 반환하여 staffList에 저장한다.
		model.addAttribute("staffList", staffList);
		// Model 객체의 addAttribute()는 첫번째 매개값 : 이름, 두번째 매개값 : 전달값이다.
		// Model은 View(JSP)로 'staffList'라는 이름으로 부서별 직원 목록(staffList)을 자동 전달한다.
		// list.jsp에서는 staffList 이름으로 부서별 직원 목록을 사용한다.
		return "/admin/staff/list"; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 직원 수정 : 화면 처리
	@GetMapping("/modify")
	// 사용자 URL 요청이 /admin/staff/modify이면 modify()로 매핑한다.
	public String modify(@RequestParam("staff_id") String staff_id, HttpSession session, Model model) throws Exception {
		// 사용자 URL 요청에 전달 데이터 정보가 포함(/admin/staff/modify?staff_id=${staff.staff_id })된 경우 @RequestParam 으로 전달 받는다.
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(HttpSession 객체 자동 수집, Model 객체 자동 수집), 로그인 유지 상태를 확인하기 위해 HttpSession 객체를 수집하고, View로 응답 데이터를 자동 전달하기 위해 Model 객체를 수집한다.
		AdminStaffVO sessionStaffVO = (AdminStaffVO) session.getAttribute("staff");
		// 세션명(staff)으로 세션 정보(AdminStaffVO)를 얻어 sessionStaffVO에 저장한다.
		String url = null;
		
		if (sessionStaffVO != null) { // 로그인 상태
			AdminStaffVO adminStaffVO = adminStaffService.getStaffOne(staff_id);
			// 전달 받은 아이디(staff_id)에 해당하는 직원 정보(AdminStaffVO)를 얻는다.
			model.addAttribute("modify", adminStaffVO);
			// Model 객체의 addAttribute()는 첫번째 매개값 : 이름, 두번째 매개값 : 전달값이다.
			// Model은 View(JSP)로 'modify'라는 이름으로 직원 정보(adminStaffVO)를 자동 전달한다.
			// modify.jsp에서는 modify 이름으로 직원 정보를 사용한다.
			url = "/admin/staff/modify";
		} else { // 로그아웃 상태
			url = "redirect:/admin/staff/login";
		}
		
		return url; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 직원 수정 : 데이터 처리
	@PostMapping("/modify")
	// 사용자 URL 요청이 /admin/staff/modify이고, 전송 방식이 post이면 modify()로 매핑한다.
	public String modify(AdminStaffVO adminStaffVO, HttpSession session) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(AdminStaffVO 객체 자동 수집, HttpSession 객체 자동 수집) modify.jsp의 입력폼에 입력된 값들을 얻기 위해 AdminStaffVO 객체를 수집한다. 로그인 유지 상태를 확인하기 위해 HttpSession 객체를 수집한다.
		AdminStaffVO sessionStaffVO = (AdminStaffVO) session.getAttribute("staff");
		// 세션명(staff)으로 세션 정보(AdminStaffVO)를 얻어 sessionStaffVO에 저장한다.
		String staff_id = adminStaffVO.getStaff_id();
		// 세션(sessionStaffVO)에서 로그인한 사용자의 아이디를 얻는다.
		String url = null;
		
		if (sessionStaffVO != null) { // 로그인 상태
			int result = adminStaffService.modify(adminStaffVO); // 직원 정보 수정

			if (result != 0) { // 직원 정보 수정 성공
				AdminStaffVO dbStaffVO = adminStaffService.getStaffOne(staff_id);
				// 변경된 직원 정보를 얻는다.
				session.setAttribute("staff", dbStaffVO);
				// mypage.jsp에서 세션에 저장된 AdminStaffVO를 사용하므로 세션에 변경된 직원 정보(dbStaffVO)를 설정한다.
				if (staff_id.equals("admin")) { // 최고 관리자(admin)가 수정 버튼을 클릭한 경우
					url = "redirect:/admin/staff/list";
				} else { // 직원이 수정 버튼을 클릭한 경우
					url = "/admin/staff/mypage";
				}
			} else { // 직원 정보 수정 실패
				url = "/admin/staff/modify_ng";
			}
		} else { // 로그아웃 상태
			url = "redirect:/admin/staff/login";
		}
		
		return url; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 직원 삭제
	@GetMapping("/delete")
	// 사용자 URL 요청이 /admin/staff/delete이면 delete()로 매핑한다.
	public String delete(@RequestParam("staff_id") String staff_id) throws Exception {
		// 사용자 URL 요청에 전달 데이터 정보가 포함(/admin/staff/delete?staff_id=${svo.staff_id })된 경우 @RequestParam 으로 전달 받는다.
		int result = adminStaffService.delete(staff_id); // 직원 삭제
		String url = null;
		
		if (result != 0) { // 직원 삭제 성공
			url = "redirect:/admin/staff/list";
		} else { // 직원 삭제 실패
			url = "/admin/staff/delete_ng";
		}
		
		return url; // 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 직원 승인
	@GetMapping("/approval")
	// 사용자 URL 요청이 /admin/staff/approval이면 setApproval()로 매핑한다.
	public String setApproval(@RequestParam("staff_id") String staff_id) throws Exception {
		// 사용자 URL 요청에 전달 데이터 정보가 포함(/admin/staff/approval?staff_id=${svo.staff_id })된 경우 @RequestParam 으로 전달 받는다.
		adminStaffService.setApproval(staff_id); // 직원 승인
		return "redirect:/admin/staff/list"; // redirect : 재전송(재접속), 페이지 이동
		// 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	
	
	
	
	// 로그인 : 화면 처리
	@GetMapping("/login")
	// 사용자 URL 요청이 /admin/staff/login이면 login()로 매핑한다.
	public void login() throws Exception {}
	// 메소드의 반환값이 없으면 사용자 URL 요청(/admin/staff/login)에 해당하는 JSP 파일을 응답 파일로 지정한다.
	
	// 로그인 : 데이터 처리
	@PostMapping("/login")
	// 사용자 URL 요청이 /admin/staff/login이고, 전송 방식이 post이면 login()로 매핑한다.
	public String login(AdminStaffVO adminStaffVO, HttpSession session, Model model) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(AdminStaffVO 객체 자동 수집, HttpSession 객체 자동 수집, Model 객체 자동 수집) login.jsp의 입력폼에 입력된 값들을 얻기 위해 AdminStaffVO 객체를 수집한다. 로그인 유지 상태를 확인하기 위해 HttpSession 객체를 수집한다. login.jsp로 메시지를 전달하기위해 Model 객체를 수집한다.
		String url = null;
		
		AdminStaffVO dbStaffVO = adminStaffService.login(adminStaffVO);
		// tbl_staff 테이블에서 staff_id 입력폼에 입력한 아이디와 동일한 직원의 정보를 AdminStaffVO 객체에 저장하여 반환한다.
		
		if (dbStaffVO != null) { // 아이디가 같은 경우
			boolean result = bCryptPasswordEncoder.matches(adminStaffVO.getStaff_pw(), dbStaffVO.getStaff_pw());
			// 사용자가 입력폼에 입력한 비밀번호 값과 tbl_staff 테이블의 staff_pw 컴럼에 있는 암호화된 비밀번호 값을 비교하여 같으면 true, 다르면 false를 얻는다.
			
			if (result) { // 비밀번호가 같은 경우
				if (dbStaffVO.getStaff_approval() != 0) { // 승인인 경우
					session.setAttribute("staff", dbStaffVO);
					// 첫번째 매개값 : 세션명, 두번째 매개값 : VO 객체
					url = "/admin/staff/login_ok";
				} else { // 미승인 경우
					session.setAttribute("staff", null);
					model.addAttribute("staff_approval", false);
					// Model 객체의 addAttribute()는 첫번째 매개값 : 이름, 두번째 매개값 : 전달값이다.
					// 'staff_approval'라는 이름으로 false값을 자동 전달한다.
					// login_ng.jsp에서 staff_approval 이름으로 승인 여부를 판단한다.
					url = "/admin/staff/login_ng";
				}
			} else { // 비밀번호가 다른 경우
				session.setAttribute("staff", null);
				model.addAttribute("staff_pw", false);
				// login_ng.jsp에서 staff_pw 이름으로 비밀번호 일치 여부를 판단한다.
				url = "/admin/staff/login_ng";
			}
		} else { // 아이디가 다른 경우
			session.setAttribute("staff", null);
			model.addAttribute("staff_id", false);
			// login_ng.jsp에서 staff_id 이름으로 아이디 일치 여부를 판단한다.
			url = "/admin/staff/login_ng";
		}
		
		return url;
		// 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 로그아웃
	@GetMapping("/logout")
	// 사용자 URL 요청이 /admin/staff/logout이면 logout()로 매핑한다.
	public String logout(HttpSession session) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(HttpSession 객체 자동 수집) 로그인 유지 상태를 소멸하기 위해 HttpSession 객체를 수집한다.
		session.invalidate(); // 세션을 소멸시킨다.
		return "/admin/index";
		// 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 아이디 찾기 : 화면 처리
	@GetMapping("/idfind")
	// 사용자 URL 요청이 /admin/staff/idfind이면 idFind()로 매핑한다.
	public void idFind() throws Exception {}
	// 메소드의 반환값이 없으면 사용자 URL 요청(/admin/staff/idfind)에 해당하는 JSP 파일을 응답 파일로 지정한다.
	
	// 아이디 찾기 : 데이터 처리
	@PostMapping("/idfind")
	// 사용자 URL 요청이 /admin/staff/idfind이고, 전송 방식이 post이면 idFind()로 매핑한다.
	public String idFind(AdminStaffVO adminStaffVO, RedirectAttributes rttr) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(AdminStaffVO 객체 자동 수집, RedirectAttributes 객체 자동 수집) idfind.jsp의 이름, 이메일, 전화번호 입력폼에 입력된 값들을 얻기 위해 AdminStaffVO 객체를 수집한다. View로 데이터를 일회성으로 전달하기 위해 RedirectAttributes 객체를 수집한다.
		AdminStaffVO dbStaffVO = adminStaffService.idFind(adminStaffVO);
		
		if (dbStaffVO != null) { // 이름, 이메일, 전화번호 입력폼에 입력한 값과 일치하는 직원 정보가 있으면
			String staff_id = dbStaffVO.getStaff_id();
			// 직원 정보에서 아이디 값을 얻는다.
			
			if (staff_id != null) { // 아이디 값이 있으면
				rttr.addFlashAttribute("staff_id", staff_id);
				rttr.addFlashAttribute("idfind", true);
				// login.jsp에서 staff_id와 idfind라는 이름으로 찾은 아이디값과 아이디 유무 여부를 사용한다.
			} else { // 아이디 값이 없으면
				rttr.addFlashAttribute("idfind", false);
			}
		} else { // 이름, 이메일, 전화번호 입력폼에 입력한 값과 일치하는 직원 정보가 없으면
			rttr.addFlashAttribute("idfind", false);
		}
		
		return "redirect:/admin/staff/login";
		// 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}
	
	// 비밀번호 재설정 : 화면 처리
	@GetMapping("/resetpwd")
	// 사용자 URL 요청(/admin/staff/resetpwd)을 resetPwd()로 매핑한다.
	public void resetPwd() throws Exception {}
	// 메소드의 반환형이 없으면 사용자 URL 요청의 경로에 해당하는 JSP 파일을 지정한다.
	
	// 비밀번호 재설정 : 데이터 처리
	@PostMapping("/resetpwd")
	// 사용자 URL 요청(/admin/staff/resetpwd)과 전송 방식(post)으로 resetPwd()로 매핑한다.
	public String resetPwd(AdminStaffVO adminStaffVO) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(AdminStaffVO 객체 자동 수집) staff_id 입력폼, staff_name 입력폼, staff_phone 입력폼에 입력한 값이 수집된다.
		String staff_pw = adminStaffVO.getStaff_pw();
		// staff_pw 입력폼에 입력한 비밀번호 값을 얻는다.
		String staff_ecd_pw = bCryptPasswordEncoder.encode(staff_pw);
		// staff_pw 입력폼에 입력한 비밀번호 값을 암호화한다.
		adminStaffVO.setStaff_pw(staff_ecd_pw);
		// 암호화된 비밀번호 값을 AdminStaffVO 객체에 설정한다.
		String url = null;
		
		int result = adminStaffService.resetPwd(adminStaffVO);
		// AdminStaffService 빈의 resetPwd()를 호출하면서 AdminStaffVO 객체를 전달한다.
		if (result != 0) { // 비밀번호 재설정 성공
			url = "/admin/staff/login";
		} else { // 비밀번호 재설정 실패
			url = "/admin/staff/resetpwd";
		}
		
		return url;
		// 메소드의 반환값이 문자열이면 반환값에 해당하는 JSP 파일을 응답 파일로 지정한다.
	}

}