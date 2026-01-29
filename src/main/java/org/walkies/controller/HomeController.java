package org.walkies.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
	
	@GetMapping("/")
	// 스프링 프로젝트가 웹 서버에서 실행될 때 요청 URL(http://localhost:8080)을 매핑한다.
	public String home() {
		return "redirect:/user/";
		// 사용자 URL 요청이 '/'이면 '/user'로 재전송하면 UserHomeController로 매핑된다.
	}
	
}