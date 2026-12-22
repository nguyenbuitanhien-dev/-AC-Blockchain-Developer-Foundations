// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; // Khai báo phiên bản Solidity từ 0.8.0 trở lên

contract StudentRegistry {
    // Định nghĩa kiểu dữ liệu tự tạo (struct) mô tả thông tin một sinh viên
    struct Student {
        string name;       // Tên sinh viên
        uint age;          // Tuổi sinh viên
        bool isRegistered; // Trạng thái đã đăng ký hay chưa (mặc định là false)
    }

    // Ánh xạ địa chỉ ví -> thông tin Student; private để đóng gói dữ liệu, đọc qua các hàm getter bên dưới
    mapping(address => Student) private students;

    // Hàm đăng ký cho chính người gọi (msg.sender); tham số string bắt buộc dùng memory
    function register(string memory name, uint age) public {
        // Chặn đăng ký lần 2 nếu địa chỉ này đã có isRegistered == true
        require(!students[msg.sender].isRegistered, "Student already registered");

        // Lưu thông tin sinh viên vào storage tại vị trí key = msg.sender
        students[msg.sender] = Student(name, age, true);
    }

    // Hàm xem thông tin sinh viên theo địa chỉ ví; view vì chỉ đọc dữ liệu, không sửa blockchain
    function getStudent(address user) public view returns (string memory, uint, bool) {
        Student memory student = students[user]; // Sao chép dữ liệu từ storage sang memory để đọc
        return (student.name, student.age, student.isRegistered);
    }

    // Hàm kiểm tra nhanh một địa chỉ ví đã đăng ký hay chưa
    function isStudentRegistered(address user) public view returns (bool) {
        return students[user].isRegistered;
    }
}
