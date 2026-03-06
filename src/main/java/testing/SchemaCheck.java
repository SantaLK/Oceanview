package testing;

import Utils.DBConnection;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;

public class SchemaCheck {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT * FROM users LIMIT 1")) {
            
            ResultSetMetaData metaData = rs.getMetaData();
            int columnCount = metaData.getColumnCount();
            
            System.out.println("Table: users");
            for (int i = 1; i <= columnCount; i++) {
                System.out.println("Column: " + metaData.getColumnName(i) + " (" + metaData.getColumnTypeName(i) + ")");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
