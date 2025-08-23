<%--
  Created by IntelliJ IDEA.
  User: DarwinRuiz
  Date: 8/1/2025
  Time: 10:15 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Listado de Profesores</h2>

<div class="mb-3">
    <a href="profesores?accion=nuevo" class="btn btn-primary">Nuevo Profesor</a>
</div>

<table class="table table-striped table-bordered">
    <thead class="table-dark">
    <tr>
        <th>#</th>
        <th>Nombre</th>
        <th>Email</th>
        <th>Teléfono</th>
        <th>Género</th>
        <th>Departamento</th>
        <th>Especialidad</th>
        <th>Título</th>
        <th>Años Exp.</th>
        <th>Cursos</th>
        <th>Tiempo Completo</th>
        <th>Fecha Ingreso</th>
        <th>Observaciones</th>
        <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="p" items="${profesores}">
        <tr>
            <td>${p.id}</td>
            <td><strong>${p.nombre}</strong></td>
            <td>${p.email}</td>
            <td>${p.telefono}</td>
            <td>
                <c:choose>
                    <c:when test="${p.genero == 'Femenino'}">
                        <span class="badge bg-pink">${p.genero}</span>
                    </c:when>
                    <c:otherwise>
                        <span class="badge bg-blue">${p.genero}</span>
                    </c:otherwise>
                </c:choose>
            </td>
            <td>${p.departamento}</td>
            <td>${p.especialidad}</td>
            <td><small>${p.titulo}</small></td>
            <td>
                <span class="badge bg-info">${p.añosExperiencia} años</span>
            </td>
            <td>
                <ul class="mb-0">
                    <c:forEach var="c" items="${p.cursosAsignados}">
                        <li><small>${c}</small></li>
                    </c:forEach>
                </ul>
            </td>
            <td>
                <c:choose>
                    <c:when test="${p.tiempoCompleto}">
                        <span class="badge bg-success">Sí</span>
                    </c:when>
                    <c:otherwise>
                        <span class="badge bg-warning">No</span>
                    </c:otherwise>
                </c:choose>
            </td>
            <td>${p.fechaIngreso}</td>
            <td>
                <c:choose>
                    <c:when test="${not empty p.observaciones and p.observaciones.length() > 30}">
                        ${p.observaciones.substring(0, 30)}...
                    </c:when>
                    <c:otherwise>
                        ${p.observaciones}
                    </c:otherwise>
                </c:choose>
            </td>
            <td>
                <a href="?accion=editar&id=${p.id}" class="btn btn-sm btn-primary">Editar</a>
                <a href="?accion=eliminar&id=${p.id}" class="btn btn-sm btn-danger"
                   onclick="return confirm('¿Eliminar este profesor?');">Eliminar</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<c:if test="${empty profesores}">
    <div class="alert alert-info">
        No hay profesores registrados. <a href="profesores?accion=nuevo" class="alert-link">Registrar el primer profesor</a>
    </div>
</c:if>