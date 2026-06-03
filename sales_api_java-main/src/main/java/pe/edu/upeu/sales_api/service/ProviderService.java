package pe.edu.upeu.sales_api.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import pe.edu.upeu.sales_api.dto.ProviderRequestDTO;
import pe.edu.upeu.sales_api.dto.ProviderResponseDTO;

import java.util.List;
import java.util.UUID;

public interface ProviderService {

    Page<ProviderResponseDTO> findAll(String q, Pageable pageable);

    ProviderResponseDTO findById(UUID id);

    ProviderResponseDTO create(ProviderRequestDTO dto);

    ProviderResponseDTO update(UUID id, ProviderRequestDTO dto);

    void delete(UUID id);

    List<ProviderResponseDTO> search(String q);
}