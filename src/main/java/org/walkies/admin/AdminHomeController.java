package org.walkies.admin;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.walkies.admin.hope.AdminHopeService;
import org.walkies.admin.rental.AdminRentalService;
import org.walkies.domain.HopeItemDTO;
import org.walkies.domain.RentalItemDTO;

@Controller
public class AdminHomeController {
	
	@Inject
	private AdminService adminService;
	
	@Inject
	private AdminRentalService adminRentalService;
	
	@Inject
	private AdminHopeService adminHopeService;
	
	
	@GetMapping("/admin") // http://localhost:8080/admin(/admin) URL 요청을 매핑한다.
	public String home(Model model) throws Exception {
		
		int mb_total = adminService.getMemberCnt(); // 전체 회원 개수를 얻는다.
		int m_cnt = adminService.getGenderCnt("m"); // 남자 회원의 개수를 얻는다.
		int w_cnt = adminService.getGenderCnt("w"); // 여자 회원의 개수를 얻는다.
		
		model.addAttribute("mb_total", mb_total);
		model.addAttribute("m_cnt", m_cnt);
		model.addAttribute("w_cnt", w_cnt);
		
		List<RentalItemDTO> rentalList = adminRentalService.getItemRentalList();
		model.addAttribute("rentalList", rentalList);
		
		List<HopeItemDTO> hopeItemList = adminHopeService.getHopeItemList();
		model.addAttribute("hopeItemList", hopeItemList);
		
		return "admin/index"; // WEB-INF/views/admin/index.jsp를 브라우저에 출력한다.
	}

}