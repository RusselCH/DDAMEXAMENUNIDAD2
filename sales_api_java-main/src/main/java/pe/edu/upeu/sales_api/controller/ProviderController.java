package pe.edu.upeu.sales_api.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import pe.edu.upeu.sales_api.dto.ProviderRequestDTO;
import pe.edu.upeu.sales_api.dto.ProviderResponseDTO;
import pe.edu.upeu.sales_api.service.ProviderService;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/providers")
@RequiredArgsConstructor
public class ProviderController {

    private final ProviderService providerService;

    @GetMapping
    public ResponseEntity<Page<ProviderResponseDTO>> findAll(
            @RequestParam(required = false) String q,
            Pageable pageable) {
        return ResponseEntity.ok(providerService.findAll(q, pageable));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProviderResponseDTO> findById(@PathVariable UUID id) {
        return ResponseEntity.ok(providerService.findById(id));
    }

    @GetMapping("/search")
    public ResponseEntity<List<ProviderResponseDTO>> search(@RequestParam String q) {
        return ResponseEntity.ok(providerService.search(q));
    }

    @PostMapping
    public ResponseEntity<ProviderResponseDTO> create(@Valid @RequestBody ProviderRequestDTO dto) {
        return ResponseEntity.status(201).body(providerService.create(dto));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProviderResponseDTO> update(
            @PathVariable UUID id,
            @Valid @RequestBody ProviderRequestDTO dto) {
        return ResponseEntity.ok(providerService.update(id, dto));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        providerService.delete(id);
        return ResponseEntity.noContent().build();
    }
}