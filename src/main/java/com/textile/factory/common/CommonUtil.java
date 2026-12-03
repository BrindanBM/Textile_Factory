package com.textile.factory.common;

public final class CommonUtil {

    private CommonUtil() {
    }

    /** Finds the enum constant whose name matches the value, ignoring case and surrounding spaces. */
    public static <E extends Enum<E>> E toEnumIgnoreCase(Class<E> enumType, String value) {
        if (value == null) {
            return null;
        }
        for (E constant : enumType.getEnumConstants()) {
            if (constant.name().equalsIgnoreCase(value.trim())) {
                return constant;
            }
        }
        throw new IllegalArgumentException("Invalid " + enumType.getSimpleName() + ": " + value);
    }
}
