package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.repository.ConsultaPedidoRepository;

@Service
public class ConsultaPedidoService {

    private final ConsultaPedidoRepository repository;

    public ConsultaPedidoService(
            ConsultaPedidoRepository repository) {

        this.repository = repository;
    }

    public List<Pedido> listarPorCliente(Integer idCliente){

        return repository.findByClienteId(idCliente);
    }
}