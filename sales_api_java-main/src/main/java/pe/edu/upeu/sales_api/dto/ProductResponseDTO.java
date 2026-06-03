package pe.edu.upeu.sales_api.dto;

import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class ProductResponseDTO {

    private UUID id;
    private String name;
    private String code;
    private BigDecimal price;
    private Integer stock;
    private Boolean isActive;
    private CategoryResponseDTO category;
}