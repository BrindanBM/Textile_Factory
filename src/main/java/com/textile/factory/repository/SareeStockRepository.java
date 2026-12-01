package com.textile.factory.repository;

import com.textile.factory.entity.SareeStock;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SareeStockRepository extends JpaRepository<SareeStock, Integer> {
}
