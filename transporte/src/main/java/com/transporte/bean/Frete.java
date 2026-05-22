
package com.transporte.bean;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

public class Frete {

    private int id;
    private String numeroFrete;

    private int remetenteId;
    private int destinatarioId;
    private int motoristaId;
    private int veiculoId;
    private int usuarioId;

    private String origemMunicipio;
    private String origemUf;
    private String destinoMunicipio;
    private String destinoUf;

    private String naturezaCarga;

    /* =========================
       FINANCEIRO
    ========================== */

    private BigDecimal pesoBrutoKg;
    private int volumes;

    private BigDecimal valorFreteBruto;
    private BigDecimal icmsAliquota;
    private BigDecimal icmsValor;
    private BigDecimal valorTotal;

    /* =========================
       DATAS
    ========================== */

    private LocalDate dataPrevistaEntrega;

    private LocalDateTime dataEntregaReal;

    private LocalDateTime dataEmissao;

    /* =========================
       STATUS
    ========================== */

    private String status;

    /* =========================
       GETTERS E SETTERS
    ========================== */

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNumeroFrete() {
        return numeroFrete;
    }

    public void setNumeroFrete(String numeroFrete) {
        this.numeroFrete = numeroFrete;
    }

    public int getRemetenteId() {
        return remetenteId;
    }

    public void setRemetenteId(int remetenteId) {
        this.remetenteId = remetenteId;
    }

    public int getDestinatarioId() {
        return destinatarioId;
    }

    public void setDestinatarioId(int destinatarioId) {
        this.destinatarioId = destinatarioId;
    }

    public int getMotoristaId() {
        return motoristaId;
    }

    public void setMotoristaId(int motoristaId) {
        this.motoristaId = motoristaId;
    }

    public int getVeiculoId() {
        return veiculoId;
    }

    public void setVeiculoId(int veiculoId) {
        this.veiculoId = veiculoId;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public String getOrigemMunicipio() {
        return origemMunicipio;
    }

    public void setOrigemMunicipio(String origemMunicipio) {
        this.origemMunicipio = origemMunicipio;
    }

    public String getOrigemUf() {
        return origemUf;
    }

    public void setOrigemUf(String origemUf) {
        this.origemUf = origemUf;
    }

    public String getDestinoMunicipio() {
        return destinoMunicipio;
    }

    public void setDestinoMunicipio(String destinoMunicipio) {
        this.destinoMunicipio = destinoMunicipio;
    }

    public String getDestinoUf() {
        return destinoUf;
    }

    public void setDestinoUf(String destinoUf) {
        this.destinoUf = destinoUf;
    }

    public String getNaturezaCarga() {
        return naturezaCarga;
    }

    public void setNaturezaCarga(String naturezaCarga) {
        this.naturezaCarga = naturezaCarga;
    }

    public BigDecimal getPesoBrutoKg() {
        return pesoBrutoKg;
    }

    public void setPesoBrutoKg(BigDecimal pesoBrutoKg) {
        this.pesoBrutoKg = pesoBrutoKg;
    }

    public int getVolumes() {
        return volumes;
    }

    public void setVolumes(int volumes) {
        this.volumes = volumes;
    }

    public BigDecimal getValorFreteBruto() {
        return valorFreteBruto;
    }

    public void setValorFreteBruto(BigDecimal valorFreteBruto) {
        this.valorFreteBruto = valorFreteBruto;
    }

    public BigDecimal getIcmsAliquota() {
        return icmsAliquota;
    }

    public void setIcmsAliquota(BigDecimal icmsAliquota) {
        this.icmsAliquota = icmsAliquota;
    }

    public BigDecimal getIcmsValor() {
        return icmsValor;
    }

    public void setIcmsValor(BigDecimal icmsValor) {
        this.icmsValor = icmsValor;
    }

    public BigDecimal getValorTotal() {
        return valorTotal;
    }

    public void setValorTotal(BigDecimal valorTotal) {
        this.valorTotal = valorTotal;
    }

    public LocalDate getDataPrevistaEntrega() {
        return dataPrevistaEntrega;
    }

    public void setDataPrevistaEntrega(LocalDate dataPrevistaEntrega) {
        this.dataPrevistaEntrega = dataPrevistaEntrega;
    }

    public LocalDateTime getDataEntregaReal() {
        return dataEntregaReal;
    }

    public void setDataEntregaReal(LocalDateTime dataEntregaReal) {
        this.dataEntregaReal = dataEntregaReal;
    }

    public LocalDateTime getDataEmissao() {
        return dataEmissao;
    }

    public void setDataEmissao(LocalDateTime dataEmissao) {
        this.dataEmissao = dataEmissao;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}

