package vetclinic;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.PersistenceConfiguration;
import org.hibernate.cfg.AvailableSettings;

import java.util.List;

public class JPAPetLister {

    static void main() {

        HikariConfig hikariConfig = new HikariConfig();

        hikariConfig.setJdbcUrl(System.getenv("MYSQL_URL"));
        hikariConfig.setUsername(System.getenv("MYSQL_USER"));
        hikariConfig.setPassword(System.getenv("MYSQL_PASS"));

        hikariConfig.setMaximumPoolSize(10);
        hikariConfig.setMinimumIdle(2);

        HikariDataSource dataSource = new HikariDataSource(hikariConfig);

        PersistenceConfiguration config = new PersistenceConfiguration("mysql")
                .managedClass(Pet.class)
                .property("hibernate.show_sql", "true")
                .property("hibernate.format_sql", "true")
                .property("hibernate.highlight_sql", "true")
                .property(AvailableSettings.JAKARTA_NON_JTA_DATASOURCE, dataSource);

        EntityManagerFactory entityManagerFactory =
                config.createEntityManagerFactory();
        EntityManager entityManager =
                entityManagerFactory.createEntityManager();

        try {
            List<Pet> pets = entityManager
                    .createQuery("select p from Pet p order by p.petId", Pet.class)
                    .getResultList();

            pets.forEach(System.out::println);
        } finally {
            entityManager.close();
            entityManagerFactory.close();
            dataSource.close();
        }
    }


}
