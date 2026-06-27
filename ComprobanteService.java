package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Comprobante;
import com.cibertec.GestionDeDelivery.repository.ComprobanteRepository;

@Service
public class ComprobanteService {

    private final ComprobanteRepository repository;

    public ComprobanteService(ComprobanteRepository repository) {
        this.repository = repository;
    }

    public Comprobante guardar(Comprobante c) {
        return repository.save(c);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Comprobante buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public Comprobante buscarPorPedido(Integer idPedido) {
        return repository.findByPedidoIdPedido(idPedido)
                .orElse(null);
    }

    public List<Comprobante> listar() {
        return repository.findAll();
    }
}