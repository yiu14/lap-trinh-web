package dao;

import model.Course;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

// DAO (Data Access Object) là nơi chứa toàn bộ các câu lệnh SQL tác động vào Database
public class CourseDAO {

    // 1. Hàm lấy toàn bộ danh sách đăng ký môn học
    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT * FROM courses";
        
        // Cú pháp try-with-resources: Tự động đóng kết nối (conn, pstmt, rs) sau khi chạy xong để đỡ tốn RAM
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            // rs.next() duyệt qua từng dòng dữ liệu lấy được từ MySQL
            while (rs.next()) {
                // Đóng gói từng dòng dữ liệu vào đối tượng Course và nhét vào danh sách
                courses.add(new Course(
                    rs.getInt("id"), rs.getString("student_name"), 
                    rs.getString("course_name"), rs.getDouble("fee"), rs.getString("status")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return courses; // Trả về danh sách để Servlet mang đi hiển thị
    }

    // 2. Hàm thêm một lượt đăng ký mới
    public void insertCourse(Course course) {
        // Dùng dấu ? để chống hacker tiêm mã độc (SQL Injection)
        String sql = "INSERT INTO courses (student_name, course_name, fee, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            // Thay thế các dấu ? bằng dữ liệu thực tế do người dùng nhập vào
            pstmt.setString(1, course.getStudentName());
            pstmt.setString(2, course.getCourseName());
            pstmt.setDouble(3, course.getFee());
            pstmt.setString(4, course.getStatus());
            pstmt.executeUpdate(); // Thực thi lệnh thêm
        } catch (Exception e) { e.printStackTrace(); }
    }

    // 3. Hàm tìm kiếm đúng 1 môn học dựa vào ID (dùng để điền sẵn vào Form lúc Sửa)
    public Course getCourseById(int id) {
        Course course = null;
        String sql = "SELECT * FROM courses WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id); // Điền ID vào dấu ?
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) { // Nếu tìm thấy
                course = new Course(
                    rs.getInt("id"), rs.getString("student_name"), 
                    rs.getString("course_name"), rs.getDouble("fee"), rs.getString("status")
                );
            }
        } catch (Exception e) { e.printStackTrace(); }
        return course;
    }

    // 4. Hàm lưu lại dữ liệu sau khi sửa
    public void updateCourse(Course course) {
        String sql = "UPDATE courses SET student_name = ?, course_name = ?, fee = ?, status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            // Điền 5 thông tin vào 5 dấu ? tương ứng
            pstmt.setString(1, course.getStudentName());
            pstmt.setString(2, course.getCourseName());
            pstmt.setDouble(3, course.getFee());
            pstmt.setString(4, course.getStatus());
            pstmt.setInt(5, course.getId()); // ID nằm ở cuối cùng phần WHERE
            pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // 5. Hàm xóa 1 lượt đăng ký
    public void deleteCourse(int id) {
        String sql = "DELETE FROM courses WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}