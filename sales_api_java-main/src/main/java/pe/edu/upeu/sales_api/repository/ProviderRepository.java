package pe.edu.upeu.sales_api.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import pe.edu.upeu.sales_api.entity.Provider;

import java.util.List;
import java.util.UUID;

public interface ProviderRepository extends JpaRepository<Provider, UUID> {

    Page<Provider> findByNombreContainingIgnoreCase(String nombre, Pageable pageable);

    List<Provider> findByNombreContainingIgnoreCase(String nombre);
}