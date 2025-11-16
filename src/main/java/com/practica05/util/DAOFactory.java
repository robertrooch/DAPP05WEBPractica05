package com.practica05.util;

import com.practica05.dao.DepartamentoDAO;
import com.practica05.dao.DepartamentoDAOImpl;
import com.practica05.dao.EmpleadoDAO;
import com.practica05.dao.EmpleadoDAOImpl;

public class DAOFactory {
    public static EmpleadoDAO getEmpleadoDAO(){
        return new EmpleadoDAOImpl();
    }

    public static DepartamentoDAO getDepartamentoDAO(){
        return new DepartamentoDAOImpl();
    }

    
}
