package org.walkies.admin.hope;

import java.util.List;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.walkies.admin.item.AdminItemService;
import org.walkies.admin.staff.AdminStaffVO;
import org.walkies.domain.HopeItemDTO;
import org.walkies.domain.HopeItemVO;
import org.walkies.domain.ItemVO;
import org.walkies.util.UploadFileService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

@Controller
@RequestMapping("/admin/hope/*")
public class AdminHopeController {
	
	@Inject
	private AdminHopeService adminHopeService;
	
	@Inject
	private AdminItemService adminItemService;
	
	@Inject
	private UploadFileService uploadFileService;
	
	
	// 희망 용품 요청 목록
	@GetMapping("/list")
	public String getHopeItemList(HttpSession session, Model model) throws Exception {
		AdminStaffVO adminStaffVO = (AdminStaffVO) session.getAttribute("staff");
		String url = null;
		
		if (adminStaffVO != null) {
			List<HopeItemDTO> hopeItemList = adminHopeService.getHopeItemList();
			model.addAttribute("hopeItemList", hopeItemList);
			url = "/admin/hope/list";
		} else {
			url = "/admin/hope/session_no";
		}
		
		return url;
	}
	
	// 희망 용품 요청 신규 용품 등록 : 화면 처리
	@GetMapping("/register")
	public String register(@RequestParam("hi_name") String hi_name,
			@RequestParam("hi_brand") String hi_brand,
			@RequestParam("hi_manufacturer") String hi_manufacturer,
			@RequestParam("hi_year") String hi_year,
			HopeItemVO hopeItemVO, HttpSession session, Model model) throws Exception {
		AdminStaffVO adminStaffVO = (AdminStaffVO) session.getAttribute("staff");
		String url = null;
		
		if (adminStaffVO != null) {
			hopeItemVO.setHi_name(hi_name);
			hopeItemVO.setHi_brand(hi_brand);
			hopeItemVO.setHi_manufacturer(hi_manufacturer);
			hopeItemVO.setHi_year(hi_year);
			
			model.addAttribute("hopeItemVO", hopeItemVO);
			
			url = "/admin/hope/register";
		} else {
			url = "/admin/hope/session_no";
		}
		
		return url;
	}
	
	// 희망 용품 요청 신규 용품 등록 : 데이터 처리
	@PostMapping("/register")
	public String register(ItemVO itemVO, @RequestParam("file") MultipartFile file, HttpSession session) throws Exception {
		AdminStaffVO adminStaffVO = (AdminStaffVO) session.getAttribute("staff");
		String url = null;
		int result = 0;
		
		if (adminStaffVO != null) {
			if (!file.getOriginalFilename().equals("")) { // 첨부 파일을 첨부한 경우
				String attachFile = uploadFileService.upload(file);
				if (attachFile != null) { // 첨부 파일이 서버에 저장 O
					itemVO.setIm_thumbnail(attachFile);
				}
				
				result = adminItemService.register(itemVO);
					
				if (result != 0) { // 희망 용품 등록 성공
					url = "/admin/hope/register_ok";
				} else { // 희망 용품 등록 실패
					url = "/admin/hope/register_ng";
				}
			} else { // 첨부 파일을 첨부하지 않은 경우
				itemVO.setIm_thumbnail("attach.jpg");
				result = adminItemService.register(itemVO);
					
				if (result != 0) { // 희망 용품 등록 성공
					url = "/admin/hope/register_ok";
				} else { // 희망 용품 등록 실패
					url = "/admin/hope/register_ng";
				}
			}
		} else {
			url = "/admin/hope/session_no";
		}
		
		return url;
	}
	
	// 용품 입고 처리
	@GetMapping("/setStock")
	public String setStock(@RequestParam("hi_no") int hi_no, HttpSession session) throws Exception {
		AdminStaffVO adminStaffVO = (AdminStaffVO) session.getAttribute("staff");
		String url = null;
		int result = 0;
		
		if (adminStaffVO != null) {
			result = adminHopeService.setStock(hi_no);
			
			if (result !=0) {
				url = "/admin/hope/set_stock_ok";
			} else {
				url = "/admin/hope/set_stock_ng";
			}
		} else {
			url = "/admin/hope/session_no";
		}
		
		return url;
	}

}