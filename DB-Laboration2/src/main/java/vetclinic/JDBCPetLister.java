package vetclinic;

import java.sql.*;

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
    }
}
