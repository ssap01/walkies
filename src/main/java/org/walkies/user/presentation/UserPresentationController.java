package org.walkies.user.presentation;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/user/presentation/*")
public class UserPresentationController {

	@GetMapping("/walkingspots")
	public void walkingspots() throws Exception {}

	@GetMapping("/walking")
	public void walking() throws Exception {}

	@GetMapping("/supplies")
	public void supplies() throws Exception {}
	
	@GetMapping("/registration")
	public void registration() throws Exception {}
	
	@GetMapping("/health")
	public void health() throws Exception {}

}