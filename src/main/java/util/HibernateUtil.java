package util;

import model.BorrowRecord;
import org.hibernate.SessionFactory;
import org.hibernate.boot.Metadata;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;

public class HibernateUtil {

    private static final SessionFactory sessionFactory = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        StandardServiceRegistry registry = null;
        try {
            // Reads configuration from hibernate.cfg.xml
            registry = new StandardServiceRegistryBuilder()
                    .configure() // default: /hibernate.cfg.xml in classpath
                    .build();

            MetadataSources sources = new MetadataSources(registry);

            // MUST add your entity class explicitly
            sources.addAnnotatedClass(BorrowRecord.class);

            Metadata metadata = sources.getMetadataBuilder().build();
            return metadata.getSessionFactoryBuilder().build();
        } catch (Throwable ex) {
            if (registry != null) {
                StandardServiceRegistryBuilder.destroy(registry);
            }
            System.err.println("Initial SessionFactory creation failed: " + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
        getSessionFactory().close();
    }
}
