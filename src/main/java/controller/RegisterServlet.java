package controller;

import util.DBConnection;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {
            // 1. Kiểm tra xem tài khoản nhập vào đã tồn tại trong hệ thống chưa
            String checkSql = "SELECT * FROM users WHERE username = ?";
            PreparedStatement checkPstmt = conn.prepareStatement(checkSql);
            checkPstmt.setString(1, user);
            ResultSet rs = checkPstmt.executeQuery();

            if (rs.next()) {
                request.setAttribute("error", "Tên tài khoản này đã tồn tại!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else {
                // 2. Nếu chưa tồn tại thì băm mật khẩu và tiến hành lưu mới
                String hashedPass = hashPassword(pass);
                String insertSql = "INSERT INTO users (username, password_hash) VALUES (?, ?)";
                PreparedStatement insertPstmt = conn.prepareStatement(insertSql);
                insertPstmt.setString(1, user);
                insertPstmt.setString(2, hashedPass);
                insertPstmt.executeUpdate();

                request.setAttribute("success", "Đăng ký thành công! Hãy quay lại đăng nhập.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        } catch (Exception e) { e.printStackTrace(); }
    }

    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) { 
            throw new RuntimeException(e); 
        }
    }
}