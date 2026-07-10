<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký Tài khoản</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            background-image: url('https://cdn-media.sforum.vn/storage/app/media/THANHAN/hinh-nen-dong-dep-32.gif'); 
            background-size: cover; background-position: center; background-attachment: fixed;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            color: #ffffff; display: flex; align-items: center; justify-content: center; min-height: 100vh;
        }
        .container {
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.15) 0%, rgba(255, 255, 255, 0.05) 100%);
            backdrop-filter: blur(25px); -webkit-backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.2); border-top: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 15px 45px rgba(0, 0, 0, 0.4); border-radius: 24px;
            width: 100%; max-width: 400px; padding: 40px 30px;
        }
        h2 { text-align: center; margin-bottom: 10px; font-weight: 700; text-shadow: 0 2px 4px rgba(0,0,0,0.4); }
        .subtitle { text-align: center; font-size: 14px; color: rgba(255,255,255,0.6); margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 14px; }
        input[type="text"], input[type="password"] {
            background: rgba(255, 255, 255, 0.1); border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 12px; display: block; width: 100%; padding: 12px 15px; font-size: 15px; 
            color: #ffffff; transition: all 0.3s ease; box-shadow: inset 0 2px 6px rgba(0,0,0,0.15);
        }
        input:focus { outline: none; background: rgba(255, 255, 255, 0.25); border-color: #ffffff; box-shadow: 0 0 10px rgba(255,255,255,0.3); }
        
        button {
            cursor: pointer; background: linear-gradient(45deg, #00c6ff, #0072ff); border: none; color: white;
            font-size: 16px; font-weight: 600; margin-top: 10px; padding: 14px; border-radius: 14px; width: 100%; 
            transition: all 0.3s ease; box-shadow: 0 6px 15px rgba(0,0,0,0.4);
        }
        button:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(0, 114, 255, 0.6); }
        
        .error-msg { background: rgba(220, 53, 69, 0.2); border: 1px solid rgba(220, 53, 69, 0.4); color: #ff8787; padding: 10px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; text-align: center; }
        .success-msg { background: rgba(40, 167, 69, 0.2); border: 1px solid rgba(40, 167, 69, 0.4); color: #72f58e; padding: 10px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; text-align: center; }
        .switch-link { text-align: center; margin-top: 25px; font-size: 14px; color: rgba(255,255,255,0.7); }
        .switch-link a { color: #00ffcc; text-decoration: none; font-weight: 600; }
        .switch-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2>ĐĂNG KÝ</h2>
        <div class="subtitle">Tạo tài khoản quản lý mới</div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>
        <% if (request.getAttribute("success") != null) { %>
            <div class="success-msg"><%= request.getAttribute("success") %></div>
        <% } %>

        <form action="register" method="POST">
            <div class="form-group">
                <label>Tài khoản</label>
                <input type="text" name="username" placeholder="Nhập tên tài khoản muốn tạo..." required>
            </div>
            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="password" placeholder="Nhập mật khẩu..." required>
            </div>
            <button type="submit">Đăng ký tài khoản</button>
        </form>
        
        <div class="switch-link">
            Đã có tài khoản? <a href="login.jsp">Đăng nhập</a>
        </div>
    </div>
</body>
</html>