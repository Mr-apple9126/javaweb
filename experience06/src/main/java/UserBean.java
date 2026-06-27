package com.example;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserBean {
    // 属性
    private String username;
    private String password;
    private String email;

    // getter & setter
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // 1. 验证格式（题目要求）
    public boolean validate() {
        if (username == null || !username.matches("[a-zA-Z0-9]{5,10}"))
            return false;
        if (password == null || !password.matches("^(?=.*[a-zA-Z])(?=.*\\d).{6,12}$"))
            return false;
        if (email == null || !email.matches("^.+@.+\\..+$"))
            return false;
        return true;
    }

    // 2. 保存到数据库（题目要求）
    public boolean save() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/jdbc?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai",
                    "root", "Liumingyang001!" // 改成你自己的数据库密码
            );

            String sql = "INSERT INTO users(username,password,email) VALUES(?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            pstmt.setString(3, email);

            int rows = pstmt.executeUpdate();
            pstmt.close();
            conn.close();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 登录验证：查询数据库
    public boolean loginCheck() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/jdbc?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai",
                    "root", "Liumingyang001!");

            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);

            ResultSet rs = pstmt.executeQuery();
            boolean ok = rs.next();

            rs.close();
            pstmt.close();
            conn.close();
            return ok;

        } catch (Exception e) {
            return false;
        }
    }
}