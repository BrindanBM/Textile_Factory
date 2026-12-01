package com.textile.factory.controller;

import com.textile.factory.entity.Loom;
import com.textile.factory.repository.LoomRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/looms")
public class LoomController {

    private final LoomRepository loomRepository;

    public LoomController(LoomRepository loomRepository) {
        this.loomRepository = loomRepository;
    }

    /** GET /api/looms, optionally filtered: ?userId=1 or ?designId=2 */
    @GetMapping
    public List<Loom> getAll(@RequestParam(required = false) Integer userId,
                             @RequestParam(required = false) Integer designId) {
        if (userId != null) {
            return loomRepository.findByUserId(userId);
        }
        if (designId != null) {
            return loomRepository.findByDesignId(designId);
        }
        return loomRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Loom> getById(@PathVariable Integer id) {
        return ResponseEntity.of(loomRepository.findById(id));
    }

    @PostMapping
    public Loom create(@RequestBody Loom loom) {
        return loomRepository.save(loom);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Loom> update(@PathVariable Integer id, @RequestBody Loom loom) {
        if (!loomRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        loom.setLoomId(id);
        return ResponseEntity.ok(loomRepository.save(loom));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id) {
        if (!loomRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        loomRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}
