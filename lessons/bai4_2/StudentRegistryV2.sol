// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; // Khai báo phiên bản Solidity từ 0.8.0 trở lên

contract StudentRegistryV2 {
    // Cấu trúc lưu thông tin một sinh viên (giữ nguyên từ Bài 4.1)
    struct Student {
        string name;       // Tên sinh viên
        uint age;          // Tuổi sinh viên
        bool isRegistered; // Trạng thái đã đăng ký hay chưa
    }

    // Ánh xạ địa chỉ ví -> Student; private để đóng gói dữ liệu, đọc qua getStudent / isStudentRegistered
    mapping(address => Student) private students;

    // Địa chỉ ví của chủ sở hữu (người deploy contract); public để ai cũng kiểm tra được
    address public owner;

    // Sự kiện ghi log lên blockchain khi thêm sinh viên thành công (indexed giúp lọc log theo user)
    event StudentAdded(address indexed user, string name, uint age);

    // Khởi tạo 1 lần duy nhất khi deploy: gán người deploy làm owner
    constructor() {
        owner = msg.sender;
    }

    // Bộ lọc (modifier) giới hạn chỉ owner mới được chạy hàm gắn modifier này
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _; // Đại diện cho phần code của hàm sẽ chạy tiếp nếu điều kiện trên đúng
    }

    // Hàm thêm sinh viên; chỉ owner được gọi nhờ gắn modifier onlyOwner
    function addStudent(address user, string memory name, uint age) public onlyOwner {
        // Chặn thêm trùng nếu địa chỉ user đã đăng ký trước đó
        require(!students[user].isRegistered, "Student already registered");

        // Lưu thông tin sinh viên vào storage theo key = user
        students[user] = Student(name, age, true);

        // Phát sự kiện StudentAdded để ghi nhận giao dịch vào nhật ký (logs) của blockchain
        emit StudentAdded(user, name, age);
    }

    // Hàm xem thông tin sinh viên theo địa chỉ ví; view vì chỉ đọc dữ liệu
    function getStudent(address user) public view returns (string memory, uint, bool) {
        Student memory student = students[user]; // Tạo bản sao tạm trong memory để đọc
        return (student.name, student.age, student.isRegistered);
    }

    // Hàm kiểm tra nhanh một địa chỉ ví đã đăng ký hay chưa
    function isStudentRegistered(address user) public view returns (bool) {
        return students[user].isRegistered;
    }
}
