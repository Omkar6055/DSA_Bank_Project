package com.dsa.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.dsa.model.Agent;

@Repository
public interface AgentRepo extends JpaRepository<Agent, Integer> {

	Agent findByUsernameAndPassword(String username, String password);

	boolean existsByUsername(String username);
}
