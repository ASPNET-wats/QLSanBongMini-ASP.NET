<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs" Inherits="QLSanBongMini.DangKy" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng Ký Đặt Sân - PHUOC SOCCER</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary-color: #27ae60; --dark-color: #2c3e50; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Arial, sans-serif; }
        body { background-color: #f4f7f6; }

        /* Navigation - Đồng bộ */
        nav { background: var(--dark-color); padding: 15px 8%; display: flex; justify-content: space-between; align-items: center; }
        .logo { color: white; font-size: 22px; font-weight: bold; text-transform: uppercase; }
        .logo span { color: var(--primary-color); }
        nav ul { list-style: none; display: flex; }
        nav ul li { margin-left: 25px; }
        nav ul li a { color: #ecf0f1; text-decoration: none; font-size: 15px; }

        .container { max-width: 800px; margin: 50px auto; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .form-header { text-align: center; margin-bottom: 30px; border-bottom: 2px solid #f1f1f1; padding-bottom: 20px; }
        .form-header h2 { color: var(--dark-color); }
        .form-header span { color: var(--primary-color); font-weight: bold; }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #555; }
        .form-control { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; outline: none; transition: 0.3s; }
        .form-control:focus { border-color: var(--primary-color); box-shadow: 0 0 5px rgba(39, 174, 96, 0.2); }

        .btn-submit { width: 100%; background: var(--primary-color); color: white; border: none; padding: 15px; border-radius: 6px; font-size: 16px; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        .btn-submit:hover { background: #219150; transform: translateY(-2px); }
        
        .msg-success { color: #27ae60; text-align: center; margin-top: 15px; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="logo"><span>PHUOC</span> SOCCER</div>
            <ul>
                <li><a href="Index.aspx">Trang Chủ</a></li>
                <li><a href="DanhSachSan.aspx">Danh Sách Sân</a></li>
            </ul>
        </nav>

        <div class="container">
            <div class="form-header">
                <h2>PHIẾU ĐĂNG KÝ ĐẶT SÂN</h2>
                <p>Bạn đang chọn: <asp:Label ID="lblTenSan" runat="server" Text="Chưa chọn sân" CssClass="span"></asp:Label></p>
            </div>

            <div class="form-group">
                <label>Họ và Tên khách hàng:</label>
                <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="Nhập họ tên của bạn"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Số điện thoại liên lạc:</label>
                <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" placeholder="Số điện thoại để xác nhận"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Ngày đặt sân:</label>
                <asp:TextBox ID="txtNgayDat" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Chọn khung giờ:</label>
                <asp:DropDownList ID="ddlKhungGio" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnDatSan" runat="server" Text="XÁC NHẬN ĐẶT SÂN" CssClass="btn-submit" OnClick="btnDatSan_Click" />
            <asp:Literal ID="ltrThongBao" runat="server"></asp:Literal>
        </div>
    </form>
</body>
</html>