package com.darwinruiz.edujspapp.models;

import java.util.List;

public class Carrera {
    private int id;
    private String nombre;
    private String codigo;
    private String facultad;
    private String nivel;
    private int duracion;
    private int creditos;
    private String coordinador;
    private String fechaCreacion;
    private List<String> modalidades;
    private boolean estadoActiva;
    private String descripcion;

    public Carrera() {}

    public Carrera(int id, String nombre, String codigo, String facultad, String nivel,
                   int duracion, int creditos, String coordinador, String fechaCreacion,
                   List<String> modalidades, boolean estadoActiva, String descripcion) {
        this.id = id;
        this.nombre = nombre;
        this.codigo = codigo;
        this.facultad = facultad;
        this.nivel = nivel;
        this.duracion = duracion;
        this.creditos = creditos;
        this.coordinador = coordinador;
        this.fechaCreacion = fechaCreacion;
        this.modalidades = modalidades;
        this.estadoActiva = estadoActiva;
        this.descripcion = descripcion;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getFacultad() {
        return facultad;
    }

    public void setFacultad(String facultad) {
        this.facultad = facultad;
    }

    public String getNivel() {
        return nivel;
    }

    public void setNivel(String nivel) {
        this.nivel = nivel;
    }

    public int getDuracion() {
        return duracion;
    }

    public void setDuracion(int duracion) {
        this.duracion = duracion;
    }

    public int getCreditos() {
        return creditos;
    }

    public void setCreditos(int creditos) {
        this.creditos = creditos;
    }

    public String getCoordinador() {
        return coordinador;
    }

    public void setCoordinador(String coordinador) {
        this.coordinador = coordinador;
    }

    public String getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(String fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public List<String> getModalidades() {
        return modalidades;
    }

    public void setModalidades(List<String> modalidades) {
        this.modalidades = modalidades;
    }

    public boolean isEstadoActiva() {
        return estadoActiva;
    }

    public void setEstadoActiva(boolean estadoActiva) {
        this.estadoActiva = estadoActiva;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }
}
