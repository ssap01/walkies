package org.walkies.reply.item;

import javax.inject.Inject;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/reply/item/*")
public class ReplyItemController {
	
	@Inject
	private ReplyItemService replyItemService;
	
	
	// 용품 댓글 등록
	@PostMapping("/register")
	public String register(ReplyItemVO replyItemVO) throws Exception {
		replyItemService.register(replyItemVO);
		
		return "redirect:/user/rental/view?im_no=" + replyItemVO.getIm_no();
	}

	
	// ★ 댓글 목록은 용품 조회(UserRentalController)에서 처리
	
	
	// 댓글 수정 : 화면 처리
	@GetMapping("/modify")
	public String getModify(@RequestParam("re_no") int re_no, @RequestParam("im_no") int im_no, Model model) throws Exception {
		ReplyItemVO replyItemVO = new ReplyItemVO();
		replyItemVO.setRe_no(re_no);
		replyItemVO.setIm_no(im_no);
		
		ReplyItemVO dbReplyItemVO = replyItemService.getReplyItemOne(replyItemVO);
		model.addAttribute("replyItemVO", dbReplyItemVO);
		
		return "/reply/modify";
	}
	
	// 댓글 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(ReplyItemVO replyItemVO) throws Exception {
		replyItemService.modify(replyItemVO);

		return "redirect:/user/rental/view?im_no="+replyItemVO.getIm_no();
	}
	
	// 댓글 삭제
	@GetMapping("/delete")
	public String postDelete(@RequestParam("re_no") int re_no, @RequestParam("im_no") int im_no) throws Exception {
		ReplyItemVO replyItemVO = new ReplyItemVO();
		replyItemVO.setRe_no(re_no);
		replyItemVO.setIm_no(im_no);
		
		replyItemService.delete(replyItemVO);

		return "redirect:/user/rental/view?im_no="+im_no;
	}

}