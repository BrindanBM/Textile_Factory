package com.textile.factory.repository;

import com.textile.factory.entity.SareeStock;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface SareeStockRepository extends JpaRepository<SareeStock, Integer> {

    /**
     * Adds {@code delta} (can be negative) to the stock count of a design in a single
     * UPDATE statement, so concurrent entries don't overwrite each other.
     *
     * @return number of rows updated (0 if there is no stock row for this design yet)
     */
    @Modifying(clearAutomatically = true, flushAutomatically = true)
    @Query("update SareeStock s set s.sareeCount = s.sareeCount + :delta where s.designId = :designId")
    int addToCount(@Param("designId") Integer designId, @Param("delta") int delta);
}
