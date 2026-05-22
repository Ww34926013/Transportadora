package com.transporte.bo;

import com.transporte.bean.Ocorrencia;

public class OcorrenciaBo {

    public void validar(Ocorrencia o) {

        if (o == null) {
            throw new RuntimeException("Ocorrência inválida.");
        }

        // =========================
        // TIPO
        // =========================
        validarTextoObrigatorio(
            o.getTipoOcorrencia(),
            "Informe o tipo da ocorrência."
        );

        // =========================
        // DATA/HORA
        // =========================
        if (o.getDataHora() == null) {
            throw new RuntimeException(
                "Informe a data e hora da ocorrência."
            );
        }

        // =========================
        // LOCAL
        // =========================
        validarTextoObrigatorio(
            o.getMunicipio(),
            "Informe o município."
        );

        validarTextoObrigatorio(
            o.getUf(),
            "Informe a UF."
        );

        // =========================
        // REGRAS POR TIPO
        // =========================
        String tipo = o.getTipoOcorrencia();

        if (tipoIgual(tipo, "Avaria") ||
            tipoIgual(tipo, "Extravio") ||
            tipoIgual(tipo, "Outros")) {

            validarTextoObrigatorio(
                o.getDescricao(),
                "Descrição obrigatória para este tipo de ocorrência."
            );
        }

        if (tipoIgual(tipo, "Entrega Realizada")) {

            validarTextoObrigatorio(
                o.getNomeRecebedor(),
                "Informe o nome do recebedor."
            );

            validarTextoObrigatorio(
                o.getDocumentoRecebedor(),
                "Informe o documento do recebedor."
            );
        }
    }

    // =========================================================
    // MÉTODOS AUXILIARES
    // =========================================================

    private void validarTextoObrigatorio(String valor, String mensagem) {
        if (valor == null || valor.trim().isEmpty()) {
            throw new RuntimeException(mensagem);
        }
    }

    private boolean tipoIgual(String tipo, String esperado) {
        return tipo != null && tipo.equalsIgnoreCase(esperado);
    }
}