package com.dsa.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.dsa.model.LoanApplication;

@Repository
public interface LoanApplicationRepo extends JpaRepository<LoanApplication, Integer> {

	List<LoanApplication> findByAgentIdOrderByIdDesc(int agentId);

	List<LoanApplication> findAllByOrderByIdDesc();
}
