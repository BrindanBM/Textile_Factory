package com.textile.factory.repository;

import com.textile.factory.entity.DailyData;
import com.textile.factory.entity.DailyDataId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface DailyDataRepository extends JpaRepository<DailyData, DailyDataId> {

    List<DailyData> findByIdLoomId(Integer loomId);

    List<DailyData> findByIdDataDate(LocalDate dataDate);

    List<DailyData> findByIdLoomIdAndIdDataDateBetween(Integer loomId, LocalDate from, LocalDate to);
}
