package com.textile.factory.repository;

import com.textile.factory.entity.DailyData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface DailyDataRepository extends JpaRepository<DailyData, Integer> {

    List<DailyData> findByLoomId(Integer loomId);

    List<DailyData> findByDataDate(LocalDate dataDate);

    List<DailyData> findByLoomIdAndDataDateBetween(Integer loomId, LocalDate from, LocalDate to);

    /**
     * Total sarees woven on one day across all looms (0 if nothing was entered).
     * Selects only the sum, so it does not depend on how the table's key is mapped.
     */
    @Query("select coalesce(sum(d.sareeCount), 0) from DailyData d where d.dataDate = :date")
    int sumSareeCountOn(@Param("date") LocalDate date);
}
