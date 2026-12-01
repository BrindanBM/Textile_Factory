package com.textile.factory.controller;

import com.textile.factory.entity.Design;
import com.textile.factory.repository.DesignRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/designs")
public class DesignController {

    private final DesignRepository designRepository;

    public DesignController(DesignRepository designRepository) {
        this.designRepository = designRepository;
    }

    @GetMapping
    public List<Design> getAll() {
        return designRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Design> getById(@PathVariable Integer id) {
        return ResponseEntity.of(designRepository.findById(id));
    }

    @PostMapping
    public Design create(@RequestBody Design design) {
        return designRepository.save(design);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Design> update(@PathVariable Integer id, @RequestBody Design design) {
        if (!designRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        design.setDesignId(id);
        return ResponseEntity.ok(designRepository.save(design));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id) {
        if (!designRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        designRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}
