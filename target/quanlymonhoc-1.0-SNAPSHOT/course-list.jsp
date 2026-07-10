<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Đăng ký Môn học</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            background-image: url('https://cdn-media.sforum.vn/storage/app/media/THANHAN/hinh-nen-dong-dep-32.gif'); 
            background-size: cover; background-position: center; background-attachment: fixed;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            color: #ffffff; padding: 40px 20px; min-height: 100vh;
        }
        .container {
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.1) 0%, rgba(255, 255, 255, 0.02) 100%);
            backdrop-filter: blur(15px); -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2); box-shadow: 0 15px 45px rgba(0, 0, 0, 0.4);
            border-radius: 20px; max-width: 1000px; margin: 0 auto; padding: 30px 40px;
        }
        .header-flex { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        h2 { font-size: 28px; text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5); letter-spacing: 1px; }
        
        .btn-add {
            background: linear-gradient(45deg, #fc00b0, #7a00ff); color: white; padding: 12px 24px; 
            text-decoration: none; border-radius: 12px; font-weight: 600;
            box-shadow: 0 6px 15px rgba(252, 0, 176, 0.3); transition: all 0.3s ease;
        }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(252, 0, 176, 0.6); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 16px; text-align: left; border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        th { background-color: rgba(0, 0, 0, 0.4); color: #fff; text-transform: uppercase; font-size: 13px; letter-spacing: 1px; }
        tr { transition: background-color 0.2s ease; }
        tr:hover { background-color: rgba(255, 255, 255, 0.15); }
        
        .action-links a {
            display: inline-block; padding: 6px 14px; margin-right: 5px; border-radius: 8px;
            text-decoration: none; font-size: 13px; font-weight: bold; transition: all 0.3s ease;
        }
        .btn-edit { background: rgba(0, 123, 255, 0.2); color: #66b2ff; border: 1px solid rgba(0, 123, 255, 0.5); }
        .btn-edit:hover { background: rgba(0, 123, 255, 0.8); color: white; box-shadow: 0 0 10px rgba(0, 123, 255, 0.5); }
        
        .btn-delete { background: rgba(220, 53, 69, 0.2); color: #ff6b6b; border: 1px solid rgba(220, 53, 69, 0.5); }
        .btn-delete:hover { background: rgba(220, 53, 69, 0.8); color: white; box-shadow: 0 0 10px rgba(220, 53, 69, 0.5); }
        
        .highlight { color: #00ffcc; font-weight: bold; }
        .status { padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; background: rgba(255,255,255,0.2); }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-flex">
            <h2>📚 Quản lý Đăng ký Môn học</h2>
            <a href="courses?action=new" class="btn-add">+ Thêm Đăng ký</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên Sinh viên</th>
                    <th>Tên Môn học</th>
                    <th>Học phí</th>
                    <th>Trạng thái</th>
                    <th style="text-align: center;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="course" items="${listCourse}">
                    <tr>
                        <td>#<c:out value="${course.id}" /></td>
                        <td style="font-weight: 600; font-size: 15px;"><c:out value="${course.studentName}" /></td>
                        <td><c:out value="${course.courseName}" /></td>
                        <td class="highlight"><fmt:formatNumber value="${course.fee}" pattern="#,###" /> đ</td>
                        <td><span class="status"><c:out value="${course.status}" /></span></td>
                        <td class="action-links" style="text-align: center;">
                            <a href="courses?action=edit&id=${course.id}" class="btn-edit">Sửa</a>
                            <a href="courses?action=delete&id=${course.id}" class="btn-delete" onclick="return confirm('Xóa đăng ký của sinh viên: ${course.studentName}?');">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>