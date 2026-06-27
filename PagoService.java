package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Pago;
import com.cibertec.GestionDeDelivery.repository.PagoRepository;

@Service
public class PagoService {

    private final PagoRepository repository;

    public PagoService(PagoRepository repository) {
        this.repository = repository;
    }

    public Pago guardar(Pago pago) {
        return repository.save(pago);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Pago buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public Pago buscarPorPedido(Integer idPedido) {
        return repository.findByPedidoIdPedido(idPedido)
                .orElse(null);
    }

    public List<Pago> listar() {
        return repository.findAll();
    }
}