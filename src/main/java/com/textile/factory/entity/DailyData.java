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

import java.time.LocalDate;

@Entity
@Table(name = "daily_data")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class DailyData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;

    @Column(name = "loom_id", nullable = false)
    private Integer loomId;

    @Column(name = "data_date", nullable = false)
    private LocalDate dataDate;

    @Column(name = "sareeCount", nullable = false)
    private Integer sareeCount = 0;
}
