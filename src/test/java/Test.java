import org.hibernate.SessionFactory;
import util.HibernateUtil;

public class Test {
    public static void main(String[] args) {
        SessionFactory factory = HibernateUtil.getSessionFactory();
    }
}