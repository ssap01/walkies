package org.walkies.user.member;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.walkies.admin.staff.AdminStaffVO;
import org.walkies.domain.AddressDTO;
import org.walkies.domain.MemberVO;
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
@RequestMapping("/user/member/*")
public class UserMemberController {
	
	@Inject
	private UserMemberService userMemberService;
	
	@Inject
	private BCryptPasswordEncoder bCryptPasswordEncoder;
	
	
	// 아이디 중복 확인
	@PostMapping("/idcheck")
	@ResponseBody // ★Ajax로 결과값을 반환한다.
	public String idCheck(HttpServletRequest request) throws Exception {
		// ★Ajax로 전달한 데이터는 HttpServletRequest 객체로 얻는다.
		String mb_id = request.getParameter("mb_id");
		MemberVO memberVO = userMemberService.idCheck(mb_id);
		String result = null;
		
		if (memberVO != null) result = "success";
		
		return result;
	}
	
	// 닉네임 중복 확인
	@PostMapping("/nickcheck")
	@ResponseBody
	public String nickCheck(HttpServletRequest request) throws Exception {
		String mb_nickname = request.getParameter("mb_nickname");
		MemberVO memberVO = userMemberService.nickCheck(mb_nickname);
		String result = null;
		
		if (memberVO != null) result = "success";
		
		return result;
	}
	
	// 우편번호 찾기 : 화면 처리
	@GetMapping("/get_zipcode")
	public void getZipcode() throws Exception {}
	
	// 우편번호 찾기 : 데이터 처리
	@PostMapping("/get_zipcode")
	public void getZipcode(AddressDTO addressDTO, Model model) throws Exception {
		List<AddressDTO> addrList = userMemberService.getZipcode(addressDTO);
		model.addAttribute("addrList", addrList);
	}
	
	// 회원 가입 : 화면 처리
	@GetMapping("/register")
	public void register() throws Exception {}
	// 메소드의 반환형이 void일때 사용자 요청 URL(/user/member/register)에 해당하는 JSP를 지정한다.
	
	// 회원 가입 : 데이터 처리
	@PostMapping("/register")
	public String register(MemberVO memberVO) throws Exception {
		String pw = memberVO.getMb_pw();
		String encPw = bCryptPasswordEncoder.encode(pw);
		memberVO.setMb_pw(encPw);
		
		int result = userMemberService.register(memberVO);
		String url = null;
		
		if (result != 0) {
			url = "/user/member/register_ok";
		} else {
			url = "/user/member/register_ng";
		}
		
		return url;
	}
	
	// 회원 조회
	@GetMapping("/mypage")
	public String mypage(HttpSession session) throws Exception {
		MemberVO sessionMemberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (sessionMemberVO != null) {
			url = "/user/member/mypage";
		} else {
			url = "redirect:/user/member/login";
		}
		
		return url;
	}
	
	// 회원 수정 : 화면 처리
	@GetMapping("/modify")
	public String modify(HttpSession session) throws Exception {
		MemberVO sessioMemberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (sessioMemberVO != null) {
			url = "/user/member/modify";
		} else {
			url = "redirect:/user/member/login";
		}
		
		return url;
	}
	
	// 회원 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(MemberVO memberVO, HttpSession session) throws Exception {
		MemberVO sessionMemberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (sessionMemberVO != null) {
			int result = userMemberService.modify(memberVO);

			if (result != 0) {
				MemberVO dbMemberVO = userMemberService.getMemberOne(memberVO.getMb_id());
				session.setAttribute("member", dbMemberVO);
				url = "/user/member/mypage";
			} else {
				url = "/user/member/modify_ng";
			}
		} else {
			url = "redirect:/user/member/login";
		}
		
		return url;
	}
	
	// 회원 삭제(휴면)
	@GetMapping("/delete")
	public String delete(HttpSession session) throws Exception {
		MemberVO sessionMemberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (sessionMemberVO != null) {
			int result = userMemberService.delete(sessionMemberVO.getMb_id());
			
			if (result != 0) {
				session.invalidate();
				url = "redirect:/user";
			} else {
				url = "/admin/staff/delete_ng";
			}
		} else {
			url = "redirect:/user/member/login";
		}
		
		return url;
	}
	
	
	
	
	
	// 로그인 : 화면 처리
	@GetMapping("/login")
	public void login() throws Exception {}
	
	// 로그인 : 데이터 처리
	@PostMapping("/login")
	public String login(MemberVO memberVO, HttpSession session, Model model) throws Exception {
		MemberVO dbMvo = userMemberService.login(memberVO);
		// 사용자가 입력한 아이디 값과 동일한 회원의 모든 정보를 tbl_member 테이블에서 얻는다.
		String url = null;
		
		if (dbMvo != null) { // 사용자가 입력한 아이디 값과 동일한 값이 tbl_member 테이블에 있으면
			if (dbMvo.getMb_state() != 0) { // 회원 이면
				boolean result = bCryptPasswordEncoder.matches(memberVO.getMb_pw(), dbMvo.getMb_pw());
				
				if (result) { // 사용자가 입력한 비밀번호 값과 동일한 값이 tbl_member 테이블에 있으면
					session.setAttribute("member", dbMvo);
					url = "/user/member/login_ok";
				} else { // 사용자가 입력한 비밀번호 값과 동일한 값이 tbl_member 테이블에 없으면
					session.setAttribute("member", null);
					model.addAttribute("mb_pw", false);
					url = "/user/member/login_ng";
				}
			} else { // 비회원 이면(휴면)
				session.setAttribute("member", null);
				model.addAttribute("mb_state", false);
				url = "/user/member/login_ng";
			}
		} else { // 사용자가 입력한 아이디 값과 동일한 아이디값이 tbl_member 테이블에 없으면
			session.setAttribute("member", null);
			model.addAttribute("mb_id", false);
			url = "/user/member/login_ng";
		}
		
		return url;
	}
	
	// 로그아웃
	@GetMapping("/logout")
	public String logout(HttpSession session) throws Exception {
		session.invalidate();
		return "redirect:/user";
	}
	
	// 아이디 찾기 : 화면 처리
	@GetMapping("/idfind")
	public void idFind() throws Exception {}
	
	// 아이디 찾기 : 데이터 처리
	@PostMapping("/idfind")
	public String idFind(MemberVO memberVO, RedirectAttributes rttr) throws Exception {
		MemberVO dbMemberVO = userMemberService.idFind(memberVO);
		
		if (dbMemberVO != null) {
			String mb_id = dbMemberVO.getMb_id();
			
			if (mb_id != null) { // 아이디를 찾으면
				rttr.addFlashAttribute("mb_id", mb_id);
				rttr.addFlashAttribute("idfind", true);
			} else { // 아이디를 못 찾으면
				rttr.addFlashAttribute("idfind", false);
			}
		} else {
			rttr.addFlashAttribute("idfind", false);
		}
		
		return "redirect:/user/member/login";
	}
	
	// 비밀번호 재설정 : 화면 처리
	@GetMapping("/resetpwd")
	public void resetPwd() throws Exception {}
	
	// 비밀번호 재설정 : 데이터 처리
	@PostMapping("/resetpwd")
	public String resetPwd(MemberVO memberVO, RedirectAttributes rttr) throws Exception {
		String mb_pw = memberVO.getMb_pw();
		String enc_pw = bCryptPasswordEncoder.encode(mb_pw);
		memberVO.setMb_pw(enc_pw);
		String url = null;
		
		int result = userMemberService.resetPwd(memberVO);
		
		if (result != 0) { // 비밀번호 재설정 성공
			rttr.addFlashAttribute("reset_pwd", true);
			url = "redirect:/user/member/login";
		} else { // 비밀번호 재설정 실패
			rttr.addFlashAttribute("reset_pwd", false);
			url = "redirect:/user/member/resetpwd";
		}
		
		return url;
	}

}