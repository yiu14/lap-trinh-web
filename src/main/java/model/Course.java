package model;


public class Course {
    
    private int id;
    private String studentName;
    private String courseName;
    private double fee;
    private String status;

    // Hàm khởi tạo rỗng 
    public Course() {}

    // Hàm khởi tạo có đầy đủ thông tin (dùng khi lấy từ DB ra hoặc tạo mới để nhét vào DB)
    public Course(int id, String studentName, String courseName, double fee, String status) {
        this.id = id;
        this.studentName = studentName;
        this.courseName = courseName;
        this.fee = fee;
        this.status = status;
    }

    // Các hàm Getter (lấy dữ liệu ra) và Setter (nhét dữ liệu vào) cho từng thuộc tính
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public double getFee() { return fee; }
    public void setFee(double fee) { this.fee = fee; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}