package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.entity.Usuario;
import com.cibertec.GestionDeDelivery.service.UsuarioService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/login")
public class LoginController {

    private final UsuarioService usuarioService;

    public LoginController(UsuarioService usuarioService) {
        this.usuarioService = usuarioService;
    }

    @GetMapping
    public String loginForm() {
        return "login";
    }

    @PostMapping
    public String login(
            @RequestParam String correo,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        Usuario usuario = usuarioService.login(correo, password);

        if (usuario == null) {
            model.addAttribute("mensaje", "Credenciales incorrectas");
            return "login";
        }

        session.setAttribute("usuarioLogeado", usuario);

        return "redirect:/home";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}