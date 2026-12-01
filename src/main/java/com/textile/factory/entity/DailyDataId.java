package com.textile.factory.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.io.Serializable;
import java.time.LocalDate;

/** Composite primary key for daily_data: (loom_id, data_date). */
@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class DailyDataId implements Serializable {

    @Column(name = "loom_id", nullable = false)
    private Integer loomId;

    @Column(name = "data_date", nullable = false)
    private LocalDate dataDate;
}
