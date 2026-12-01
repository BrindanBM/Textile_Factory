package com.textile.factory.controller;

import com.textile.factory.entity.SareeStock;
import com.textile.factory.repository.SareeStockRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/saree-stock")
public class SareeStockController {

    private final SareeStockRepository sareeStockRepository;

    public SareeStockController(SareeStockRepository sareeStockRepository) {
        this.sareeStockRepository = sareeStockRepository;
    }

    @GetMapping
    public List<SareeStock> getAll() {
        return sareeStockRepository.findAll();
    }

    @GetMapping("/{designId}")
    public ResponseEntity<SareeStock> getById(@PathVariable Integer designId) {
        return ResponseEntity.of(sareeStockRepository.findById(designId));
    }

    /** design_id is supplied by the client (it is the design's id), not generated. */
    @PostMapping
    public ResponseEntity<SareeStock> create(@RequestBody SareeStock stock) {
        if (stock.getDesignId() == null) {
            return ResponseEntity.badRequest().build();
        }
        if (sareeStockRepository.existsById(stock.getDesignId())) {
            return ResponseEntity.status(HttpStatus.CONFLICT).build();
        }
        return ResponseEntity.ok(sareeStockRepository.save(stock));
    }

    @PutMapping("/{designId}")
    public ResponseEntity<SareeStock> update(@PathVariable Integer designId, @RequestBody SareeStock stock) {
        if (!sareeStockRepository.existsById(designId)) {
            return ResponseEntity.notFound().build();
        }
        stock.setDesignId(designId);
        return ResponseEntity.ok(sareeStockRepository.save(stock));
    }

    @DeleteMapping("/{designId}")
    public ResponseEntity<Void> delete(@PathVariable Integer designId) {
        if (!sareeStockRepository.existsById(designId)) {
            return ResponseEntity.notFound().build();
        }
        sareeStockRepository.deleteById(designId);
        return ResponseEntity.noContent().build();
    }
}
