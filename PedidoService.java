package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.repository.PedidoRepository;

@Service
public class PedidoService {

    private final PedidoRepository repository;

    public PedidoService(PedidoRepository repository) {
        this.repository = repository;
    }

    public Pedido guardar(Pedido pedido) {
        return repository.save(pedido);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Pedido buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public List<Pedido> listar() {
        return repository.findAll();
    }

    public List<Pedido> listarPorCliente(Integer idCliente) {
        return repository.findByClienteId(idCliente);
    }
    
}