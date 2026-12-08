package com.dsa.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.dsa.model.LoanApplication;
import com.dsa.model.LoanProduct;
import com.dsa.repo.LoanApplicationRepo;
import com.dsa.repo.LoanProductRepo;

@Service
public class LoanService {

	private final LoanProductRepo productRepo;
	private final LoanApplicationRepo applicationRepo;

	public LoanService(LoanProductRepo productRepo, LoanApplicationRepo applicationRepo) {
		this.productRepo = productRepo;
		this.applicationRepo = applicationRepo;
	}

	public List<LoanProduct> getAllProducts() {
		return productRepo.findAll();
	}

	public LoanProduct getProduct(int id) {
		return productRepo.findById(id).orElse(null);
	}

	// EMI = P * r * (1+r)^n / ((1+r)^n - 1), r = yearly rate / 12 / 100
	public double calculateEmi(double principal, double yearlyRate, int months) {
		double r = yearlyRate / 12 / 100;
		if (r == 0) {
			return Math.round(principal / months * 100.0) / 100.0;
		}
		double pow = Math.pow(1 + r, months);
		double emi = principal * r * pow / (pow - 1);
		return Math.round(emi * 100.0) / 100.0;
	}

	public LoanApplication apply(LoanApplication app, LoanProduct product, int agentId) {
		app.setId(0);
		app.setAgentId(agentId);
		app.setLoanProductName(product.getName());
		app.setEmi(calculateEmi(app.getAmount(), product.getInterestRate(), app.getTenureMonths()));
		app.setStatus("PENDING");
		app.setCommission(0);
		app.setApplyDate(LocalDate.now());
		return applicationRepo.save(app);
	}

	public List<LoanApplication> getByAgent(int agentId) {
		return applicationRepo.findByAgentIdOrderByIdDesc(agentId);
	}

	public List<LoanApplication> getAllApplications() {
		return applicationRepo.findAllByOrderByIdDesc();
	}

	// Commission is earned only when the application is approved
	public void updateStatus(int id, String status) {
		LoanApplication app = applicationRepo.findById(id).orElse(null);
		if (app == null) {
			return;
		}
		app.setStatus(status);
		if ("APPROVED".equals(status)) {
			LoanProduct p = getProduct(app.getLoanProductId());
			double percent = (p == null) ? 0 : p.getCommissionPercent();
			app.setCommission(app.getAmount() * percent / 100);
		} else {
			app.setCommission(0);
		}
		applicationRepo.save(app);
	}
}
