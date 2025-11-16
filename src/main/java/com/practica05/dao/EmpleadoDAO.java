package com.practica05.dao;

import java.util.List;

import com.practica05.model.Empleado;

public interface EmpleadoDAO {
    void guardar(Empleado empleado);
    void actualizar(Empleado empleado);
    void eliminar(int id);
    Empleado obtenerPorId(int id);
    List<Empleado> obtenerTodos();
}
