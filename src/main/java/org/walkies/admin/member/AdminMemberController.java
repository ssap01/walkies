package org.walkies.admin.member;

import java.util.List;

import javax.inject.Inject;

import org.walkies.domain.AddressDTO;
import org.walkies.domain.MemberVO;
import org.walkies.user.member.UserMemberService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/member/*")
public class AdminMemberController {
	
	@Inject
	private AdminMemberService adminMemberService;
	
	@Inject
	private UserMemberService userMemberService;
	
	@Inject
	private BCryptPasswordEncoder bCryptPasswordEncoder;
	
	
	// 회원 목록
	@GetMapping("/list")
	public void getMemberList(Model model) throws Exception {
		List<MemberVO> mbList = adminMemberService.getMemberList();
		model.addAttribute("mbList", mbList);
	}
	
	// 비회원 목록
	@GetMapping("/nonlist")
	public void getNonMemberList(Model model) throws Exception {
		List<MemberVO> nonList = adminMemberService.getNonMemberList();
		model.addAttribute("nonList", nonList);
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
	
	// 회원 정보 수정 : 화면 처리
	@GetMapping("/modify")
	public void modify(@RequestParam("mb_id") String mb_id, Model model) throws Exception {
		MemberVO memberVO = userMemberService.getMemberOne(mb_id);
		model.addAttribute("modify", memberVO);
	}
	
	// 회원 정보 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(MemberVO memberVO) throws Exception {
		int result = userMemberService.modify(memberVO);
		String url = null;

		if (result != 0) {
			url = "/admin/member/list";
		} else {
			url = "/admin/member/modify_ng";
		}
		
		return url;
	}
	
	// 회원 삭제 : 화면 처리
	@GetMapping("/delete")
	public void delete(@RequestParam("mb_id") String mb_id, Model model) throws Exception {
		MemberVO memberVO = userMemberService.getMemberOne(mb_id);
		model.addAttribute("delete", memberVO);
	}
	
	// 회원 삭제 : 데이터 처리
	@PostMapping("/delete")
	public String delete(MemberVO memberVO) throws Exception {
		userMemberService.delete(memberVO.getMb_id());
		return "redirect:/admin/member/nonlist";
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
			url = "redirect:/admin/member/list";
		} else { // 비밀번호 재설정 실패
			rttr.addFlashAttribute("reset_pwd", false);
			url = "redirect:/admin/member/resetpwd";
		}
		
		return url;
	}
	
	// 회원 복원
	@GetMapping("/restore")
	public String restore(@RequestParam("mb_id") String mb_id) throws Exception {
		int result = adminMemberService.restore(mb_id);
		String url = null;
		
		if (result != 0) {
			url = "redirect:/admin/member/list";
		} else {
			url = "redirect:/admin/member/nonlist";
		}
		
		return url;
	}

}