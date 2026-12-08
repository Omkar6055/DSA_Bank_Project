package com.dsa.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.dsa.model.LoanProduct;

@Repository
public interface LoanProductRepo extends JpaRepository<LoanProduct, Integer> {
}
