package com.dsa.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.dsa.model.Agent;
import com.dsa.service.AgentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

	private final AgentService agentService;

	public AuthController(AgentService agentService) {
		this.agentService = agentService;
	}

	@GetMapping("/")
	public String indexPage() {
		return "index";
	}

	@GetMapping("/login")
	public String loginPage() {
		return "login";
	}

	@PostMapping("/login")
	public String login(@RequestParam String username, @RequestParam String password,
			HttpSession session, Model model) {

		Agent agent = agentService.login(username, password);

		if (agent == null) {
			model.addAttribute("error", "Invalid username or password");
			return "login";
		}

		session.setAttribute("agent", agent);
		return "ADMIN".equals(agent.getRole()) ? "redirect:/admin" : "redirect:/dashboard";
	}

	@GetMapping("/register")
	public String registerPage() {
		return "register";
	}

	@PostMapping("/register")
	public String register(@ModelAttribute Agent agent, Model model) {

		if (agentService.usernameExists(agent.getUsername())) {
			model.addAttribute("error", "Username already taken. Choose another one.");
			return "register";
		}

		agent.setId(0);
		agent.setRole("AGENT");
		agentService.save(agent);

		model.addAttribute("success", "Registration successful. Please log in.");
		return "login";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}
}
