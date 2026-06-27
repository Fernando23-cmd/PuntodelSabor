package com.cibertec.GestionDeDelivery.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.entity.DetallePedido;
import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.entity.Producto;
import com.cibertec.GestionDeDelivery.service.DetallePedidoService;
import com.cibertec.GestionDeDelivery.service.PedidoService;
import com.cibertec.GestionDeDelivery.service.ProductoService;

@Controller
@RequestMapping("/detallePedido")
public class DetallePedidoController {

    private final DetallePedidoService detalleService;
    private final ProductoService productoService;
    private final PedidoService pedidoService;

    public DetallePedidoController(
            DetallePedidoService detalleService,
            ProductoService productoService,
            PedidoService pedidoService) {

        this.detalleService = detalleService;
        this.productoService = productoService;
        this.pedidoService = pedidoService;
    }
    @PostMapping("/registrar")
    public String registrar(
            @RequestParam Integer idPedido,
            @RequestParam Integer[] idProducto,
            @RequestParam Integer[] cantidad,
            @RequestParam Double[] precioUnitario) {

        System.out.println("ID PEDIDO = " + idPedido);

        for(int i=0; i<cantidad.length; i++){
            System.out.println(
                "Producto=" + idProducto[i] +
                " Cantidad=" + cantidad[i] +
                " Precio=" + precioUnitario[i]
            );
        }

        Pedido pedido = pedidoService.buscar(idPedido);

        for (int i = 0; i < idProducto.length; i++) {

            if (cantidad[i] > 0) {

                Producto producto =
                        productoService.buscar(idProducto[i]);

                DetallePedido detalle =
                        new DetallePedido();

                detalle.setPedido(pedido);
                detalle.setProducto(producto);
                detalle.setCantidad(cantidad[i]);
                detalle.setPrecioUnitario(precioUnitario[i]);
                detalle.setSubtotal(
                        cantidad[i] * precioUnitario[i]);

                detalleService.guardar(detalle);
            }
        }

        return "redirect:/detallePedido/listar/" + idPedido;
    }

    @GetMapping("/listar/{idPedido}")
    public String listar(
            @PathVariable Integer idPedido,
            Model model) {

        List<DetallePedido> lista =
                detalleService.listarPorPedido(idPedido);

        double total = lista.stream()
                .mapToDouble(DetallePedido::getSubtotal)
                .sum();

        model.addAttribute("listaDetalles", lista);
        model.addAttribute("idPedido", idPedido);
        model.addAttribute("total", total);

        return "pedido/detalle";
    }
    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Integer id) {

        // Buscar el detalle antes de eliminarlo
        DetallePedido detalle = detalleService.buscar(id);

        Integer idPedido = detalle.getPedido().getIdPedido();

        detalleService.eliminar(id);

        return "redirect:/detallePedido/listar/" + idPedido;
    }
}