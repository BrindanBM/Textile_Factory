package com.textile.factory.repository;

import com.textile.factory.entity.DailyData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface DailyDataRepository extends JpaRepository<DailyData, Integer> {

    List<DailyData> findByLoomId(Integer loomId);

    List<DailyData> findByDataDate(LocalDate dataDate);

    List<DailyData> findByLoomIdAndDataDateBetween(Integer loomId, LocalDate from, LocalDate to);
}
