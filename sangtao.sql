/* =========================================================================
   BÀI TẬP: BÁO CÁO "ĐỘ LỆCH HỌC PHÍ"
   -------------------------------------------------------------------------
   Mục tiêu: So sánh giá từng khóa học với mức trung bình của toàn sàn.
   ========================================================================= */

-- 1. GIẢI PHÁP KIẾN TRÚC:
/* 
   Tác dụng của Scalar Subquery (Truy vấn lồng đơn trị) trong mệnh đề SELECT:
   
   - Khả năng xử lý đa cấp độ: Scalar Subquery cho phép chúng ta tính toán một giá trị 
     tổng hợp (như AVG, SUM, COUNT) từ toàn bộ bảng và "đính kèm" nó vào từng dòng 
     dữ liệu chi tiết mà không làm thay đổi cấu trúc dòng của bảng chính.
     
   - Giải quyết bài toán: 
     + Nếu dùng GROUP BY, SQL sẽ gộp các dòng lại, làm mất đi tên từng khóa học.
     + Bằng cách đặt Subquery trong SELECT, chúng ta tạo ra một "cột ảo" chứa 
       giá trung bình cố định cho mọi dòng, từ đó dễ dàng thực hiện phép trừ để 
       tính toán độ lệch cho từng khóa học cụ thể[cite: 1].
*/

-- 2. THỰC THI (IMPLEMENTATION):

SELECT 
    title, 
    price,
    -- Tính mức chênh lệch: Giá hiện tại - Giá trung bình sàn
    (price - (SELECT AVG(price) FROM Courses)) AS Price_Difference
FROM 
    Courses;

