/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author davin
 */
public class Product {
    private int id;
    private String name;
    private String category;
    private double price;
    private int stock;
    private String description;

    // === ctor & getters/setters ===
    public Product() {}
    
    public Product(int id, String name, String category, double price, int stock, String description) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.stock = stock;
        this.description = description;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    // === Mapping ResultSet -> Model ===
    public static Product toModel(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setCategory(rs.getString("category"));
        p.setPrice(rs.getDouble("price"));
        p.setStock(rs.getInt("stock"));
        p.setDescription(rs.getString("description"));
        return p;
    }

    // === Ambil semua data ===
    public static List<Product> get(DBConnection db) throws SQLException {
        String sql = "SELECT id, name, category, price, stock, description FROM products ORDER BY id";
        return queryToModels(db, sql);
    }

    // === Cari satu data by id ===
    public static Product find(DBConnection db, int id) throws SQLException {
        String sql = "SELECT id, name, category, price, stock, description FROM products WHERE id=?";
        List<Product> list = queryToModels(db, sql, id);
        return list.isEmpty() ? null : list.get(0);
    }
    
    // === Search by keyword (Custom helper) ===
    public static List<Product> search(DBConnection db, String keyword) throws SQLException {
        String sql = "SELECT id, name, category, price, stock, description FROM products " +
                     "WHERE LOWER(name) LIKE ? OR LOWER(category) LIKE ?";
        String param = "%" + keyword.toLowerCase() + "%";
        return queryToModels(db, sql, param, param);
    }

    // === INSERT ===
    public static Product insert(DBConnection db, Product p) throws SQLException {
        String sql = "INSERT INTO products(name, category, price, stock, description) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = db.connect();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            conn.setAutoCommit(false);
            
            pstmt.setString(1, p.getName());
            pstmt.setString(2, p.getCategory());
            pstmt.setDouble(3, p.getPrice());
            pstmt.setInt(4, p.getStock());
            pstmt.setString(5, p.getDescription());
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) p.setId(rs.getInt(1));
                }
            }
            conn.commit();
            return p;
        }
    }

    // === UPDATE ===
    public static boolean update(DBConnection db, Product p) throws SQLException {
        String sql = "UPDATE products SET name=?, category=?, price=?, stock=?, description=? WHERE id=?";
        try (Connection conn = db.connect();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            conn.setAutoCommit(false);
            
            pstmt.setString(1, p.getName());
            pstmt.setString(2, p.getCategory());
            pstmt.setDouble(3, p.getPrice());
            pstmt.setInt(4, p.getStock());
            pstmt.setString(5, p.getDescription());
            pstmt.setInt(6, p.getId());
            
            int affected = pstmt.executeUpdate();
            conn.commit();
            return affected > 0;
        }
    }

    // === DELETE ===
    public static boolean delete(DBConnection db, int id) throws SQLException {
        String sql = "DELETE FROM products WHERE id=?";
        try (Connection conn = db.connect();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            conn.setAutoCommit(false);
            pstmt.setInt(1, id);
            int affected = pstmt.executeUpdate();
            conn.commit();
            return affected > 0;
        }
    }

    // === Helpers for Safe Query Execution ===
    
    public static List<Product> queryToModels(DBConnection db, String sql, Object... params) throws SQLException {
        List<Product> list = new ArrayList<>();
        try (Connection conn = db.connect();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            setParams(pstmt, params);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) list.add(toModel(rs));
            }
        }
        return list;
    }
    
    public static List<List<Object>> query(DBConnection db, String sql, Object... params) throws SQLException {
        List<List<Object>> rows = new ArrayList<>();
        try (Connection conn = db.connect();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            setParams(pstmt, params);
            try (ResultSet rs = pstmt.executeQuery()) {
                int col = rs.getMetaData().getColumnCount();
                while (rs.next()) rows.add(toRow(rs, col));
            }
        }
        return rows;
    }

    private static void setParams(PreparedStatement pstmt, Object... params) throws SQLException {
        if (params != null) {
            for (int i = 0; i < params.length; i++) {
                pstmt.setObject(i + 1, params[i]);
            }
        }
    }
    
    // === Mapping ResultSet -> Plain Object (List<Object>) ===
    public static List<Object> toRow(ResultSet rs, int columnCount) throws SQLException {
        List<Object> row = new ArrayList<>(columnCount);
        for (int i = 1; i <= columnCount; i++) {
            row.add(rs.getObject(i));
        }
        return row;
    }
}
