package com.textile.factory.controller;

import com.textile.factory.entity.DailyData;
import com.textile.factory.repository.DailyDataRepository;
import com.textile.factory.service.DailyDataService;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/daily-data")
public class DailyDataController {

    private final DailyDataRepository dailyDataRepository;
    private final DailyDataService dailyDataService;

    public DailyDataController(DailyDataRepository dailyDataRepository, DailyDataService dailyDataService) {
        this.dailyDataRepository = dailyDataRepository;
        this.dailyDataService = dailyDataService;
    }

    /**
     * GET /api/daily-data
     *   ?loomId=1                               -> all entries for a loom
     *   ?date=2026-12-01                        -> all looms for a date
     *   ?loomId=1&from=2026-11-01&to=2026-11-30 -> loom entries in a date range
     */
    @GetMapping
    public List<DailyData> search(
            @RequestParam(required = false) Integer loomId,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        if (loomId != null && from != null && to != null) {
            return dailyDataRepository.findByLoomIdAndDataDateBetween(loomId, from, to);
        }
        if (loomId != null) {
            return dailyDataRepository.findByLoomId(loomId);
        }
        if (date != null) {
            return dailyDataRepository.findByDataDate(date);
        }
        return dailyDataRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<DailyData> getById(@PathVariable Integer id) {
        return ResponseEntity.of(dailyDataRepository.findById(id));
    }

    /**
     * Body: {"loomId": 1, "dataDate": "2026-12-01", "sareeCount": 5}
     * Also adds sareeCount to saree_stock for the design on that loom.
     */
    @PostMapping
    public DailyData create(@RequestBody DailyData dailyData) {
        return dailyDataService.create(dailyData);
    }

    /** Updates the entry and corrects saree_stock by the difference. */
    @PutMapping("/{id}")
    public DailyData update(@PathVariable Integer id, @RequestBody DailyData dailyData) {
        return dailyDataService.update(id, dailyData);
    }

    /** Deletes the entry and removes its sareeCount from saree_stock. */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id) {
        dailyDataService.delete(id);
        return ResponseEntity.noContent().build();
    }
}
