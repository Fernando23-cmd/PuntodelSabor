package com.cibertec.GestionDeDelivery.controller;

import java.util.Date;
import com.cibertec.GestionDeDelivery.entity.Entrega;
import com.cibertec.GestionDeDelivery.service.EntregaService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.entity.Usuario;
import com.cibertec.GestionDeDelivery.service.PedidoService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/pedido")
public class PedidoController {

	
    private final PedidoService pedidoService;
    private final EntregaService entregaService;

    public PedidoController(
            PedidoService pedidoService,
            EntregaService entregaService) {

        this.pedidoService = pedidoService;
        this.entregaService = entregaService;
    }

    @GetMapping("/crear")
    public String crearPedido(Model model) {

        model.addAttribute(
                "pedido",
                new Pedido());

        return "pedido/crear-pedido";
    }

    @GetMapping("/mis-pedidos")
    public String misPedidos(
            HttpSession session,
            Model model) {

        Usuario usuario =
                (Usuario) session.getAttribute("usuarioLogeado");

        model.addAttribute(
                "listaPedidos",
                pedidoService.listarPorCliente(usuario.getId()));

        return "pedido/mis-pedidos";
    }
    
    @PostMapping("/guardar")
    public String guardarPedido(
            @ModelAttribute Pedido pedido,
            HttpSession session) {

        Usuario usuario =
                (Usuario) session.getAttribute("usuarioLogeado");

        pedido.setCliente(usuario);
        pedido.setFechaPedido(new Date());
        pedido.setEstadoPedido("PENDIENTE");
        pedido.setTotalPedido(0.0);

        pedido = pedidoService.guardar(pedido);

        // CREAR ENTREGA AUTOMÁTICAMENTE
        Entrega entrega = new Entrega();

        entrega.setPedido(pedido);

        entrega.setDireccionDestino(
                pedido.getDireccionEntrega());

        entrega.setReferenciaDestino(
                "Sin referencia");

        entrega.setTelefonoReceptor(
                usuario.getTelefono());

        entrega.setFechaEntrega(
                new Date());

        entrega.setEstadoEntrega(
                "PENDIENTE");

        entregaService.guardar(entrega);

        session.setAttribute(
                "idPedido",
                pedido.getIdPedido());

        return "redirect:/restaurantes/cliente";
    }
}