package dao;

import model.BorrowRecord;
import org.hibernate.Session;
import org.hibernate.Transaction;
import util.HibernateUtil;
import java.util.List;

public class BorrowDAO {

    public void save(BorrowRecord r) {
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            tx = s.beginTransaction();
            s.saveOrUpdate(r);
            tx.commit();
        } catch (Exception ex) {
            if (tx != null) tx.rollback();
            throw ex;
        }
    }

    public BorrowRecord get(int id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.get(BorrowRecord.class, id);
        }
    }

    public List<BorrowRecord> getAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("from BorrowRecord order by borrowDate desc", BorrowRecord.class).list();
        }
    }

    public void delete(int id) {
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            tx = s.beginTransaction();
            BorrowRecord r = s.get(BorrowRecord.class, id);
            if (r != null) s.delete(r);
            tx.commit();
        } catch (Exception ex) {
            if (tx != null) tx.rollback();
            throw ex;
        }
    }
}
