package com.transporte.dao;

import java.util.List;

import com.transporte.bean.Ocorrencia;

public interface OcorrenciaDao {

    /* =========================================================
       SALVAR
    ========================================================= */

    void save(Ocorrencia o);

    /* =========================================================
       LISTAR POR FRETE
    ========================================================= */

    List<Ocorrencia> listarPorFrete(int freteId);

    /* =========================================================
       BUSCAR POR ID
    ========================================================= */

    Ocorrencia findById(int id);

    /* =========================================================
       EXCLUIR
    ========================================================= */

    void delete(int id);
}