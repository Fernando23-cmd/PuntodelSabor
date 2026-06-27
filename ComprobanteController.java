package com.cibertec.GestionDeDelivery.controller;

import java.util.Date;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.entity.Comprobante;
import com.cibertec.GestionDeDelivery.entity.Pago;
import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.service.ComprobanteService;
import com.cibertec.GestionDeDelivery.service.PagoService;
import com.cibertec.GestionDeDelivery.service.PedidoService;

@Controller
@RequestMapping("/comprobante")
public class ComprobanteController {

    private final ComprobanteService comprobanteService;
    private final PedidoService pedidoService;
    private final PagoService pagoService;

    public ComprobanteController(
            ComprobanteService comprobanteService,
            PedidoService pedidoService,
            PagoService pagoService) {

        this.comprobanteService = comprobanteService;
        this.pedidoService = pedidoService;
        this.pagoService = pagoService;
    }

    @GetMapping("/generar/{idPedido}")
    public String generar(
            @PathVariable Integer idPedido,
            Model model) {

        Pedido pedido = pedidoService.buscar(idPedido);

        Pago pago = pagoService.buscarPorPedido(idPedido);

        Double subtotal = pedido.getTotalPedido() / 1.18;
        Double igv = pedido.getTotalPedido() - subtotal;

        Comprobante c = new Comprobante();

        c.setPedido(pedido);
        c.setMetodoPago(pago.getMetodo());
        c.setSubtotalComprobante(subtotal);
        c.setIgvComprobante(igv);
        c.setTotalComprobante(pedido.getTotalPedido());
        c.setFechaEmision(new Date());

        c = comprobanteService.guardar(c);

        model.addAttribute("comprobante", c);

        return "comprobante/comprobante";
    }
    @GetMapping("/comprobantes")
    public String listarComprobantes(
            Model model){

        model.addAttribute(
                "listaComprobantes",
                comprobanteService.listar());

        return "comprobante/listar";
    }
}