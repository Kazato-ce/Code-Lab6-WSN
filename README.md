# Lab 06 - Wireless Sensor Networks (TelosB / TinyOS)

Mã nguồn thực hành **Lab 06** môn **Thực hành Hệ thống Nhúng Mạng** sử dụng **TinyOS (nesC)** trên nền tảng **TelosB**.

## Cấu trúc thư mục

```text
Code-Lab6-WSN/
├── BaseStation/       # Node trạm gốc nhận gói tin radio và in ra Serial (Printf)
│   ├── BaseStationAppC.nc
│   ├── BaseStationC.nc
│   └── Makefile
├── SenseToRadio/      # Node đọc cảm biến ánh sáng (Hamamatsu S1087-01) và gửi qua radio
│   ├── SenseToRadio.h
│   ├── SenseToRadioAppC.nc
│   ├── SenseToRadioC.nc
│   └── Makefile
└── TempSense/         # Node đọc cảm biến nhiệt độ (Sensirion SHT11) và gửi qua radio
    ├── SenseToRadio.h
    ├── TempSenseAppC.nc
    ├── SenseToRadioC.nc
    └── Makefile
```

## Mô tả các ứng dụng

### 1. `SenseToRadio`
- Đọc giá trị cảm biến ánh sáng qua component `HamamatsuS10871TsrC` theo chu kỳ `TIMER_PERIOD_MILLI = 250` ms.
- Đóng gói dữ liệu vào cấu trúc `SenseToRadioMsg` (`nodeid`, `value`) và phát broadcast qua `AMSend` trên kênh Active Message `AM_SENSETORADIO` (`1`).
- Nháy `LED1` mỗi khi gửi gói tin thành công.

### 2. `TempSense`
- Tương tự `SenseToRadio`, nhưng thay thế cảm biến ánh sáng bằng `SensirionSht11C` (interface `Temperature`) để đọc nhiệt độ từ cảm biến SHT11 trên TelosB và gửi qua radio.

### 3. `BaseStation`
- Lắng nghe gói tin trên kênh `AM_SENSETORADIO` qua `AMReceiverC`.
- Khi nhận đúng kích thước `SenseToRadioMsg`, in ra thông tin `Received <value> from <nodeid>` qua `PrintfC` (`SerialStartC`) và nháy `LED0`.

## Biên dịch và nạp code (TelosB)

Trong môi trường TinyOS, di chuyển vào từng thư mục bài thực hành và chạy:

```bash
# Biên dịch cho TelosB
make telosb

# Nạp code với node ID cụ thể (ví dụ node 1, 2, 0...)
make telosb install,1 bsl,/dev/ttyUSB0
```

> **Lưu ý:** Thư mục `BaseStation/` sử dụng `#include "SenseToRadio.h"`, cần đảm bảo file header này có trong đường dẫn biên dịch (ví dụ copy từ `SenseToRadio/SenseToRadio.h` hoặc thêm `-I../SenseToRadio` khi build nếu cần).
