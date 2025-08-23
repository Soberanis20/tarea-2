package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Alumno;
import com.darwinruiz.edujspapp.models.Profesor;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class ProfesorRepositorio {
    private static final List<Profesor> profesores = new ArrayList<>();
    private static int secuenciaId = 1;

    // Método explícito para inicializar datos
    public ProfesorRepositorio() {
        if (profesores.isEmpty()) {
            inicializarDatos();
        }
    }

    private void inicializarDatos() {
        profesores.add(new Profesor(secuenciaId++, "Javier", "j@gmail.com", "Masculino", true, 
                "Ingeniería de Software", Arrays.asList("Java", "Spring Boot"), 
                "Profesor con experiencia en desarrollo", "2024-01-15"));
    }

    public List<Profesor> listar() {
        return profesores;
    }

    public void agregar(Profesor profesor) {
        profesor.setId(secuenciaId++);
        profesores.add(profesor);
    }

    public Profesor buscarPorId(int id) {
        for (Profesor p : profesores) {
            if (p.getId() == id) return p;
        }
        return null;
    }

    public void actualizar(Profesor profesor) {
        Profesor existente = buscarPorId(profesor.getId());
        if (existente != null) {
            existente.setNombre(profesor.getNombre());
            existente.setEmail(profesor.getEmail());
            existente.setGenero(profesor.getGenero());
            existente.setTiempoCompleto(profesor.isTiempoCompleto());
            existente.setEspecialidad(profesor.getEspecialidad());
            existente.setCursosAsignados(profesor.getCursosAsignados());
            existente.setObservaciones(profesor.getObservaciones());
            existente.setFechaIngreso(profesor.getFechaIngreso());
        }
    }

    public void eliminar(int id) {
        profesores.removeIf(p -> p.getId() == id);
    }
}
