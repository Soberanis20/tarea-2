<%--
  Created by IntelliJ IDEA.
  User: DarwinRuiz
  Date: 8/1/2025
  Time: 10:14 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<h2>Formulario de Profesor</h2>

<form method="post" action="profesores" class="row g-3">
  <input type="hidden" name="accion" value="guardar" />
  <c:if test="${profesor != null}">
    <input type="hidden" name="id" value="${profesor.id}" />
  </c:if>

  <div class="col-md-6">
    <label>Nombre:</label>
    <input type="text" name="nombre" class="form-control" required
           value="${profesor != null ? profesor.nombre : ''}" />
  </div>

  <div class="col-md-6">
    <label>Email:</label>
    <input type="email" name="email" class="form-control" required
           value="${profesor != null ? profesor.email : ''}" />
  </div>

  <div class="col-md-6">
    <label>Teléfono:</label>
    <input type="tel" name="telefono" class="form-control" 
           value="${profesor != null ? profesor.telefono : ''}" />
  </div>

  <div class="col-md-6">
    <label>Género:</label><br />
    <input type="radio" name="genero" value="Femenino"
           <c:if test="${profesor.genero == 'Femenino'}">checked</c:if> /> Femenino
    <input type="radio" name="genero" value="Masculino"
           <c:if test="${profesor.genero == 'Masculino'}">checked</c:if> /> Masculino
  </div>

  <div class="col-md-6">
    <label>Departamento:</label>
    <select name="departamento" class="form-select">
      <c:forEach var="dept" items="${['Departamento de Ciencias Básicas','Departamento de Informática','Departamento de Ingeniería Civil','Departamento de Ciencias Médicas','Departamento de Ciencias Económicas','Departamento de Ciencias Sociales']}">
        <option value="${dept}" <c:if test="${profesor.departamento == dept}">selected</c:if>>${dept}</option>
      </c:forEach>
    </select>
  </div>

  <div class="col-md-6">
    <label>Especialidad:</label>
    <select name="especialidad" class="form-select">
      <c:forEach var="esp" items="${['Matemáticas Aplicadas','Física Cuántica','Ingeniería de Software','Ingeniería Civil','Medicina Interna','Administración de Empresas','Psicología']}">
        <option value="${esp}" <c:if test="${profesor.especialidad == esp}">selected</c:if>>${esp}</option>
      </c:forEach>
    </select>
  </div>

  <div class="col-md-6">
    <label>Título:</label>
    <select name="titulo" class="form-select">
      <c:forEach var="tit" items="${['Licenciatura','Maestría en Ciencias de la Computación','Maestría en Estructuras','Doctorado en Matemáticas','Doctorado en Física','Doctorado en Medicina']}">
        <option value="${tit}" <c:if test="${profesor.titulo == tit}">selected</c:if>>${tit}</option>
      </c:forEach>
    </select>
  </div>

  <div class="col-md-6">
    <label>Años de Experiencia:</label>
    <input type="number" name="añosExperiencia" class="form-control" min="0" max="50"
           value="${profesor != null ? profesor.añosExperiencia : 0}" />
  </div>

  <div class="col-md-6">
    <label>Tiempo completo:</label><br />
    <input type="checkbox" name="tiempoCompleto"
           <c:if test="${profesor.tiempoCompleto}">checked</c:if> /> Sí
  </div>

  <div class="col-md-6">
    <label>Cursos asignados:</label>
    <select name="cursos" class="form-select" multiple size="4">
      <c:forEach var="curso" items="${['Cálculo Diferencial','Cálculo Integral','Álgebra Lineal','Programación Avanzada','Desarrollo Web','Bases de Datos','Física I','Física II','Mecánica Cuántica','Resistencia de Materiales','Análisis Estructural','Anatomía','Fisiología','Patología']}">
        <c:set var="isSelected" value="false" />
        <c:forEach var="c" items="${profesor.cursosAsignados}">
          <c:if test="${curso == c}">
            <c:set var="isSelected" value="true" />
          </c:if>
        </c:forEach>
        <option value="${curso}" <c:if test="${isSelected}">selected</c:if>>${curso}</option>
      </c:forEach>
    </select>
  </div>

  <div class="col-12">
    <label>Observaciones:</label>
    <textarea name="observaciones" class="form-control" rows="3">${profesor != null ? profesor.observaciones : ''}</textarea>
  </div>

  <div class="col-md-6">
    <label>Fecha de ingreso:</label>
    <input type="date" name="fechaIngreso" class="form-control"
           value="${profesor != null ? profesor.fechaIngreso : ''}" />
  </div>

  <div class="col-12">
    <button type="submit" class="btn btn-success">Guardar</button>
    <a href="?accion=listar" class="btn btn-secondary">Cancelar</a>
  </div>
</form>