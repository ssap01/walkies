package org.walkies.admin.rental;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.walkies.domain.MemberVO;
import org.walkies.domain.RentalItemDTO;

@Controller
@RequestMapping("/admin/rental/*")
public class AdminRentalController {
	
	@Inject
	private AdminRentalService adminRentalService;
	
	
	// 용품 대여 목록
	@GetMapping("/list")
	public void getItemRentalList(Model model) throws Exception {
		List<RentalItemDTO> rentalList = adminRentalService.getItemRentalList();
		model.addAttribute("rentalList", rentalList);
	}
	
	// 용품 대여 반납
	@GetMapping("/return")
	public String setRentalReturn(@RequestParam("ri_no") int ri_no, @RequestParam("im_no") int im_no) throws Exception {
		adminRentalService.setRentalReturn(ri_no, im_no);
		return "/admin/rental/rental_return";
	}

}