/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */


/**
 *
 * @author davin
 */
package models;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
private final String driver = "org.sqlite.JDBC"; // sesuai materi: load driver library
private final String url; // jdbc:sqlite:<path>
public DBConnection(String absoluteDbPath) {
this.url = "jdbc:sqlite:" + absoluteDbPath; // URL format SQLite
}
// Prosedur connect (Load driver + buat Connection) — sesuai slide
public Connection connect() throws SQLException {
try {
Class.forName(driver); // load library — sesuai langkah di slide
} catch (ClassNotFoundException e) {
throw new SQLException("SQLite JDBC Driver tidak ditemukan", e);
}
return DriverManager.getConnection(url); // SQLite tidak perlu username/password
}
}