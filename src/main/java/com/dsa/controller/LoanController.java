package com.dsa.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.dsa.model.Agent;
import com.dsa.model.LoanApplication;
import com.dsa.model.LoanProduct;
import com.dsa.service.LoanService;

import jakarta.servlet.http.HttpSession;

@Controller
public class LoanController {

	private final LoanService loanService;

	public LoanController(LoanService loanService) {
		this.loanService = loanService;
	}

	private Agent currentAgent(HttpSession session) {
		return (Agent) session.getAttribute("agent");
	}

	// ---------- agent pages ----------

	@GetMapping("/dashboard")
	public String dashboard(HttpSession session, Model model) {
		Agent agent = currentAgent(session);
		if (agent == null) {
			return "redirect:/login";
		}

		List<LoanApplication> list = loanService.getByAgent(agent.getId());

		long approved = list.stream().filter(a -> "APPROVED".equals(a.getStatus())).count();
		long pending = list.stream().filter(a -> "PENDING".equals(a.getStatus())).count();
		long rejected = list.stream().filter(a -> "REJECTED".equals(a.getStatus())).count();
		double commission = list.stream().mapToDouble(LoanApplication::getCommission).sum();

		model.addAttribute("total", list.size());
		model.addAttribute("approved", approved);
		model.addAttribute("pending", pending);
		model.addAttribute("rejected", rejected);
		model.addAttribute("commission", commission);
		model.addAttribute("recent", list.stream().limit(5).toList());
		return "dashboard";
	}

	@GetMapping("/products")
	public String products(Model model) {
		model.addAttribute("products", loanService.getAllProducts());
		return "products";
	}

	@GetMapping("/apply")
	public String applyPage(@RequestParam(required = false) Integer productId,
			HttpSession session, Model model) {
		if (currentAgent(session) == null) {
			return "redirect:/login";
		}
		model.addAttribute("products", loanService.getAllProducts());
		model.addAttribute("selectedId", productId);
		return "apply";
	}

	@PostMapping("/apply")
	public String applySubmit(@ModelAttribute LoanApplication app, HttpSession session,
			RedirectAttributes ra) {
		Agent agent = currentAgent(session);
		if (agent == null) {
			return "redirect:/login";
		}

		LoanProduct product = loanService.getProduct(app.getLoanProductId());

		if (product == null || app.getAmount() <= 0 || app.getTenureMonths() <= 0) {
			ra.addFlashAttribute("error", "Please enter valid loan details.");
			return "redirect:/apply";
		}
		if (app.getAmount() > product.getMaxAmount()) {
			ra.addFlashAttribute("error", "Amount is above the maximum limit for " + product.getName() + ".");
			return "redirect:/apply";
		}

		loanService.apply(app, product, agent.getId());
		ra.addFlashAttribute("success", "Application submitted for " + app.getApplicantName() + ".");
		return "redirect:/applications";
	}

	@GetMapping("/applications")
	public String myApplications(HttpSession session, Model model) {
		Agent agent = currentAgent(session);
		if (agent == null) {
			return "redirect:/login";
		}
		model.addAttribute("applications", loanService.getByAgent(agent.getId()));
		return "applications";
	}

	// ---------- EMI calculator (public) ----------

	@GetMapping("/emi")
	public String emi(@RequestParam(required = false) Double amount,
			@RequestParam(required = false) Double rate,
			@RequestParam(required = false) Integer months, Model model) {

		if (amount != null && rate != null && months != null && amount > 0 && months > 0) {
			double emi = loanService.calculateEmi(amount, rate, months);
			double totalPayment = emi * months;
			model.addAttribute("emi", emi);
			model.addAttribute("totalPayment", totalPayment);
			model.addAttribute("totalInterest", totalPayment - amount);
			model.addAttribute("amount", amount);
			model.addAttribute("rate", rate);
			model.addAttribute("months", months);
		}
		return "emi";
	}

	// ---------- admin pages ----------

	@GetMapping("/admin")
	public String admin(HttpSession session, Model model) {
		Agent agent = currentAgent(session);
		if (agent == null || !"ADMIN".equals(agent.getRole())) {
			return "redirect:/login";
		}
		model.addAttribute("applications", loanService.getAllApplications());
		return "admin";
	}

	@PostMapping("/admin/status")
	public String updateStatus(@RequestParam int id, @RequestParam String status, HttpSession session) {
		Agent agent = currentAgent(session);
		if (agent == null || !"ADMIN".equals(agent.getRole())) {
			return "redirect:/login";
		}
		loanService.updateStatus(id, status);
		return "redirect:/admin";
	}
}
