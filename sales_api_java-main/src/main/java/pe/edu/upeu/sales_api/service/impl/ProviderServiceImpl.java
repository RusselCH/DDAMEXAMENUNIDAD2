package pe.edu.upeu.sales_api.service.impl;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import pe.edu.upeu.sales_api.dto.ProviderRequestDTO;
import pe.edu.upeu.sales_api.dto.ProviderResponseDTO;
import pe.edu.upeu.sales_api.entity.Provider;
import pe.edu.upeu.sales_api.mapper.ProviderMapper;
import pe.edu.upeu.sales_api.repository.ProviderRepository;
import pe.edu.upeu.sales_api.service.ProviderService;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class ProviderServiceImpl implements ProviderService {

    private final ProviderRepository providerRepository;
    private final ProviderMapper providerMapper;

    @Override
    public Page<ProviderResponseDTO> findAll(String q, Pageable pageable) {
        Page<Provider> providers;

        if (q != null && !q.isBlank()) {
            providers = providerRepository.findByNombreContainingIgnoreCase(q, pageable);
        } else {
            providers = providerRepository.findAll(pageable);
        }

        return providers.map(providerMapper::toResponseDTO);
    }

    @Override
    public ProviderResponseDTO findById(UUID id) {
        Provider provider = providerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Proveedor no encontrado"));

        return providerMapper.toResponseDTO(provider);
    }

    @Override
    public ProviderResponseDTO create(ProviderRequestDTO dto) {
        Provider provider = providerMapper.toEntity(dto);
        Provider savedProvider = providerRepository.save(provider);

        return providerMapper.toResponseDTO(savedProvider);
    }

    @Override
    public ProviderResponseDTO update(UUID id, ProviderRequestDTO dto) {
        Provider provider = providerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Proveedor no encontrado"));

        providerMapper.updateEntity(dto, provider);
        Provider updatedProvider = providerRepository.save(provider);

        return providerMapper.toResponseDTO(updatedProvider);
    }

    @Override
    public void delete(UUID id) {
        Provider provider = providerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Proveedor no encontrado"));

        providerRepository.delete(provider);
    }

    @Override
    public List<ProviderResponseDTO> search(String q) {
        return providerRepository.findByNombreContainingIgnoreCase(q)
                .stream()
                .map(providerMapper::toResponseDTO)
                .toList();
    }
}