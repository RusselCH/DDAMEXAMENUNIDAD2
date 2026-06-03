package pe.edu.upeu.sales_api.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import pe.edu.upeu.sales_api.dto.ProviderRequestDTO;
import pe.edu.upeu.sales_api.dto.ProviderResponseDTO;
import pe.edu.upeu.sales_api.entity.Provider;

@Mapper(componentModel = "spring")
public interface ProviderMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "isActive", ignore = true)
    Provider toEntity(ProviderRequestDTO dto);

    ProviderResponseDTO toResponseDTO(Provider provider);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "isActive", ignore = true)
    void updateEntity(ProviderRequestDTO dto, @MappingTarget Provider provider);
}