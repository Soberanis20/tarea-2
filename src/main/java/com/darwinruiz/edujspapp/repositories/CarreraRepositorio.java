package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Carrera;

import java.util.ArrayList;
import java.util.List;

public class CarreraRepositorio {
    private static final List<Carrera> carreras = new ArrayList<>();
    private static int secuenciaId = 1;

    // Método explícito para inicializar datos
    public CarreraRepositorio() {
        if (carreras.isEmpty()) {
            inicializarDatos();
        }
    }

    private void inicializarDatos() {
        carreras.add(new Carrera(secuenciaId++, "Ingeniería en Sistemas y Ciencias de la Computación", "SIS01", 
                "Facultad de Ingeniería", "Licenciatura", 5, 180, "Ing. Carlos Méndez", "2010-01-15",
                List.of("Presencial", "Virtual"), true, 
                "Carrera que forma profesionales en desarrollo de software, inteligencia artificial y tecnologías emergentes"));
        
        carreras.add(new Carrera(secuenciaId++, "Ingeniería Civil", "CIV02", 
                "Facultad de Ingeniería", "Licenciatura", 5, 200, "Ing. Luis Torres", "2008-03-20",
                List.of("Presencial"), true, 
                "Carrera enfocada en construcción, diseño estructural y gestión de proyectos de infraestructura"));
        
        carreras.add(new Carrera(secuenciaId++, "Medicina", "MED01", 
                "Facultad de Ciencias Médicas", "Licenciatura", 6, 250, "Dra. Rosa Herrera", "2005-08-10",
                List.of("Presencial"), true, 
                "Carrera de medicina general con enfoque en atención primaria y salud pública"));
        
        carreras.add(new Carrera(secuenciaId++, "Arquitectura", "ARQ01", 
                "Facultad de Arquitectura", "Licenciatura", 5, 190, "Arq. Juan Pérez", "2012-06-15",
                List.of("Presencial", "Semipresencial"), false, 
                "Carrera suspendida temporalmente por reestructuración curricular"));
        
        carreras.add(new Carrera(secuenciaId++, "Administración de Empresas", "ADM01", 
                "Facultad de Ciencias Económicas", "Licenciatura", 4, 160, "Lic. María López", "2015-01-20",
                List.of("Presencial", "Virtual", "Semipresencial"), true, 
                "Carrera que forma líderes empresariales con enfoque en gestión estratégica y emprendimiento"));
        
        carreras.add(new Carrera(secuenciaId++, "Psicología", "PSI01", 
                "Facultad de Ciencias Sociales", "Licenciatura", 5, 170, "Lic. Ana García", "2018-09-05",
                List.of("Presencial"), true, 
                "Carrera enfocada en el estudio del comportamiento humano y la salud mental"));
    }

    public List<Carrera> listar() {
        return carreras;
    }

    public void agregar(Carrera carrera) {
        carrera.setId(secuenciaId++);
        carreras.add(carrera);
    }

    public Carrera buscarPorId(int id) {
        for (Carrera c : carreras) {
            if (c.getId() == id) return c;
        }
        return null;
    }

    public void actualizar(Carrera carrera) {
        Carrera existente = buscarPorId(carrera.getId());
        if (existente != null) {
            existente.setNombre(carrera.getNombre());
            existente.setCodigo(carrera.getCodigo());
            existente.setFacultad(carrera.getFacultad());
            existente.setNivel(carrera.getNivel());
            existente.setDuracion(carrera.getDuracion());
            existente.setCreditos(carrera.getCreditos());
            existente.setCoordinador(carrera.getCoordinador());
            existente.setFechaCreacion(carrera.getFechaCreacion());
            existente.setModalidades(carrera.getModalidades());
            existente.setEstadoActiva(carrera.isEstadoActiva());
            existente.setDescripcion(carrera.getDescripcion());
        }
    }

    public void eliminar(int id) {
        carreras.removeIf(c -> c.getId() == id);
    }
} 