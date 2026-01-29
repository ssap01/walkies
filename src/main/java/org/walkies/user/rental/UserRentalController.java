package org.walkies.user.rental;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.walkies.admin.item.AdminItemService;
import org.walkies.domain.ItemVO;
import org.walkies.domain.MemberVO;
import org.walkies.domain.RentalItemDTO;
import org.walkies.domain.RentalItemVO;
import org.walkies.reply.item.ReplyItemService;
import org.walkies.reply.item.ReplyItemVO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/user/rental/*")
public class UserRentalController {
	
	@Inject
	private AdminItemService adminItemService;
	
	@Inject
	private UserRentalService userRentalService;
	
	@Inject
	private ReplyItemService replyItemService;
	
	
	// 용품 목록
	@GetMapping("/list")
	public String getItemList(HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			List<ItemVO> itemList = adminItemService.getItemList();
			model.addAttribute("itemList", itemList);
			url = "/user/rental/list";
		} else {
			url = "/user/rental/session_no";
		}
		
		return url;
	}
	
	// 용품 조회
	@GetMapping("/view")
	public String getItemOne(@RequestParam("im_no") int im_no, HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			ItemVO itemVO = adminItemService.getItemOne(im_no);
			model.addAttribute("item", itemVO);
			
			// 용품 댓글 목록
			List<ReplyItemVO> replyList = replyItemService.getReplyList(im_no);
			model.addAttribute("replyList", replyList);
			
			url = "/user/rental/view";
		} else {
			url = "/user/rental/session_no";
		}
		
		return url;
	}
	
	// 용품 대여 : 화면 처리
	@GetMapping("/register")
	public String register(@RequestParam("im_no") int im_no, HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			ItemVO itemVO = adminItemService.getItemOne(im_no);
			model.addAttribute("item", itemVO);
			url = "/user/rental/register";
		} else {
			url = "/user/rental/session_no";
		}
		
		return url;
	}
	
	// 용품 대여 : 데이터 처리
	@PostMapping("/register")
	public String register(RentalItemVO rentalItemVO, HttpSession session) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			userRentalService.register(rentalItemVO);
			url = "/user/rental/register_ok";
		} else {
			url = "/user/rental/session_no";
		}
		
		return url;
	}
	
	// 용품 대여 목록
	@GetMapping("/rental_list")
	public String getItemRentalList(HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			List<RentalItemDTO> itemList = userRentalService.getItemRentalList(memberVO.getMb_id());
			model.addAttribute("itemList", itemList);
			url = "/user/rental/rental_list";
		} else {
			url = "/user/rental/session_no";
		}
		
		return url;
	}

}