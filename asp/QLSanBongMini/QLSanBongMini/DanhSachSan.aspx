<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DanhSachSan.aspx.cs" Inherits="QLSanBongMini.DanhSachSan" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Danh Sách Sân - PHUOC SOCCER</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary-color: #27ae60; --dark-color: #2c3e50; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Arial, sans-serif; }
        body { background-color: #f4f7f6; }

        nav { background: var(--dark-color); padding: 15px 8%; display: flex; justify-content: space-between; align-items: center; position: sticky; top: 0; z-index: 1000; }
        .logo { color: white; font-size: 22px; font-weight: bold; text-transform: uppercase; }
        .logo span { color: var(--primary-color); }
        nav ul { list-style: none; display: flex; }
        nav ul li { margin-left: 25px; }
        nav ul li a { color: #ecf0f1; text-decoration: none; font-weight: 500; font-size: 15px; }
        nav ul li a:hover, nav ul li a.active { color: var(--primary-color); }

        .page-banner { 
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1529900748604-07564a03e7a6?auto=format&fit=crop&w=1350&q=80') no-repeat center/cover; 
            height: 200px; display: flex; justify-content: center; align-items: center; color: white; text-align: center;
        }

        .container { padding: 50px 8%; }
        .pitch-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; }
        .pitch-card { background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.05); transition: 0.3s; border: 1px solid #eee; }
        .pitch-card:hover { transform: translateY(-10px); box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        
        .pitch-image { height: 200px; position: relative; background: #eee; overflow: hidden; }
        .pitch-image img { width: 100%; height: 100%; object-fit: cover; }
        
        .status-tag { position: absolute; top: 15px; right: 15px; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: bold; color: white; }
        
        .pitch-content { padding: 25px; }
        .pitch-content h3 { color: var(--dark-color); margin-bottom: 10px; font-size: 20px; }
        .pitch-price { display: block; font-size: 18px; color: var(--primary-color); font-weight: bold; margin-bottom: 20px; }

        .btn-order { 
            display: inline-block; width: 100%; text-align: center; background: var(--primary-color); 
            color: white; padding: 12px; text-decoration: none; border-radius: 5px; font-weight: bold; transition: 0.3s;
        }
        .btn-order:hover { background: #219150; }
        .btn-disabled { background: #bdc3c7; cursor: not-allowed; pointer-events: none; }

        footer { background: #1a1a1a; color: #999; padding: 40px 0; text-align: center; margin-top: 50px; border-top: 4px solid var(--primary-color); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="logo"><span>PHUOC</span> SOCCER</div>
            <ul>
                <li><a href="Index.aspx">Trang Chủ</a></li>
                <li><a href="DanhSachSan.aspx" class="active">Danh Sách Sân</a></li>
                 <li><a href="LienHe.aspx">Liên Hệ</a></li>
                <li><a href="Admin/Login.aspx"><i class="fas fa-user-lock"></i> Quản Trị</a></li>
            </ul>
        </nav>

        <div class="page-banner">
            <h1>DANH SÁCH SÂN BÓNG</h1>
        </div>

        <div class="container">
            <div class="pitch-grid">
                <asp:Repeater ID="rptPitches" runat="server">
                    <ItemTemplate>
                        <div class="pitch-card">
                            <div class="pitch-image">
                                <%-- Sửa lỗi hiển thị hình ảnh: Dùng trực tiếp Eval("ImagePath") vì db đã có chữ images/ --%>
                                <img src='<%# Eval("ImagePath") %>' alt='<%# Eval("PitchName") %>' 
                                     onerror="this.src='https://img.freepik.com/free-photo/football-pitch-night_23-2149021115.jpg';" />
                                
                                <span class="status-tag" style='<%# "background-color:" + (Eval("Status").ToString() == "Sẵn sàng" ? "#27ae60" : "#e74c3c") %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </div>
                            <div class="pitch-content">
                                <h3><i class="fas fa-futbol"></i> <%# Eval("PitchName") %></h3>
                                <p><i class="fas fa-users"></i> Loại sân: <%# Eval("TypeName") %></p>
                                <span class="pitch-price"><%# string.Format("{0:N0}", Eval("BasePrice")) %> VNĐ/giờ</span>
                                <a href='<%# "DangKy.aspx?id=" + Eval("PitchID") %>' 
                                   class='<%# Eval("Status").ToString() == "Sẵn sàng" ? "btn-order" : "btn-order btn-disabled" %>'>
                                    <%# Eval("Status").ToString() == "Sẵn sàng" ? "ĐẶT SÂN NGAY" : "HẾT SÂN" %>
                                </a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <footer>
            <p>&copy; 2026 - Website được phát triển bởi <strong>Huỳnh Hữu Phước</strong>.</p>
        </footer>
    </form>
</body>
</html>