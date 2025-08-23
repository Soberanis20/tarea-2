

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Formulario de Carrera</h2>

<form method="post" action="carrera" class="row g-3">
  <input type="hidden" name="accion" value="guardar" />
  <c:if test="${carrera != null}">
    <input type="hidden" name="id" value="${carrera.id}" />
  </c:if>

  <div class="col-md-6">
    <label>Nombre de la Carrera:</label>
    <input type="text" name="nombre" class="form-control" required
           value="${carrera != null ? carrera.nombre : ''}" />
  </div>

  <div class="col-md-6">
    <label>Código Interno:</label>
    <input type="text" name="codigo" class="form-control" required
           value="${carrera != null ? carrera.codigo : ''}" />
  </div>

  <div class="col-md-6">
    <label>Facultad:</label>
    <select name="facultad" class="form-select" required>
      <option value="">Seleccione una facultad</option>
      <option value="Facultad de Ingeniería" <c:if test="${carrera.facultad == 'Facultad de Ingeniería'}">selected</c:if>>Facultad de Ingeniería</option>
      <option value="Facultad de Ciencias Médicas" <c:if test="${carrera.facultad == 'Facultad de Ciencias Médicas'}">selected</c:if>>Facultad de Ciencias Médicas</option>
      <option value="Facultad de Ciencias Económicas" <c:if test="${carrera.facultad == 'Facultad de Ciencias Económicas'}">selected</c:if>>Facultad de Ciencias Económicas</option>
      <option value="Facultad de Ciencias Sociales" <c:if test="${carrera.facultad == 'Facultad de Ciencias Sociales'}">selected</c:if>>Facultad de Ciencias Sociales</option>
      <option value="Facultad de Arquitectura" <c:if test="${carrera.facultad == 'Facultad de Arquitectura'}">selected</c:if>>Facultad de Arquitectura</option>
      <option value="Facultad de Derecho" <c:if test="${carrera.facultad == 'Facultad de Derecho'}">selected</c:if>>Facultad de Derecho</option>
    </select>
  </div>

  <div class="col-md-6">
    <label>Nivel Académico:</label>
    <select name="nivel" class="form-select" required>
      <option value="">Seleccione un nivel</option>
      <option value="Técnico" <c:if test="${carrera.nivel == 'Técnico'}">selected</c:if>>Técnico</option>
      <option value="Licenciatura" <c:if test="${carrera.nivel == 'Licenciatura'}">selected</c:if>>Licenciatura</option>
      <option value="Maestría" <c:if test="${carrera.nivel == 'Maestría'}">selected</c:if>>Maestría</option>
      <option value="Doctorado" <c:if test="${carrera.nivel == 'Doctorado'}">selected</c:if>>Doctorado</option>
    </select>
  </div>

  <div class="col-md-6">
    <label>Duración (años):</label>
    <input type="number" name="duracion" class="form-control" min="1" max="8" required
           value="${carrera != null ? carrera.duracion : 5}" />
  </div>

  <div class="col-md-6">
    <label>Créditos Totales:</label>
    <input type="number" name="creditos" class="form-control" min="100" max="300" required
           value="${carrera != null ? carrera.creditos : 180}" />
  </div>

  <div class="col-md-6">
    <label>Coordinador:</label>
    <input type="text" name="coordinador" class="form-control" 
           value="${carrera != null ? carrera.coordinador : ''}" />
  </div>

  <div class="col-md-6">
    <label>Fecha de Creación:</label>
    <input type="date" name="fechaCreacion" class="form-control"
           value="${carrera != null ? carrera.fechaCreacion : ''}" />
  </div>

  <div class="col-md-6">
    <label>Modalidades Ofrecidas:</label>
    <select name="modalidades" class="form-select" multiple size="4">
      <c:set var="presencialSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Presencial'}">
            <c:set var="presencialSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Presencial" <c:if test="${presencialSelected}">selected</c:if>>Presencial</option>
      
      <c:set var="virtualSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Virtual'}">
            <c:set var="virtualSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Virtual" <c:if test="${virtualSelected}">selected</c:if>>Virtual</option>
      
      <c:set var="semipresencialSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Semipresencial'}">
            <c:set var="semipresencialSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Semipresencial" <c:if test="${semipresencialSelected}">selected</c:if>>Semipresencial</option>
      
      <c:set var="hibridaSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Híbrida'}">
            <c:set var="hibridaSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Híbrida" <c:if test="${hibridaSelected}">selected</c:if>>Híbrida</option>
    </select>
  </div>

  <div class="col-md-6">
    <label>Estado de la Carrera:</label><br />
    <div class="form-check">
      <input type="checkbox" name="estadoActiva" class="form-check-input" id="estadoActiva"
             <c:if test="${carrera.estadoActiva}">checked</c:if> />
      <label class="form-check-label" for="estadoActiva">
        Carrera Activa
      </label>
    </div>
  </div>

  <div class="col-12">
    <label>Descripción General:</label>
    <textarea name="descripcion" class="form-control" rows="4">${carrera != null ? carrera.descripcion : ''}</textarea>
  </div>

  <div class="col-12">
    <button type="submit" class="btn btn-success">Guardar Carrera</button>
    <a href="carrera?accion=listar" class="btn btn-secondary">Cancelar</a>
  </div>
</form>