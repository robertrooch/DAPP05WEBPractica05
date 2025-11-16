package com.practica05.dao;

import org.hibernate.Transaction;
import java.util.List;

import org.hibernate.Session;

import com.practica05.model.Departamento;
import com.practica05.util.HibernateUtil;

public class DepartamentoDAOImpl implements DepartamentoDAO {
    @Override
    public void guardar(Departamento departamento) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(departamento);
            transaction.commit();
        } catch (Exception e) {
            System.err.println("Error al guardar el departamento. Causa original:");
            e.printStackTrace();
            
            if (transaction != null) {
                try {
                    transaction.rollback();
                } catch (Exception ex) {
                    System.err.println("Error al intentar hacer rollback de la transacción.");
                    ex.printStackTrace();
                }
            }
        }
    }

    @Override
    public void actualizar(Departamento departamento){
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()){
            transaction = session.beginTransaction();
            session.update(departamento);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null){
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    @Override
    public void eliminar(int id) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Departamento departamento = session.get(Departamento.class, id);
            if (departamento != null) {
                session.delete(departamento); 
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
    public Departamento obtenerPorId(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Departamento.class, id);
        }
    }

    @Override
    public List<Departamento> obtenerTodos() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Departamento", Departamento.class).list();
        }
    }
}
