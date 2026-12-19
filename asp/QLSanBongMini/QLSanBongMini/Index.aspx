<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="QLSanBongMini.Index" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sân Bóng Mini Huỳnh Hữu Phước - Đam Mê Bất Tận</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary-color: #27ae60; --secondary-color: #f1c40f; --dark-color: #2c3e50; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Arial, sans-serif; }
        body { background-color: #f4f7f6; }

        /* Navigation */
        nav { background: var(--dark-color); padding: 15px 8%; display: flex; justify-content: space-between; align-items: center; position: sticky; top: 0; z-index: 1000; box-shadow: 0 2px 10px rgba(0,0,0,0.3); }
        .logo { color: white; font-size: 22px; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; }
        .logo span { color: var(--primary-color); }
        nav ul { list-style: none; display: flex; }
        nav ul li { margin-left: 25px; }
        nav ul li a { color: #ecf0f1; text-decoration: none; font-weight: 500; transition: 0.3s; font-size: 15px; }
        nav ul li a:hover { color: var(--primary-color); }

        /* Hero Section */
        .hero { 
            height: 85vh; 
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1574629810360-7efbbe195018?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center/cover;
            display: flex; flex-direction: column; justify-content: center; align-items: center; color: white; text-align: center; padding: 0 20px;
        }
        .hero h1 { font-size: 50px; margin-bottom: 15px; text-shadow: 2px 2px 4px rgba(0,0,0,0.5); }
        .hero p { font-size: 18px; max-width: 700px; margin-bottom: 30px; line-height: 1.6; color: #ddd; }
        
        /* Stats Badge */
        .status-badge { 
            background: rgba(39, 174, 96, 0.2); border: 1px solid var(--primary-color); padding: 12px 30px; 
            border-radius: 50px; margin-bottom: 30px; backdrop-filter: blur(5px);
        }
        .status-badge i { color: var(--secondary-color); margin-right: 10px; }
        .count-num { font-size: 28px; color: var(--secondary-color); font-weight: bold; }

        .btn-booking { 
            background: var(--primary-color); color: white; padding: 15px 35px; text-decoration: none; 
            font-weight: bold; border-radius: 5px; transition: 0.4s; text-transform: uppercase;
        }
        .btn-booking:hover { background: #219150; transform: translateY(-3px); box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4); }

        /* Services Section */
        .services { padding: 80px 8%; text-align: center; }
        .section-title { font-size: 32px; color: var(--dark-color); margin-bottom: 50px; position: relative; }
        .section-title::after { content: ''; width: 60px; height: 4px; background: var(--primary-color); position: absolute; bottom: -10px; left: 50%; transform: translateX(-50%); }
        
        .services-container { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 30px; }
        .service-box { background: white; padding: 40px 20px; border-radius: 12px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); transition: 0.3s; }
        .service-box:hover { transform: translateY(-10px); }
        .service-box i { font-size: 45px; color: var(--primary-color); margin-bottom: 20px; }
        .service-box h3 { margin-bottom: 15px; color: var(--dark-color); }
        .service-box p { color: #7f8c8d; line-height: 1.5; font-size: 14px; }

        footer { background: #1a1a1a; color: #999; padding: 40px 0; text-align: center; border-top: 4px solid var(--primary-color); }
        footer strong { color: white; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="logo"><span>PHUOC</span> SOCCER</div>
            <ul>
                <li><a href="Index.aspx">Trang Chủ</a></li>
                <li><a href="DanhSachSan.aspx">Danh Sách Sân</a></li>
               
                <li><a href="LienHe.aspx">Liên Hệ</a></li>
                <li><a href="Admin/Login.aspx"><i class="fas fa-user-lock"></i> Quản Trị</a></li>
            </ul>
        </nav>

        <section class="hero">
            <h1>SÂN BÓNG MINI CHUẨN FIFA</h1>
            <p>Chào mừng bạn đến với hệ thống đặt sân hiện đại nhất khu vực. Trải nghiệm mặt cỏ chất lượng và dịch vụ tận tâm cùng đội ngũ của Huỳnh Hữu Phước.</p>
            
            <div class="status-badge">
                <i class="fas fa-bolt"></i> 
                Hệ thống đang có: <span class="count-num"><asp:Literal ID="ltrCount" runat="server">0</asp:Literal></span> sân đang sẵn sàng!
            </div>

            <a href="DanhSachSan.aspx" class="btn-booking">Đăng Ký Đặt Sân Ngay</a>
        </section>

        <section class="services">
            <h2 class="section-title">TIỆN ÍCH NỔI BẬT</h2>
            <div class="services-container">
                <div class="service-box">
                    <i class="fas fa-grass"></i>
                    <h3>Cỏ Nhân Tạo Cao Cấp</h3>
                    <p>Mặt cỏ nhập khẩu, giảm thiểu chấn thương và mang lại cảm giác bóng tốt nhất cho cầu thủ.</p>
                </div>
                <div class="service-box">
                    <i class="fas fa-lightbulb"></i>
                    <h3>Hệ Thống Chiếu Sáng</h3>
                    <p>Dàn đèn LED công suất lớn, đảm bảo độ sáng như ban ngày cho các trận đấu đêm.</p>
                </div>
                <div class="service-box">
                    <i class="fas fa-shower"></i>
                    <h3>Khu Vực Hậu Cần</h3>
                    <p>Phòng thay đồ sạch sẽ, hệ thống tắm nước nóng lạnh và bãi giữ xe an toàn tuyệt đối.</p>
                </div>
            </div>
        </section>

        <footer>
            <p>&copy; 2026 - Website được phát triển bởi <strong>Huỳnh Hữu Phước</strong>. All Rights Reserved.</p>
        </footer>
    </form>
</body>
</html>