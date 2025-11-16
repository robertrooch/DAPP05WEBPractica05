package com.practica05.dao;

import org.hibernate.Transaction;
import java.util.List;

import org.hibernate.Session;

import com.practica05.model.Empleado;
import com.practica05.util.HibernateUtil;

public class EmpleadoDAOImpl implements EmpleadoDAO{
    
    @Override
    public void guardar(Empleado empleado){
        Transaction transaction = null;
         try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(empleado);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    @Override
    public void actualizar(Empleado empleado){
        Transaction transaction = null;
         try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.update(empleado);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    @Override
    public void eliminar(int id) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Empleado empleado = session.get(Empleado.class, id);
            if (empleado != null) {
                session.delete(empleado);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    @Override
    public Empleado obtenerPorId(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Empleado.class, id);
        }
    }

    @Override
    public List<Empleado> obtenerTodos(){
          try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Empleado e JOIN FETCH e.departamento", Empleado.class).list();
        }
    }
    
}
