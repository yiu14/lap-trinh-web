<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Quản lý của Yiu</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        body { 
            /* BACKGROUND: Hình tiệm đồ dễ thương */
            background-image: url('images/bg.jpg'); 
            background-size: cover; 
            background-position: center; 
            background-attachment: fixed;
            color: #333; display: flex; align-items: center; justify-content: center; min-height: 100vh; 
        }

        .container {
            /* NỀN FORM: Trắng hơi trong suốt để nổi bật trên background rực rỡ */
            background-color: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
            width: 100%; max-width: 400px; padding: 40px 30px;
        }

        .logo-img {
            /* LOGO: Bé gái hoa hướng dương */
            width: 160px; 
            height: 160px;
            object-fit: cover;
            border-radius: 50%; /* Cắt tròn hình ảnh như một chiếc sticker */
            margin: 0 auto 15px; 
            display: block; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 { text-align: center; margin-bottom: 8px; color: #6b4c3a; font-size: 26px; font-weight: 700; }
        .subtitle { text-align: center; font-size: 14px; color: #8c6b5d; margin-bottom: 30px; font-weight: 500; }
        
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 14px; color: #5c4033; }
        
        input[type="text"], input[type="password"] {
            width: 100%; padding: 12px; font-size: 14px; color: #333;
            background-color: #fdfaf7; border: 2px solid #eaddd3; border-radius: 12px; transition: all 0.3s ease;
        }
        input:focus { outline: none; border-color: #d4a373; box-shadow: 0 0 0 3px rgba(212, 163, 115, 0.2); background-color: #fff; }
        
        button {
            cursor: pointer; 
            background-color: #d4a373; /* Tone màu cam đất/hướng dương */
            color: white; border: none; font-size: 16px; font-weight: 700; padding: 14px; 
            border-radius: 12px; width: 100%; transition: all 0.2s ease;
            box-shadow: 0 4px 10px rgba(212, 163, 115, 0.3);
        }
        button:hover { background-color: #bc8a5f; transform: translateY(-2px); box-shadow: 0 6px 15px rgba(212, 163, 115, 0.4); }
        
        .error-msg { background-color: #fff5f5; color: #c53030; border: 1px solid #fed7d7; padding: 10px; border-radius: 8px; font-size: 13px; text-align: center; margin-bottom: 20px; font-weight: 500; }
    </style>
</head>
<body>
    <div class="container">
        <img src="images/logo.jpg" class="logo-img" alt="Logo Yiu">
        
        <h2>Đăng nhập</h2>
        <div class="subtitle">Quản lý dễ dàng – Học tập hiệu quả 🌻</div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="login" method="POST">
            <div class="form-group">
                <label>Tài khoản</label>
                <input type="text" name="username" placeholder="Nhập tài khoản" required>
            </div>
            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="password" placeholder="Nhập mật khẩu" required>
            </div>
            <button type="submit">Vào học thôi!</button>
        </form>
    </div>
</body>
</html>