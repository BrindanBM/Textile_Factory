package com.textile.factory.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "saree_stock")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class SareeStock {

    @Id
    @Column(name = "design_id")
    private Integer designId;

    @Column(name = "design_name", nullable = false, length = 100)
    private String designName;

    @Column(name = "saree_count", nullable = false)
    private Integer sareeCount = 0;
}
