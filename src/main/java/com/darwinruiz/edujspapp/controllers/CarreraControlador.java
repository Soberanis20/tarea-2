package com.darwinruiz.edujspapp.controllers;

import com.darwinruiz.edujspapp.models.Carrera;
import com.darwinruiz.edujspapp.services.CarreraService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/carrera")
public class CarreraControlador extends HttpServlet {
    private final CarreraService service = new CarreraService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "nuevo" -> mostrarFormularioNuevo(request, response);
            case "editar" -> mostrarFormularioEditar(request, response);
            case "eliminar" -> eliminarCarrera(request, response);
            default -> listarCarreras(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("guardar".equals(accion)) {
            String idTexto = request.getParameter("id");
            String nombre = request.getParameter("nombre");
            String codigo = request.getParameter("codigo");
            String facultad = request.getParameter("facultad");
            String nivel = request.getParameter("nivel");
            String duracionTexto = request.getParameter("duracion");
            String creditosTexto = request.getParameter("creditos");
            String coordinador = request.getParameter("coordinador");
            String fechaCreacion = request.getParameter("fechaCreacion");
            String[] modalidades = request.getParameterValues("modalidades");
            boolean estadoActiva = request.getParameter("estadoActiva") != null;
            String descripcion = request.getParameter("descripcion");

            int duracion = duracionTexto != null && !duracionTexto.isBlank() ? Integer.parseInt(duracionTexto) : 5;
            int creditos = creditosTexto != null && !creditosTexto.isBlank() ? Integer.parseInt(creditosTexto) : 180;

            Carrera carrera = new Carrera(
                    idTexto != null && !idTexto.isBlank() ? Integer.parseInt(idTexto) : 0,
                    nombre,
                    codigo,
                    facultad,
                    nivel,
                    duracion,
                    creditos,
                    coordinador != null ? coordinador : "",
                    fechaCreacion != null ? fechaCreacion : "",
                    modalidades != null ? List.of(modalidades) : List.of(),
                    estadoActiva,
                    descripcion
            );

            if (idTexto == null || idTexto.isBlank()) {
                service.registrar(carrera);
            } else {
                service.actualizar(carrera);
            }

            response.sendRedirect("carrera?accion=listar");
        }
    }

    private void listarCarreras(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Carrera> carreras = service.obtenerTodas();
        request.setAttribute("carreras", carreras);
        request.setAttribute("vista", "/views/carreras/carreras.jsp");
        request.getRequestDispatcher("/plantilla.jsp").forward(request, response);
    }

    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("vista", "/views/carreras/formulario.jsp");
        request.getRequestDispatcher("/plantilla.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Carrera carrera = service.buscarPorId(id);
        request.setAttribute("carrera", carrera);
        request.setAttribute("vista", "/views/carreras/formulario.jsp");
        request.getRequestDispatcher("/plantilla.jsp").forward(request, response);
    }

    private void eliminarCarrera(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        service.eliminar(id);
        response.sendRedirect("carrera?accion=listar");
    }
}
