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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String hashedPass = hashPassword(pass);

        try (Connection conn = DBConnection.getConnection()) {
            // NẾU KẾT NỐI DB BỊ LỖI (null), IN LỖI RA MÀN HÌNH 
            if (conn == null) {
                request.setAttribute("error", "LỖI NẶNG: Không thể kết nối Database! (Xem Terminal để biết chi tiết)");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return; // Ngắt lệnh ngay lập tức
            }

            String sql = "SELECT * FROM users WHERE username = ? AND password_hash = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, user);
            pstmt.setString(2, hashedPass);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                // Dùng Header để chuyển hướng
                String host = request.getHeader("X-Forwarded-Host");
                String proto = request.getHeader("X-Forwarded-Proto");
                
                if (host != null && proto != null) {
                    response.sendRedirect(proto + "://" + host + "/courses");
                } else {
                    response.sendRedirect(request.getContextPath() + "/courses");
                }
            } else {
                request.setAttribute("error", "Sai tài khoản hoặc mật khẩu!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
            // NẾU CÓ BẤT KỲ LỖI GÌ KHÁC (CRASH), BẮT LẠI VÀ IN LÊN FORM LOGIN
            request.setAttribute("error", "Lỗi Hệ thống (Crash): " + e.toString());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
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