// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; // Khai báo phiên bản Solidity từ 0.8.0 trở lên

contract Voting {
    // Cấu trúc lưu thông tin một ứng viên
    struct Candidate {
        string name;    // Tên ứng viên
        uint voteCount; // Số phiếu bầu hiện tại
    }

    // Ánh xạ ID (1, 2, 3...) -> thông tin ứng viên; private để đọc thống nhất qua getCandidate()
    mapping(uint => Candidate) private candidates;

    // Ánh xạ địa chỉ ví -> đã vote hay chưa; public để tự kiểm tra trạng thái bỏ phiếu
    mapping(address => bool) public hasVoted;

    // Địa chỉ ví của admin (người deploy contract)
    address public owner;

    // Tổng số ứng viên đã tạo (mặc định = 0, tăng lên trước khi lưu để ID bắt đầu từ 1)
    uint public candidateCount;

    // Sự kiện ghi log mỗi khi có người bỏ phiếu thành công
    event Voted(address voter, uint candidateId);

    // Chạy 1 lần duy nhất khi deploy để ghi nhận người tạo contract làm owner
    constructor() {
        owner = msg.sender;
    }

    // Bộ lọc giới hạn chỉ owner mới được phép gọi hàm gắn modifier này
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can add candidates");
        _;
    }

    // Thêm ứng viên mới (chỉ owner); tham số string dùng memory
    function addCandidate(string memory name) public onlyOwner {
        candidateCount++; // Tăng trước để ID bắt đầu từ 1 (tránh trùng giá trị mặc định 0)
        candidates[candidateCount] = Candidate(name, 0);
    }

    // Bỏ phiếu cho ứng viên theo candidateId
    function vote(uint candidateId) public {
        // 1. Chặn người dùng bỏ phiếu lần thứ 2
        require(!hasVoted[msg.sender], "You have already voted");

        // 2. Kiểm tra ID ứng viên có nằm trong khoảng hợp lệ [1 .. candidateCount] không
        require(candidateId > 0 && candidateId <= candidateCount, "Invalid candidate ID");

        // 3. Cộng 1 phiếu, đánh dấu đã vote và phát event ghi log
        candidates[candidateId].voteCount += 1;
        hasVoted[msg.sender] = true;
        emit Voted(msg.sender, candidateId);
    }

    // Xem tên và số phiếu của ứng viên theo ID; view vì chỉ đọc dữ liệu
    function getCandidate(uint candidateId) public view returns (string memory, uint) {
        require(candidateId > 0 && candidateId <= candidateCount, "Invalid candidate ID");
        Candidate memory candidate = candidates[candidateId]; // Sao chép sang memory để đọc
        return (candidate.name, candidate.voteCount);
    }
}
