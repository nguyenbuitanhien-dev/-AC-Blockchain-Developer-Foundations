pragma solidity ^0.8.0; 

contract VotingEligibility {
    uint public minAge = 18;

    address public owner;
    constructor() {
        owner = msg.sender; 
    }

    // Hàm kiểm tra đủ tuổi hay chưa; dùng "view" vì chỉ đọc minAge, không sửa dữ liệu trên blockchain
    function checkEligibility(uint age) public view returns (bool) {
        if (age >= minAge) {
            return true;
        } else {
            return false;
        }
    }

    // Hàm cập nhật tuổi tối thiểu; chỉ owner mới được gọi thành công
    function updateMinAge(uint newMinAge) public {
        require(msg.sender == owner, "Only owner can update minAge");
        minAge = newMinAge; // Cập nhật giá trị mới cho minAge
    }
}
