
package com.transporte.bean;

import java.time.LocalDateTime;

public class Ocorrencia {

    private int id;

    private int freteId;

    private String tipoOcorrencia;

    private LocalDateTime dataHora;

    private String municipio;

    private String uf;

    private String descricao;

    private String nomeRecebedor;

    private String documentoRecebedor;

    /* =========================
       GETTERS E SETTERS
    ========================== */

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getFreteId() {
        return freteId;
    }

    public void setFreteId(int freteId) {
        this.freteId = freteId;
    }

    public String getTipoOcorrencia() {
        return tipoOcorrencia;
    }

    public void setTipoOcorrencia(String tipoOcorrencia) {
        this.tipoOcorrencia = tipoOcorrencia;
    }

    public LocalDateTime getDataHora() {
        return dataHora;
    }

    public void setDataHora(LocalDateTime dataHora) {
        this.dataHora = dataHora;
    }

    public String getMunicipio() {
        return municipio;
    }

    public void setMunicipio(String municipio) {
        this.municipio = municipio;
    }

    public String getUf() {
        return uf;
    }

    public void setUf(String uf) {
        this.uf = uf;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public String getNomeRecebedor() {
        return nomeRecebedor;
    }

    public void setNomeRecebedor(String nomeRecebedor) {
        this.nomeRecebedor = nomeRecebedor;
    }

    public String getDocumentoRecebedor() {
        return documentoRecebedor;
    }

    public void setDocumentoRecebedor(String documentoRecebedor) {
        this.documentoRecebedor = documentoRecebedor;
    }

    /* =========================
       REGRAS AUXILIARES
    ========================== */

    public boolean exigeDescricao() {

        return "Avaria".equalsIgnoreCase(tipoOcorrencia)
            || "Extravio".equalsIgnoreCase(tipoOcorrencia)
            || "Outros".equalsIgnoreCase(tipoOcorrencia);
    }

    public boolean exigeRecebedor() {

        return "Entrega Realizada"
            .equalsIgnoreCase(tipoOcorrencia);
    }
}

