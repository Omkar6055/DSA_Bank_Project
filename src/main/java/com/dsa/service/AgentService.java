package com.dsa.service;

import org.springframework.stereotype.Service;

import com.dsa.model.Agent;
import com.dsa.repo.AgentRepo;

@Service
public class AgentService {

	private final AgentRepo agentRepo;

	public AgentService(AgentRepo agentRepo) {
		this.agentRepo = agentRepo;
	}

	public Agent login(String username, String password) {
		return agentRepo.findByUsernameAndPassword(username, password);
	}

	public boolean usernameExists(String username) {
		return agentRepo.existsByUsername(username);
	}

	public Agent save(Agent agent) {
		return agentRepo.save(agent);
	}
}
