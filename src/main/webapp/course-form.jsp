<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${course != null ? 'Sửa Đăng ký' : 'Thêm Đăng ký mới'}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f0f4f8; color: #333; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        .container {
            background-color: #ffffff; border-radius: 12px;
            box-shadow: 0 8px 24px rgba(149, 157, 165, 0.2);
            width: 100%; max-width: 480px; padding: 40px;
        }
        h2 { text-align: center; margin-bottom: 25px; color: #1a365d; font-weight: 600; font-size: 24px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 500; font-size: 14px; color: #4a5568; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 12px; font-size: 14px; color: #2d3748;
            background-color: #f7fafc; border: 1px solid #e2e8f0; border-radius: 8px;
            transition: all 0.2s ease;
        }
        input:focus, select:focus { outline: none; border-color: #3182ce; background-color: #fff; box-shadow: 0 0 0 3px rgba(49, 130, 206, 0.15); }
        
        button {
            cursor: pointer; background-color: #3182ce; color: white; border: none;
            font-size: 15px; font-weight: 600; padding: 14px; border-radius: 8px; width: 100%; 
            margin-top: 15px; transition: background-color 0.2s;
        }
        button:hover { background-color: #2b6cb0; }
        a.back-link {
            display: block; text-align: center; margin-top: 20px; text-decoration: none; 
            color: #718096; font-size: 14px; transition: color 0.2s;
        }
        a.back-link:hover { color: #2b6cb0; text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2>${course != null ? 'Cập nhật Thông tin' : 'Đăng ký Môn học'}</h2>
        
        <form action="courses?action=${course != null ? 'update' : 'insert'}" method="POST">
            <c:if test="${course != null}">
                <input type="hidden" name="id" value="${course.id}" />
            </c:if>

            <div class="form-group">
                <label>Tên Sinh viên</label>
                <input type="text" name="studentName" value="${course.studentName}" required>
            </div>
            <div class="form-group">
                <label>Tên Môn học</label>
                <input type="text" name="courseName" value="${course.courseName}" required>
            </div>

            <div style="display: flex; gap: 15px;">
                <div class="form-group" style="flex: 1;">
                    <label>Học phí (VNĐ)</label>
                    <input type="number" name="fee" value="${course.fee}" required>
                </div>
                <div class="form-group" style="flex: 1;">
                    <label>Trạng thái</label>
                    <select name="status" required>
                        <option value="Chưa thanh toán" ${course != null && course.status == 'Chưa thanh toán' ? 'selected' : ''}>Chưa thanh toán</option>
                        <option value="Đã thanh toán" ${course != null && course.status == 'Đã thanh toán' ? 'selected' : ''}>Đã thanh toán</option>
                        <option value="Đã hủy" ${course != null && course.status == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                </div>
            </div>
            
            <button type="submit">${course != null ? 'Lưu Cập nhật' : 'Thêm Đăng ký'}</button>
        </form>
        <a href="courses" class="back-link">← Quay lại danh sách</a>
    </div>
</body>
</html>