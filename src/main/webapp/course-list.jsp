<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Đăng ký Môn học</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: #f0f4f8; color: #2d3748; padding: 40px 20px; min-height: 100vh; }
        .container {
            background-color: #ffffff; border-radius: 12px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            max-width: 1100px; margin: 0 auto; padding: 30px; border: 1px solid #e2e8f0;
        }
        .header-flex { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 2px solid #edf2f7; }
        h2 { font-size: 24px; color: #1a365d; }
        
        .btn-add {
            background-color: #3182ce; color: white; padding: 10px 20px; 
            text-decoration: none; border-radius: 6px; font-weight: 500; font-size: 14px;
            transition: background-color 0.2s;
        }
        .btn-add:hover { background-color: #2b6cb0; }
        
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 14px 16px; text-align: left; border-bottom: 1px solid #edf2f7; }
        th { background-color: #f7fafc; color: #4a5568; font-weight: 600; font-size: 13px; text-transform: uppercase; letter-spacing: 0.5px; }
        tr:hover { background-color: #fbfbfc; }
        
        .action-links a {
            display: inline-block; padding: 6px 12px; margin-right: 5px; border-radius: 6px;
            text-decoration: none; font-size: 13px; font-weight: 500; transition: background-color 0.2s;
        }
        .btn-edit { background-color: #ebf8ff; color: #3182ce; }
        .btn-edit:hover { background-color: #bee3f8; }
        .btn-delete { background-color: #fff5f5; color: #e53e3e; }
        .btn-delete:hover { background-color: #fed7d7; }
        
        .fee-text { font-weight: 600; color: #2d3748; }
        .status { padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: 600; background-color: #edf2f7; color: #4a5568; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-flex">
            <h2>Quản lý Đăng ký Môn học</h2>
            <a href="courses?action=new" class="btn-add">+ Thêm Đăng ký mới</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th width="5%">ID</th>
                    <th width="25%">Tên Sinh viên</th>
                    <th width="25%">Tên Môn học</th>
                    <th width="15%">Học phí</th>
                    <th width="15%">Trạng thái</th>
                    <th width="15%" style="text-align: center;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="course" items="${listCourse}">
                    <tr>
                        <td style="color: #718096;">#<c:out value="${course.id}" /></td>
                        <td style="font-weight: 500;"><c:out value="${course.studentName}" /></td>
                        <td><c:out value="${course.courseName}" /></td>
                        <td class="fee-text"><fmt:formatNumber value="${course.fee}" pattern="#,###" /> đ</td>
                        <td><span class="status"><c:out value="${course.status}" /></span></td>
                        <td class="action-links" style="text-align: center;">
                            <a href="courses?action=edit&id=${course.id}" class="btn-edit">Sửa</a>
                            <a href="courses?action=delete&id=${course.id}" class="btn-delete" onclick="return confirm('Bạn có chắc muốn xóa bản ghi này?');">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>