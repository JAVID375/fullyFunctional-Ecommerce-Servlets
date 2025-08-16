package com.example;

import java.sql.*;

import java.util.ArrayList;
import java.util.List;
import com.example.model.*;

public class ProductDAO {
    private Connection con;

    public ProductDAO(Connection con) {
        this.con = con;
    }

    public List<Product> getAllProductsDecor() throws SQLException {
        List<Product> products = new ArrayList<>();
        String query = "SELECT * FROM products where category ='Decoration'";
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(query);

        while (rs.next()) {
            Product p = new Product();
            p.setId(rs.getInt("PRODUCT_ID"));
            p.setName(rs.getString("PRODUCT_NAME"));
            p.setDescription(rs.getString("DESCRIPTION"));
            p.setPrice(rs.getDouble("PRICE"));
            p.setImagePath(rs.getString("IMAGE_PATH"));
            p.setCategory(rs.getString("CATEGORY"));
            products.add(p);
        }
        return products;
    }
    
    public List<Product> getAllProductsElectro() throws SQLException {
        List<Product> products = new ArrayList<>();
        String query = "SELECT * FROM products where category ='Electronics'";
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(query);

        while (rs.next()) {
            Product p = new Product();
            p.setId(rs.getInt("PRODUCT_ID"));
            p.setName(rs.getString("PRODUCT_NAME"));
            p.setDescription(rs.getString("DESCRIPTION"));
            p.setPrice(rs.getDouble("PRICE"));
            p.setImagePath(rs.getString("IMAGE_PATH"));
            p.setCategory(rs.getString("CATEGORY"));
            products.add(p);
        }
        return products;
    }
    
    public List<Product> getAllProductsFashion() throws SQLException {
        List<Product> products = new ArrayList<>();
        String query = "SELECT * FROM products where category ='Fashion'";
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(query);

        while (rs.next()) {
            Product p = new Product();
            p.setId(rs.getInt("PRODUCT_ID"));
            p.setName(rs.getString("PRODUCT_NAME"));
            p.setDescription(rs.getString("DESCRIPTION"));
            p.setPrice(rs.getDouble("PRICE"));
            p.setImagePath(rs.getString("IMAGE_PATH"));
            p.setCategory(rs.getString("CATEGORY"));
            products.add(p);
        }
        return products;
    }
}
