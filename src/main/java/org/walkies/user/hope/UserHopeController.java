package org.walkies.user.hope;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.walkies.domain.HopeItemVO;
import org.walkies.domain.MemberVO;

@Controller
@RequestMapping("/user/hope/*")
public class UserHopeController {
	
	@Inject
	private UserHopeService userHopeService;
	
	
	// 희망 용품 요청 : 화면처리
	@GetMapping("/register")
	public String register(HttpSession session) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			url = "/user/hope/register";
		} else {
			url = "/user/hope/session_no";
		}
		
		return url;
	}
	
	// 희망 용품 요청 : 데이터처리
	@PostMapping("/register")
	public String register(HopeItemVO hopeItemVO, HttpSession session) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			int result = userHopeService.register(hopeItemVO);
			
			if (result != 0) {
				url = "/user/hope/register_ok";
			} else {
				url = "/user/hope/register_ng";
			}
		} else {
			url = "/user/hope/session_no";
		}
		
		return url;
	}
	
	// 희망 용품 목록
	@GetMapping("/list")
	public String getHopeItemList(HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			List<HopeItemVO> hopeItemList = userHopeService.getHopeItemList(memberVO.getMb_id());
			model.addAttribute("hopeItemList", hopeItemList);
			url = "/user/hope/list";
		} else {
			url = "/user/hope/session_no";
		}
		
		return url;
	}

}