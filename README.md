# README - Dự Án Thiết Kế Hệ Thống Zynq SoC

## Tổng Quan

Đây là một dự án  dành cho học tập và thực hành thiết kế hệ thống nhúng trên nền tảng **Xilinx Zynq System-on-Chip (SoC)**. Dự án bao gồm sáu bài thực hành (Lab 1 - Lab 6) được thiết kế để hướng dẫn người dùng qua quá trình phát triển phần cứng và phần mềm từ cơ bản đến nâng cao.

## Mục Đích

Mục tiêu chính của dự án là:
- Cung cấp kỹ năng cần thiết để phát triển hệ thống nhúng phức tạp
- Giúp người dùng hiểu rõ và sử dụng các công cụ nâng cao trong Vivado và Vitis IDE
- Hướng dẫn tạo dựng các thành phần nâng cao của hệ thống nhúng
- Cho phép thiết kế các hệ thống phức tạp trên nền tảng Zynq SoC

## Cấu Trúc Dự Án

### Các Phòng Thí Nghiệm (Labs)

#### **Lab 1: Khởi Đầu với Zynq**
- Bài thực hành đầu tiên để làm quen với môi trường Vivado
- Tập trung vào kiểm tra bộ nhớ (memory test) của hệ thống
- Thiết lập nền tảng cơ bản cho hệ thống Zynq
- **Nội dung chính**: Kiểm tra và cấu hình bộ nhớ, UART giao tiếp cơ bản

#### **Lab 2: Điều Khiển GPIO - Công Tắc và Nút Nhấn**
- Giới thiệu về việc sử dụng GPIO (General Purpose Input/Output)
- Học cách đọc dữ liệu từ các công tắc DIP (DIP switches) và nút nhấn (push buttons)
- Xử lý tín hiệu nhập từ các thiết bị ngoài
- **Nội dung chính**: Khởi tạo GPIO, đọc trạng thái từ công tắc và nút nhấn, xuất dữ liệu qua UART

#### **Lab 3: Hệ Thống Kỹ Thuật Số Nâng Cao**
- Thiết kế với các khối IP phức tạp hơn
- Tập trung vào Block Design (BD) trong Vivado
- Cấu hình hệ thống phần cứng tiên tiến
- **Nội dung chính**: Thiết kế các thành phần phần cứng tùy chỉnh, tích hợp multiple IP

#### **Lab 4: Thành Phần IP Tùy Chỉnh - LED Driver**
- Phát triển một IP custom (tùy chỉnh) cho điều khiển LED
- Tích hợp thành phần IP vào hệ thống chính
- Giao tiếp giữa phần mềm và phần cứng tùy chỉnh
- **Nội dung chính**: 
  - Tạo LED_IP driver custom
  - Đọc trạng thái công tắc DIP
  - Xuất giá trị lên LED thông qua custom IP
  - Xử lý nút nhấn

#### **Lab 5: Thiết Kế Nâng Cao**
- Bài thực hành trung gian/nâng cao
- Tích hợp nhiều module IP khác nhau
- Tối ưu hóa giao tiếp giữa phần cứng và phần mềm

#### **Lab 6: Hệ Thống Hoàn Chỉnh với IP Toán Học**
- Lab cuối cùng tích hợp tất cả kiến thức đã học
- Thêm các thành phần IP tính toán (Math IP)
- Giao tiếp phức tạp với nhiều peripheral
- **Nội dung chính**:
  - Khởi tạo GPIO cho switches, LEDs, và buttons
  - Tích hợp Math IP cho các tính toán
  - Đọc/ghi dữ liệu từ các IP khác nhau
  - Xử lý tín hiệu nhập vào một cách toàn diện

### Thư Mục Hỗ Trợ

#### **led_ip/**
- Thư mục chứa mã nguồn và cấu hình của IP custom LED driver
- Bao gồm repository IP, file cấu hình, và driver support

#### **test/**
- Các dự án test hoặc prototype để kiểm tra các tính năng

## Công Nghệ & Công Cụ Sử Dụng

- **Xilinx Vivado**: Thiết kế phần cứng, Block Design, synthesis, implementation
- **Xilinx Vitis IDE**: Phát triển phần mềm nhúng, compile, debug
- **Zynq-7000 Platform**: Nền tảng phần cứng
- **Vivado HLS**: Tối ưu hóa phần cứng (nếu được sử dụng)

## Các Khái Niệm Chính Được Đề Cập

1. **Processor System Design**: Thiết kế hệ thống xử lý trên Zynq
2. **Block Design**: Tạo và tích hợp các block IP trong Vivado
3. **Custom IP Development**: Phát triển IP tùy chỉnh
4. **Hardware-Software Co-design**: Thiết kế phối hợp phần cứng-phần mềm
5. **GPIO Control**: Điều khiển và giao tiếp với GPIO
6. **UART Communication**: Giao tiếp serial cơ bản
7. **AXI Protocol**: Giao thức kết nối trên hệ thống Zynq
8. **Embedded Systems**: Phát triển hệ thống nhúng phức tạp

## Quy Trình Phát Triển Chung

Mỗi lab thường tuân theo quy trình:
1. **Thiết Kế Phần Cứng** (Vivado):
   - Tạo Block Design
   - Thêm các IP cần thiết
   - Cấu hình kết nối
   - Synthesis và Implementation

2. **Phát Triển Phần Mềm** (Vitis):
   - Tạo ứng dụng C/C++
   - Sử dụng Xilinx drivers và libraries
   - Giao tiếp với phần cứng qua memory-mapped I/O
   - Compile và build

3. **Kiểm Thử & Debug**:
   - Tải bit file lên board
   - Chạy ứng dụng
   - Kiểm tra kết quả qua UART hoặc GPIO

## Hướng Dẫn Sử Dụng

1. Để bắt đầu, hãy mở Vivado từ thư mục lab tương ứng (ví dụ: `lab1/lab1.xpr`)
2. Thiết kế phần cứng theo hướng dẫn từng bước
3. Sau khi hoàn thành phần cứng, mở Vitis IDE để phát triển phần mềm
4. Trong Vitis, tạo platform application với BSP từ XSA file của Vivado
5. Viết mã C/C++ để điều khiển phần cứng
6. Download bitstream lên Zynq board và chạy ứng dụng

## Điều Kiện Tiên Quyết

- Kiến thức cơ bản về thiết kế kỹ thuật số (digital logic)
- Hiểu biết về lập trình nhúng (C/C++)
- Làm quen với hệ thống Xilinx Vivado
- Board Zynq-7000 (ZedBoard hoặc tương đương)
- Công cụ: Vivado Design Suite, Vitis IDE

## Kết Luận

Dự án này cung cấp một lộ trình học tập toàn diện từ cơ bản đến nâng cao cho việc thiết kế hệ thống nhúng trên Zynq SoC. Bằng cách hoàn thành các bài thực hành, người học sẽ nắm vững các kỹ thuật thiết kế phần cứng-phần mềm hiện đại và có khả năng phát triển các hệ thống nhúng phức tạp.

---
**Nguồn**: Dựa trên hướng dẫn chính thức của Xilinx về thiết kế hệ thống Zynq SoC  
**Phiên bản**: 1.0  
**Ngày cập nhật**: 2026
