package com.textile.factory.repository;

import com.textile.factory.entity.Design;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DesignRepository extends JpaRepository<Design, Integer> {

    boolean existsByDesignNameIgnoreCase(String designName);

    boolean existsByDesignNameIgnoreCaseAndDesignIdNot(String designName, Integer designId);
}
