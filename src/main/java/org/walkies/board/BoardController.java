package org.walkies.board;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.walkies.admin.staff.AdminStaffVO;
import org.walkies.domain.ItemVO;
import org.walkies.domain.MemberVO;

@Controller
@RequestMapping("/board/*")
public class BoardController {
	
	@Inject
	private BoardService boardService;
	
	@Inject
	private ReplyService replyService;
	
	
	// 게시물 목록
	@GetMapping("/list")
	public void getBoardList(Model model) throws Exception {
		List<BoardVO> list = boardService.getBoardList();
		int count = boardService.getCount();
		model.addAttribute("list", list);
		model.addAttribute("count", count);
	}
	
	// 게시물 조회
	@GetMapping("/view")
	public void getBoardOne(@RequestParam("bno") int bno, Model model) throws Exception {
		boardService.upCount(bno); // 게시물 조회수 증가
		BoardVO bvo = boardService.getBoardOne(bno);
		
		List<ReplyVO> replyList = replyService.getReplyList(bno);
		
		model.addAttribute("bvo", bvo);
		model.addAttribute("replyList", replyList);
	}
	
	// 게시물 등록 : 화면 처리
	@GetMapping("/register")
	public String register(HttpSession session) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		AdminStaffVO adminStaffVO = (AdminStaffVO) session.getAttribute("staff");
		String url = null;
		
		if (memberVO != null || adminStaffVO != null) {
			url = "/board/register";
		} else {
			url = "/board/session_no";
		}
		
		return url;
	}
	
	// 게시물 등록 : 데이터 처리
	@PostMapping("/register")
	public String register(BoardVO bvo) throws Exception {
		boardService.register(bvo);
		return "redirect:/board/list";
	}
	
	// 게시물 수정 : 화면 처리
	@GetMapping("/update")
	public void update(@RequestParam("bno") int bno, Model model) throws Exception {
		BoardVO bvo = boardService.getBoardOne(bno);
		model.addAttribute("update", bvo);
	}
	
	// 게시물 수정 : 데이터 처리
	@PostMapping("/update")
	public String update(BoardVO bvo) throws Exception {
		boardService.update(bvo);
		return "redirect:/board/view?bno="+bvo.getBno();
	}
	
	// 게시물 삭제
	@GetMapping("/delete")
	public String delete(@RequestParam("bno") int bno) throws Exception {
		boardService.delete(bno);
		return "redirect:/board/list";
	}
	
}