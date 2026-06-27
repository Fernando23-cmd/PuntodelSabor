package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Restaurante;
import com.cibertec.GestionDeDelivery.repository.RestauranteRepository;

@Service
public class RestauranteService {

    private final RestauranteRepository repository;

    public RestauranteService(RestauranteRepository repository) {
        this.repository = repository;
    }

    public Restaurante guardar(Restaurante r) {
        return repository.save(r);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Restaurante buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public List<Restaurante> listar() {
        return repository.findAll();
    }
}