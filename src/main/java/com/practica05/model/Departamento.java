package com.practica05.model;

import java.io.Serializable;

public class Departamento implements Serializable{
    private Integer id;
    private String nombre;

    public Departamento() {}

    public Integer getId() {return id;}
    public void setId(Integer id) {this.id = id;}
    public String getNombre() {return nombre;}
    public void setNombre(String nombre) {this.nombre = nombre;}
}
