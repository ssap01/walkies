package org.walkies.user.pet;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.walkies.admin.staff.AdminStaffVO;
import org.walkies.domain.ItemVO;
import org.walkies.domain.MemberVO;

@Controller
@RequestMapping("/user/pet/*")
public class UserPetController {

	@Inject
	private UserPetService userPetService;
	

	@GetMapping("/register")
	public String register(Model model, HttpSession session) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			// petList 조회
			List<PetVO> petList = userPetService.getPetList(memberVO.getMb_id());
			model.addAttribute("petList", petList);
			url = "/user/pet/register";
		} else {
			url = "/user/hope/session_no";
		}
		
		return url;
	}
	
	@PostMapping("/register")
	public String register(PetVO petVO, Model model) throws Exception {
        userPetService.register(petVO);
        
        // 등록 후 다시 같은 페이지 GET 호출
        return "redirect:/user/pet/register";
	}
	
	
	
	// 마이펫 수정 : 화면 처리
	@GetMapping("/modify")
	public void modify(@RequestParam("pet_no") int pet_no, Model model) throws Exception {
		PetVO petVO = userPetService.getPetOne(pet_no);
		model.addAttribute("modify", petVO);
	}
	
	// 마이펫 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(PetVO petVO, HttpSession session, Model model) throws Exception {
		MemberVO memberVO = (MemberVO) session.getAttribute("member");
		String url = null;
		
		if (memberVO != null) {
			userPetService.modify(petVO);
			List<PetVO> petList = userPetService.getPetList(memberVO.getMb_id());
			model.addAttribute("petList", petList);
			url = "redirect:/user/pet/register";
		} else {
			url = "/user/hope/session_no";
		}
		
	    return url;
	}
	
	
	
	// 마이펫 삭제
	@GetMapping("/delete")
	public String delete(@RequestParam("pet_no") int pet_no) throws Exception {
		int result = userPetService.delete(pet_no);
		String url = null;
		
		if (result != 0) {
			url = "redirect:/user/pet/register";
		} else {
			url = "/user/pet/delete_ng";
		}
		
		return url;
	}

}




















