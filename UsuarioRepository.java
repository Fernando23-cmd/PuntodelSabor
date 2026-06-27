package com.cibertec.GestionDeDelivery.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.cibertec.GestionDeDelivery.entity.Usuario;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Integer> {

    Optional<Usuario> findByCorreoAndPasswordAndEstado(
            String correo,
            String password,
            Boolean estado);

    Optional<Usuario> findByCorreo(String correo);

    List<Usuario> findByEstado(Boolean estado);
}