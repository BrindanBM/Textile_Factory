package com.textile.factory.controller;

import com.textile.factory.entity.DailyData;
import com.textile.factory.entity.DailyDataId;
import com.textile.factory.repository.DailyDataRepository;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/daily-data")
public class DailyDataController {

    private final DailyDataRepository dailyDataRepository;

    public DailyDataController(DailyDataRepository dailyDataRepository) {
        this.dailyDataRepository = dailyDataRepository;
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
            return dailyDataRepository.findByIdLoomIdAndIdDataDateBetween(loomId, from, to);
        }
        if (loomId != null) {
            return dailyDataRepository.findByIdLoomId(loomId);
        }
        if (date != null) {
            return dailyDataRepository.findByIdDataDate(date);
        }
        return dailyDataRepository.findAll();
    }

    @GetMapping("/{loomId}/{date}")
    public ResponseEntity<DailyData> getById(
            @PathVariable Integer loomId,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.of(dailyDataRepository.findById(new DailyDataId(loomId, date)));
    }

    /** Creates or overwrites the entry for (loomId, date). Body: {"sareeCount": 5} */
    @PutMapping("/{loomId}/{date}")
    public DailyData save(
            @PathVariable Integer loomId,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @RequestBody DailyData body) {
        body.setId(new DailyDataId(loomId, date));
        return dailyDataRepository.save(body);
    }

    @DeleteMapping("/{loomId}/{date}")
    public ResponseEntity<Void> delete(
            @PathVariable Integer loomId,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        DailyDataId id = new DailyDataId(loomId, date);
        if (!dailyDataRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        dailyDataRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}
