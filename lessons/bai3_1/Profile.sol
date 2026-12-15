// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; // Khai báo phiên bản trình biên dịch Solidity từ 0.8.0 trở lên

contract Profile {
    // Khai báo state variable lưu tên (kiểu chuỗi, public tự động tạo hàm getter name())
    string public name;

    // Khai báo state variable lưu tuổi (kiểu số nguyên không dấu, public tự động tạo hàm getter age())
    uint public age;

    // Hàm cập nhật thông tin hồ sơ; tham số kiểu string bắt buộc có từ khóa memory (hoặc calldata)
    function setProfile(string memory _name, uint _age) public {
        name = _name; // Gán giá trị mới cho state variable name
        age = _age;   // Gán giá trị mới cho state variable age
    }
}
