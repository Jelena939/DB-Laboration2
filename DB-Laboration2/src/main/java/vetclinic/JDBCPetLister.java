package vetclinic;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JDBCPetLister {
    public static void main(String[] args) throws SQLException {
        String url = "jdbc:mysql://localhost:3306/vetclinic";
        String user = System.getenv("MYSQL_USER");
        String password = System.getenv("MYSQL_PASS");
        String sql = "select pet_id, name, species from pet order by pet_id";

        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement statement = conn.prepareStatement(sql);
             ResultSet result = statement.executeQuery()) {

            while (result.next()) {
                System.out.printf("%d | %s | %s%n",
                        result.getInt("pet_id"),
                        result.getString("name"),
                        result.getString("species"));
            }
        }
        findPetsByName("Misse").forEach(System.out::println);
    }
    // Skyddet är att SQL-frågan har en ?-platshållare och namnet skickas
    // separat med setString. Namnet tolkas därför som data, inte som SQL-kod.
    public static List<Pet> findPetsByName(String name) throws SQLException {
        String url = "jdbc:mysql://localhost:3306/vetclinic";
        String user = System.getenv("MYSQL_USER");
        String password = System.getenv("MYSQL_PASS");
        String sql = """
            SELECT pet_id, name, species
            FROM pet
            WHERE name = ?
            ORDER BY pet_id
            """;

        List<Pet> pets = new ArrayList<>();

        try (Connection connection =
                     DriverManager.getConnection(url, user, password);
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setString(1, name);

            try (ResultSet result = statement.executeQuery()) {
                while (result.next()) {
                    pets.add(new Pet(
                            result.getInt("pet_id"),
                            result.getString("name"),
                            result.getString("species")
                    ));
                }
            }
        }
        return pets;
    }
}
