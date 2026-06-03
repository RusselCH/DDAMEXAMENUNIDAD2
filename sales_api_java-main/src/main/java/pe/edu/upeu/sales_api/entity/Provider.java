package pe.edu.upeu.sales_api.entity;

import jakarta.persistence.*;
import lombok.Data;

import java.util.UUID;

@Data
@Entity
public class Provider {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(columnDefinition = "UUID DEFAULT gen_random_uuid()")
    private UUID id;

    @Column(nullable = false, length = 100)
    private String nombre;

    @Column(nullable = false, length = 11)
    private String ruc;

    @Column(nullable = false, length = 20)
    private String telefono;

    @Column(columnDefinition = "boolean default true")
    private Boolean isActive = true;
}