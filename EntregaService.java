package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Entrega;
import com.cibertec.GestionDeDelivery.repository.EntregaRepository;

@Service
public class EntregaService {

    private final EntregaRepository repository;

    public EntregaService(EntregaRepository repository) {
        this.repository = repository;
    }

    public Entrega guardar(Entrega e) {
        return repository.save(e);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Entrega buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public Entrega buscarPorPedido(Integer idPedido) {
        return repository.findByPedidoIdPedido(idPedido)
                .orElse(null);
    }

    public List<Entrega> listar() {
        return repository.findAll();
    }
}