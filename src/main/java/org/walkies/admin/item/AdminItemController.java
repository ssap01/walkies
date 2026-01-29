package org.walkies.admin.item;

import java.util.List;

import javax.inject.Inject;

import org.walkies.admin.staff.AdminStaffVO;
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
@RequestMapping("/admin/item/*")
public class AdminItemController {
	
	@Inject // 스프링 IoC 컨테이너에서 AdminItemService 객체를 주입한다.(용품 CRUD 처리)
	private AdminItemService adminItemService;
	
	@Inject // 스프링 IoC 컨테이너에서 UploadFileService 객체를 주입한다.(첨부 파일 업로드 처리)
	private UploadFileService uploadFileService;
	
	
	// 용품 등록 : 화면 처리
	@GetMapping("/register")
	public void register() throws Exception {}
	
	// 용품 등록 : 데이터 처리
	@PostMapping("/register")
	public String register(ItemVO itemVO, @RequestParam("file") MultipartFile file) throws Exception {
		// ① ItemVO 객체로 입력폼에 입력한 값을 수집한다.(<input type="file"> 제외)
		// ② 첨부 파일 업로드(서버에 저장)를 위해 file 입력폼(<input type="file">)에서 지정한 첨부 파일명을 얻기위해 @RequestParam(하나의 값만 전달받을 때 사용)을 사용한다. MultipartFile에는 첨부 파일이 저장되어 있으며, 클라이언트에서 첨부 파일을 서버에 전송하기 위해 MultipartFile을 사용한다.
		String url = null;
		int result = 0;
		
		if (!file.getOriginalFilename().equals("")) { // 첨부 파일을 첨부한 경우
			String attachFile = uploadFileService.upload(file);
			// upload()에 file(첨부 파일)을 전달하여 첨부 파일 업로드 수행이 성공하면 '업로드한 랜덤 첨부 파일명'을 얻고, 실패하면 null을 얻는다.
			if (attachFile != null) { // 첨부 파일이 서버에 저장 O
				itemVO.setIm_thumbnail(attachFile);
				// 랜덤 첨부 파일명(attachFile)을 ItemVO의 인스턴스 변수 im_thumbnail에 설정한다.
			}
			
			result = adminItemService.register(itemVO);
			// 용품 정보(ItemVO 객체)를 tbl_item 테이블에 저장하기 위해 AdminItemService 객체의 register(ItemVO itemVO)로 용품 정보를 전달한다.
				
			if (result != 0) { // 용품 등록 성공
				url = "redirect:/admin/item/register_ok";
			} else { // 용품 등록 실패
				url = "redirect:/admin/item/register_ng";
			}
		} else { // 첨부 파일을 첨부하지 않은 경우
			itemVO.setIm_thumbnail("attach.jpg");
			result = adminItemService.register(itemVO);
				
			if (result != 0) { // 용품 등록 성공
				url = "redirect:/admin/item/register_ok";
			} else { // 용품 등록 실패
				url = "redirect:/admin/item/register_ng";
			}
		}
		
		return url;
	}
	
	// 용품 목록
	@GetMapping("/list")
	public void getItemList(Model model) throws Exception {
		// 메소드의 매개변수에 클래스형으로 변수 선언하면 객체가 자동 수집된다.(Model 객체 자동 수집)
		List<ItemVO> itemList = adminItemService.getItemList();
		model.addAttribute("itemList", itemList);
		// Model 객체의 addAttribute()는 첫번째 매개값 : '이름', 두번째 매개값 : '전달값'이다.
		// Model은 View(JSP)로 'itemList'라는 이름으로 용품 목록(itemList)을 자동 전달한다.
		// list.jsp에서는 itemList 이름으로 용품 목록을 사용한다.
	}
	
	// 미전시 용품 목록
	@GetMapping("/unable_list")
	public void getUnableList(Model model) throws Exception {
		List<ItemVO> itemList = adminItemService.getUnableList();
		model.addAttribute("itemList", itemList);
	}

	
	// 용품 수정 : 화면 처리
	@GetMapping("/modify")
	public void modify(@RequestParam("im_no") int im_no, Model model) throws Exception {
		ItemVO itemVO = adminItemService.getItemOne(im_no);
		model.addAttribute("modify", itemVO);
	}
	
	// 용품 수정 : 데이터 처리
	@PostMapping("/modify")
	public String modify(ItemVO itemVO, @RequestParam("file") MultipartFile file) throws Exception {
		String url = null;
		int result = 0;
		
		if (!file.getOriginalFilename().equals("")) { // 첨부 파일을 첨부한 경우
			String attachFile = uploadFileService.upload(file);
			// 첨부 파일 업로드 성공 : attachFile 변수에는 '랜덤한 첨부 파일명'이 저장된다.
			// 첨부 파일 업로드 실패 : attachFile 변수에는 'null' 이 저장된다.
			if (attachFile != null) { // 첨부 파일 업로드 성공
				itemVO.setIm_thumbnail(attachFile);
				// 랜덤 첨부 파일명(attachFile)을 ItemVO의 인스턴스 변수 im_thumbnail에 설정한다.
			}
			
			result = adminItemService.modify(itemVO);
				
			if (result != 0) { // 용품 수정 성공
				url = "redirect:/admin/item/modify_ok";
			} else { // 용품 수정 실패
				url = "redirect:/admin/item/modify_ng";
			}
		} else { // 첨부 파일을 첨부하지 않은 경우
			result = adminItemService.modify(itemVO);
				
			if (result != 0) { // 용품 수정 성공
				url = "redirect:/admin/item/modify_ok";
			} else { // 용품 수정 실패
				url = "redirect:/admin/item/modify_ng";
			}
		}
		
		return url;
	}
	
	
	// 용품 삭제
	@GetMapping("/delete")
	public String delete(@RequestParam("im_no") int im_no) throws Exception {
		int result = adminItemService.delete(im_no);
		String url = null;
		
		if (result != 0) {
			url = "redirect:/admin/item/delete_ok";
		} else {
			url = "redirect:/admin/item/delete_ng";
		}
		
		return url;
	}
	
	
	// 용품 전시 설정
	@GetMapping("/rental_able")
	public String setRentalAble(@RequestParam("im_no") int im_no) throws Exception {
		int result = adminItemService.setRentalAble(im_no);
		String url = null;
		
		if (result != 0) {
			url = "redirect:/admin/item/list";
		} else {
			url = "redirect:/admin/item/unable_list";
		}
		
		return url;
	}

}