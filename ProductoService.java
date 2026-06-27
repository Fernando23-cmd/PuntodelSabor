package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Producto;
import com.cibertec.GestionDeDelivery.repository.ProductoRepository;

@Service
public class ProductoService {

    private final ProductoRepository repository;

    public ProductoService(ProductoRepository repository) {
        this.repository = repository;
    }

    public Producto guardar(Producto p) {
        return repository.save(p);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Producto buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public List<Producto> listar() {
        return repository.findAll();
    }

    public List<Producto> listarPorRestaurante(Integer idRestaurante) {
        return repository.findByRestauranteId(idRestaurante);
    }
}