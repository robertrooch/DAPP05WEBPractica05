package com.practica05.dao;

import java.util.List;

import com.practica05.model.Departamento;

public interface DepartamentoDAO {
    void guardar (Departamento departamento);
    void actualizar(Departamento departamento);
    void eliminar(int id);
    Departamento obtenerPorId(int id);
    List<Departamento> obtenerTodos();
}
