package com.transporte.bo;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.Random;

import com.transporte.bean.Frete;

public class FreteBo2 {

    /* =========================
       PROCESSAR FRETE
    ========================== */

    public void processarFrete(Frete f)
            throws Exception {

        gerarNumeroFrete(f);

        validarDatas(f);

        calcularFinanceiro(f);

        definirStatusAutomatico(f);
    }

    /* =========================
       GERAR NÚMERO FRETE
    ========================== */

    public void gerarNumeroFrete(Frete f) {

        if (f.getNumeroFrete() == null ||
            f.getNumeroFrete().trim().isEmpty()) {

            int numero =
                10000 + new Random().nextInt(90000);

            String codigo =

                "FRT-" +

                LocalDate.now().getYear() +

                "-" +

                numero;

            f.setNumeroFrete(codigo);
        }
    }

    /* =========================
       VALIDAR DATAS
    ========================== */

    public void validarDatas(Frete f)
            throws Exception {

        if (
            f.getDataPrevistaEntrega() != null &&
            f.getDataEmissao() != null &&
            f.getDataPrevistaEntrega().isBefore(
                f.getDataEmissao().toLocalDate()
            )
        ) {

            throw new Exception(
                "A previsão não pode ser menor que a emissão."
            );
        }

        if (
            f.getDataEntregaReal() != null &&
            f.getDataEmissao() != null &&
            f.getDataEntregaReal().isBefore(
                f.getDataEmissao()
            )
        ) {

            throw new Exception(
                "A entrega real não pode ser menor que a emissão."
            );
        }
    }

    /* =========================
       FINANCEIRO
    ========================== */

    public void calcularFinanceiro(Frete f) {

        BigDecimal aliquota =

            f.getIcmsAliquota() == null
            ? BigDecimal.ZERO
            : f.getIcmsAliquota();

        BigDecimal icms =

            f.getValorFreteBruto()

            .multiply(aliquota)

            .divide(
                new BigDecimal("100"),
                2,
                RoundingMode.HALF_UP
            );

        f.setIcmsValor(icms);

        f.setValorTotal(

            f.getValorFreteBruto()
             .add(icms)
        );
    }

    /* =========================
       STATUS AUTOMÁTICO
    ========================== */

    public void definirStatusAutomatico(Frete f) {

        if (f.getDataEntregaReal() != null) {

            f.setStatus("Entregue");

        } else {

            f.setStatus("Em Trânsito");
        }
    }
}