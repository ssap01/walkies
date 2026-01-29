package org.walkies.board;

import javax.inject.Inject;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.walkies.board.ReplyService;
import org.walkies.board.ReplyVO;

@Controller
@RequestMapping("/board/reply/*")
public class ReplyController {
	
	@Inject
	private ReplyService replyService;
	
	
	// 댓글 작성
	@PostMapping("/write")
	public String write(ReplyVO rvo) throws Exception {
		replyService.write(rvo);
		return "redirect:/board/view?bno="+rvo.getBno();
	}
	
	// 댓글 수정 : 화면 처리
	@GetMapping("/modify")
	public void modify(@RequestParam("bno") int bno, @RequestParam("rno") int rno, Model model) throws Exception {
		ReplyVO rvo = new ReplyVO();
		rvo.setBno(bno);
		rvo.setRno(rno);
		
		ReplyVO reply = replyService.getReplyOne(rvo);
		model.addAttribute("reply", reply);
	}
	
	// 댓글 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(ReplyVO rvo) throws Exception {
		replyService.modify(rvo);
		return "redirect:/board/view?bno="+rvo.getBno();
	}
	
	// 댓글 삭제
	@GetMapping("/delete")
	public String delete(@RequestParam("bno") int bno, @RequestParam("rno") int rno) throws Exception {
		ReplyVO rvo = new ReplyVO();
		rvo.setBno(bno);
		rvo.setRno(rno);
		replyService.delete(rvo);
		return "redirect:/board/view?bno="+rvo.getBno();
	}
	
}