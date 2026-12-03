package com.textile.factory.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

/** One row of the looms table on the JSP page: ids resolved to user and design names. */
@Getter
@AllArgsConstructor
public class LoomView {

    private Integer loomId;
    private String userName;
    private String designName;
    private Integer perSareeRate;
}
