package com.transporte.dao;

import java.util.List;
import com.transporte.bean.Veiculo;

public interface VeiculoDao {

    List<Veiculo> findAll();

    Veiculo findById(int id);

    void save(Veiculo veiculo);

    void update(Veiculo veiculo);

    void delete(int id);
    
    boolean existePlaca(String placa);
    boolean existePlacaOutra(String placa, int id);
    boolean possuiFrete(int id);
}
