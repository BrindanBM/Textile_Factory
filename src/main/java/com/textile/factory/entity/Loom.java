package com.textile.factory.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "loom")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Loom {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "loomId")
    private Integer loomId;

    // References users.userId (kept as a plain column; no FK in the schema)
    @Column(name = "userId", nullable = false)
    private Integer userId;

    // References design.designId (kept as a plain column; no FK in the schema)
    @Column(name = "designId", nullable = false)
    private Integer designId;

    @Column(name = "perSareeRate", nullable = false)
    private Integer perSareeRate;
}
