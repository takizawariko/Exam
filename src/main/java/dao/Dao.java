package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Dao {
    protected Connection getConnection() throws Exception {
        Class.forName("org.h2.Driver");
        return DriverManager.getConnection(
            "jdbc:h2:~/test", "sa", ""
        );
    }
}