package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.DetallePedido;
import com.cibertec.GestionDeDelivery.repository.DetallePedidoRepository;

@Service
public class DetallePedidoService {

    private final DetallePedidoRepository repository;

    public DetallePedidoService(DetallePedidoRepository repository) {
        this.repository = repository;
    }

    public DetallePedido guardar(DetallePedido detalle) {
        return repository.save(detalle);
    }

    public DetallePedido buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public List<DetallePedido> listarPorPedido(Integer idPedido) {
        return repository.findByPedidoIdPedido(idPedido);
    }
}