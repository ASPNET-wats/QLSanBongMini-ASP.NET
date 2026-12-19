<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LienHe.aspx.cs" Inherits="QLSanBongMini.LienHe" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Liên Hệ - PHUOC SOCCER</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary: #27ae60; --dark: #2c3e50; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background-color: #f4f7f6; }

        nav { background: var(--dark); padding: 15px 8%; display: flex; justify-content: space-between; align-items: center; }
        .logo { color: white; font-size: 22px; font-weight: bold; text-transform: uppercase; }
        .logo span { color: var(--primary); }
        nav ul { list-style: none; display: flex; }
        nav ul li { margin-left: 25px; }
        nav ul li a { color: #ecf0f1; text-decoration: none; font-size: 15px; }
        nav ul li a.active { color: var(--primary); }

        .container { padding: 60px 8%; max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: 1fr 1fr; gap: 50px; }
        
        .contact-info h2 { color: var(--dark); margin-bottom: 20px; position: relative; }
        .contact-info h2::after { content: ''; width: 50px; height: 3px; background: var(--primary); position: absolute; bottom: -10px; left: 0; }
        .info-item { display: flex; align-items: center; margin-bottom: 25px; margin-top: 30px; }
        .info-item i { width: 50px; height: 50px; background: var(--primary); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 20px; margin-right: 20px; }
        .info-text h4 { color: var(--dark); margin-bottom: 5px; }
        .info-text p { color: #666; }

        .map-container { margin-top: 30px; border-radius: 10px; overflow: hidden; height: 300px; border: 1px solid #ddd; }

        .contact-form { background: white; padding: 40px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #555; }
        .form-control { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; outline: none; }
        .btn-send { width: 100%; background: var(--primary); color: white; border: none; padding: 15px; border-radius: 6px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-send:hover { background: #219150; }

        footer { background: #1a1a1a; color: #999; padding: 40px 0; text-align: center; border-top: 4px solid var(--primary); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="logo"><span>PHUOC</span> SOCCER</div>
            <ul>
                <li><a href="Index.aspx">Trang Chủ</a></li>
                <li><a href="DanhSachSan.aspx">Danh Sách Sân</a></li>
                
                <li><a href="LienHe.aspx" class="active">Liên Hệ</a></li>
                <li><a href="Admin/Login.aspx"><i class="fas fa-user-lock"></i> Quản Trị</a></li>
            </ul>
        </nav>

        <div class="container">
            <div class="contact-info">
                <h2>THÔNG TIN LIÊN HỆ</h2>
                <div class="info-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <div class="info-text">
                        <h4>Địa chỉ</h4>
                        <p>Số 123 Đường Sân Cỏ, Quận Gò Vấp, TP. Hồ Chí Minh</p>
                    </div>
                </div>
                <div class="info-item">
                    <i class="fas fa-phone-alt"></i>
                    <div class="info-text">
                        <h4>Hotline Đặt Sân</h4>
                        <p>0901.234.567 (Huỳnh Hữu Phước)</p>
                    </div>
                </div>
                <div class="info-item">
                    <i class="fas fa-envelope"></i>
                    <div class="info-text">
                        <h4>Email</h4>
                        <p>contact@phuocsoccer.vn</p>
                    </div>
                </div>
                <div class="map-container">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3918.925052703831!2d106.6751253!3d10.8170425!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x317528e1f241214f%3A0x13075c2e3952f44a!2zR8OyIFZhcCwIFRow6BuaCBwaOG7kSBI4buTIENow60gTWluaCwgVmnhu4d0IE5hbQ!5e0!3m2!1svi!2s!4v1709680000000!5m2!1svi!2s" width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>

            <div class="contact-form">
                <h3 style="margin-bottom:20px; color:var(--dark);">GỬI TIN NHẮN CHO CHÚNG TÔI</h3>
                <div class="form-group">
                    <label>Họ và Tên</label>
                    <asp:TextBox ID="txtTen" runat="server" CssClass="form-control" placeholder="Nhập tên của bạn"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="địa chỉ email"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Nội dung cần tư vấn</label>
                    <asp:TextBox ID="txtNoiDung" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Bạn cần hỗ trợ gì?"></asp:TextBox>
                </div>
                <asp:Button ID="btnGui" runat="server" Text="GỬI YÊU CẦU" CssClass="btn-send" OnClick="btnGui_Click" />
                <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:15px; text-align:center; font-weight:bold;"></asp:Label>
            </div>
        </div>

        <footer>
            <p>© 2026 - Phát triển bởi <strong>Huỳnh Hữu Phước</strong></p>
        </footer>
    </form>
</body>
</html>