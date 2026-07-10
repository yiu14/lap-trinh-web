package controller;

import dao.CourseDAO;
import model.Course;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

// Đường dẫn truy cập trên web sẽ là: http://.../courses
@WebServlet("/courses")
public class CourseServlet extends HttpServlet {
    private CourseDAO courseDAO;

    // Hàm này chạy 1 lần duy nhất khi Servlet vừa khởi động để tạo sẵn DAO
    public void init() {
        courseDAO = new CourseDAO();
    }

    // GET: Chuyên dùng để lấy giao diện hiển thị (Danh sách, Form) hoặc các lệnh gửi thẳng trên thanh địa chỉ (Xóa)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Lấy hành động (action) từ đường link. Nếu không có gì thì mặc định là hiện 'list' (danh sách)
        String action = request.getParameter("action");
        if (action == null) { action = "list"; }

        switch (action) {
            case "new":
                // Mở giao diện Form trống để thêm mới
                request.getRequestDispatcher("course-form.jsp").forward(request, response);
                break;
            case "edit":
                // 1. Lấy ID từ đường link
                int editId = Integer.parseInt(request.getParameter("id"));
                // 2. Nhờ DAO tìm dữ liệu cũ trong Database
                Course existingCourse = courseDAO.getCourseById(editId);
                // 3. Nhét dữ liệu cũ vào request và gửi sang Form để nó tự điền vào các ô
                request.setAttribute("course", existingCourse);
                request.getRequestDispatcher("course-form.jsp").forward(request, response);
                break;
            case "delete":
                // Lấy ID và nhờ DAO xóa
                int deleteId = Integer.parseInt(request.getParameter("id"));
                courseDAO.deleteCourse(deleteId);
                // Dùng mẹo Javascript để chuyển hướng mượt mà, tránh lỗi 404 trên Codespaces
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().print("<script>window.location.href='courses';</script>");
                break;
            default:
                // Nhờ DAO lấy toàn bộ danh sách, nhét vào biến 'listCourse' rồi ném sang trang danh sách hiển thị
                List<Course> listCourse = courseDAO.getAllCourses();
                request.setAttribute("listCourse", listCourse);
                request.getRequestDispatcher("course-list.jsp").forward(request, response);
                break;
        }
    }

    // POST: Chuyên dùng để nhận dữ liệu bí mật được gửi từ thẻ <form> (Lúc bấm nút Lưu/Cập nhật)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Ép kiểu chữ tiếng Việt để không bị lỗi font
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if ("insert".equals(action)) {
            // Lấy 4 thông tin người dùng vừa gõ vào form
            String studentName = request.getParameter("studentName");
            String courseName = request.getParameter("courseName");
            double fee = Double.parseDouble(request.getParameter("fee"));
            String status = request.getParameter("status");

            // Đóng gói lại thành đối tượng Course và nhờ DAO cất vào DB
            Course newCourse = new Course(0, studentName, courseName, fee, status);
            courseDAO.insertCourse(newCourse);
            
            // Xong xuôi thì đẩy về lại trang danh sách
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print("<script>window.location.href='courses';</script>");
            
        } else if ("update".equals(action)) {
            // Lấy ID ẩn (hidden) và 4 thông tin mới sửa từ form
            int id = Integer.parseInt(request.getParameter("id"));
            String studentName = request.getParameter("studentName");
            String courseName = request.getParameter("courseName");
            double fee = Double.parseDouble(request.getParameter("fee"));
            String status = request.getParameter("status");

            // Đóng gói và nhờ DAO đè lên dữ liệu cũ
            Course course = new Course(id, studentName, courseName, fee, status);
            courseDAO.updateCourse(course);

            // Quay về danh sách
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print("<script>window.location.href='courses';</script>");
        }
    }
}