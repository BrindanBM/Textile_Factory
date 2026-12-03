package com.textile.factory.enums;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.textile.factory.common.CommonUtil;

public enum UserType {
    ADMIN,
    OWNER,
    LOOM,
    WINDING,
    MACHINE,
    MANAGER,
    WORKER;

    /** Accepts any case (e.g. "worker", "Worker") and returns the matching constant. */
    @JsonCreator
    public static UserType from(String value) {
        return CommonUtil.toEnumIgnoreCase(UserType.class, value);
    }
}
