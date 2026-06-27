package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Producto;
import com.cibertec.GestionDeDelivery.repository.ConsultaProductoRepository;

@Service
public class ConsultaProductoService {

    private final ConsultaProductoRepository repository;

    public ConsultaProductoService(
            ConsultaProductoRepository repository) {

        this.repository = repository;
    }

    public List<Producto> listarPorRestaurante(Integer id){

        return repository.findByRestauranteId(id);
    }
}