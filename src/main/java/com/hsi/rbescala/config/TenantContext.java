package com.hsi.rbescala.config;

public final class TenantContext {
    private static final ThreadLocal<Long> CURRENT_EMPRESA = new ThreadLocal<>();

    private TenantContext() {}

    public static void setEmpresaId(Long empresaId) {
        CURRENT_EMPRESA.set(empresaId);
    }

    public static Long getEmpresaId() {
        return CURRENT_EMPRESA.get();
    }

    public static void clear() {
        CURRENT_EMPRESA.remove();
    }
}
