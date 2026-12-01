package com.textile.factory.entity;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "daily_data")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class DailyData {

    @EmbeddedId
    private DailyDataId id;

    @Column(name = "sareeCount", nullable = false)
    private Integer sareeCount = 0;
}
