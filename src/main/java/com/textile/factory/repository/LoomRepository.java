package com.textile.factory.repository;

import com.textile.factory.entity.Loom;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LoomRepository extends JpaRepository<Loom, Integer> {

    List<Loom> findByUserId(Integer userId);

    List<Loom> findByDesignId(Integer designId);
}
