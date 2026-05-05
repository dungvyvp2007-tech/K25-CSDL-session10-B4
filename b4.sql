CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT DEFAULT 0,
    -- Thêm Index cơ bản nếu cần tìm theo Tên hoặc Hạn sử dụng riêng lẻ
    INDEX idx_drug_name (Drug_Name),
    INDEX idx_expiry_date (Expiry_Date)
);

-- Chiến lược Index: * Dùng Composite Index (Drug_Name, Expiry_Date) nếu thường xuyên truy vấn kết hợp cả hai. Nó hiệu quả hơn và tốn ít tài nguyên hơn 2 Index đơn lẻ.
-- Kỹ thuật kiểm tra: Luôn sử dụng lệnh EXPLAIN trước câu lệnh SELECT. Nếu type là ALL (quét toàn bộ bảng), bạn cần phải xem lại Index ngay lập tức.
-- Vấn đề LIKE '%keyword%': * Lý do: Ký tự % ở đầu làm "vô hiệu hóa" Index vì cơ chế cây B-Tree không thể tìm kiếm theo thứ tự từ trái sang phải.
-- Hậu quả: Hệ thống phải duyệt toàn bộ dữ liệu (Full Table Scan), gây chậm ứng dụng.
-- Giải pháp tối ưu: * Sử dụng Full-Text Search (Index FULLTEXT) để tìm kiếm từ khóa.
