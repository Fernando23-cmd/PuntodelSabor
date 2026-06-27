package com.cibertec.GestionDeDelivery.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.cibertec.GestionDeDelivery.entity.Usuario;
import com.cibertec.GestionDeDelivery.repository.UsuarioRepository;

@Service
public class UsuarioService {

    private final UsuarioRepository repository;

    public UsuarioService(UsuarioRepository repository) {
        this.repository = repository;
    }

    public Usuario registrar(Usuario usuario) {
        return repository.save(usuario);
    }

    public Usuario actualizar(Usuario usuario) {
        return repository.save(usuario);
    }

    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    public Usuario buscar(Integer id) {
        return repository.findById(id).orElse(null);
    }

    public List<Usuario> listar() {
        return repository.findAll();
    }

    public Usuario login(String correo, String password) {
        return repository.findByCorreoAndPasswordAndEstado(
                correo,
                password,
                true
        ).orElse(null);
    }

    public List<Usuario> listarPorEstado(Boolean estado) {
        return repository.findByEstado(estado);
    }
}