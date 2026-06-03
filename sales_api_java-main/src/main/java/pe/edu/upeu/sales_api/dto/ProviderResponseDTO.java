package pe.edu.upeu.sales_api.dto;

import lombok.Data;

import java.util.UUID;

@Data
public class ProviderResponseDTO {

    private UUID id;
    private String nombre;
    private String ruc;
    private String telefono;
    private Boolean isActive;
}