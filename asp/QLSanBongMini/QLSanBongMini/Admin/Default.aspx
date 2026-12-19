<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="QLSanBongMini.Admin.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hệ Thống Quản Trị Toàn Quyền - PHUOC SOCCER</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary: #27ae60; --dark: #2c3e50; --danger: #e74c3c; --warning: #f1c40f; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background-color: #f0f2f5; display: flex; }

        /* Sidebar Sidebar */
        .sidebar { width: 260px; height: 100vh; background: var(--dark); color: white; padding: 20px; position: fixed; }
        .sidebar h2 { color: var(--primary); margin-bottom: 30px; text-align: center; border-bottom: 1px solid #444; padding-bottom: 10px; }
        .nav-item { padding: 15px; color: #adb5bd; text-decoration: none; display: block; border-radius: 5px; transition: 0.3s; margin-bottom: 5px; }
        .nav-item:hover, .nav-item.active { background: rgba(255,255,255,0.1); color: white; }
        .nav-item i { width: 25px; }

        /* Main Content */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 30px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; background: white; padding: 15px 25px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 25px; }
        
        /* Stats Cards */
        .stats-container { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 25px; }
        .stat-card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); border-left: 5px solid var(--primary); }
        .stat-card h4 { color: #888; font-size: 14px; text-transform: uppercase; }
        .stat-card .value { font-size: 24px; font-weight: bold; color: var(--dark); margin-top: 5px; }

        /* GridView */
        .gv-container { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .gv-admin { width: 100%; border-collapse: collapse; }
        .gv-admin th { background: #f8f9fa; color: var(--dark); padding: 15px; text-align: left; border-bottom: 2px solid #eee; }
        .gv-admin td { padding: 15px; border-bottom: 1px solid #eee; font-size: 14px; }
        
        /* Status & Buttons */
        .badge { padding: 5px 10px; border-radius: 20px; font-size: 11px; font-weight: bold; }
        .bg-pending { background: #fff3cd; color: #856404; }
        .bg-confirmed { background: #d4edda; color: #155724; }
        .btn-action { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold; transition: 0.3s; display: inline-block; }
        .btn-confirm { background: var(--primary); color: white; margin-right: 5px; }
        .btn-delete { background: var(--danger); color: white; }
        .btn-action:hover { opacity: 0.8; transform: translateY(-1px); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
    <h2>PHUOC ADMIN</h2>
    <a href="Default.aspx" class="nav-item active"><i class="fas fa-shopping-cart"></i> Đơn Đặt Sân</a>
    <a href="QuanLySan.aspx" class="nav-item"><i class="fas fa-futbol"></i> Quản Lý Sân</a>
        <a href="QuanLyUser.aspx" class="nav-item"><i class="fas fa-users"></i> Tài Khoản</a>
    <a href="PhanHoi.aspx" class="nav-item"><i class="fas fa-comments"></i> Phản Hồi</a>
    <div style="margin-top: 50px; border-top: 1px solid #444; padding-top: 20px;">
        <a href="../Index.aspx" class="nav-item"><i class="fas fa-external-link-alt"></i> Xem Trang Chủ</a>
    </div>
</div>

        <div class="main-content">
            <div class="top-bar">
                <h3>BẢNG ĐIỀU KHIỂN QUẢN TRỊ</h3>
                <div>
                    Xin chào, <strong style="color:var(--primary);"><asp:Literal ID="ltrAdmin" runat="server"></asp:Literal></strong> | 
                    <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click" ForeColor="Red" Font-Bold="true" OnClientClick="return confirm('Đăng xuất?')">Thoát</asp:LinkButton>
                </div>
            </div>

            <div class="stats-container">
                <div class="stat-card">
                    <h4>Tổng Đơn Hàng</h4>
                    <div class="value"><asp:Literal ID="ltrTotalBooking" runat="server">0</asp:Literal></div>
                </div>
                <div class="stat-card" style="border-left-color: var(--warning);">
                    <h4>Đơn Chờ Duyệt</h4>
                    <div class="value"><asp:Literal ID="ltrPending" runat="server">0</asp:Literal></div>
                </div>
                <div class="stat-card" style="border-left-color: #3498db;">
                    <h4>Doanh Thu Dự Kiến</h4>
                    <div class="value"><asp:Literal ID="ltrRevenue" runat="server">0</asp:Literal> VNĐ</div>
                </div>
            </div>

            <div class="gv-container">
                <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="gv-admin" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="BookingID" HeaderText="ID" />
                        <asp:BoundField DataField="FullName" HeaderText="Khách Hàng" />
                        <asp:BoundField DataField="PhoneNumber" HeaderText="SĐT" />
                        <asp:BoundField DataField="PitchName" HeaderText="Sân" />
                        <asp:BoundField DataField="BookingDate" HeaderText="Ngày Đặt" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="TimeDisplay" HeaderText="Khung Giờ" />
                        <asp:TemplateField HeaderText="Trạng Thái">
                            <ItemTemplate>
                                <span class='<%# "badge " + (Eval("Status").ToString() == "Chờ xác nhận" ? "bg-pending" : "bg-confirmed") %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Thao Tác">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDuyet" runat="server" CommandArgument='<%# Eval("BookingID") %>' 
                                    OnClick="btnDuyet_Click" CssClass="btn-action btn-confirm" 
                                    Visible='<%# Eval("Status").ToString() == "Chờ xác nhận" %>'>Duyệt</asp:LinkButton>
                                
                                <asp:LinkButton ID="btnXoa" runat="server" CommandArgument='<%# Eval("BookingID") %>' 
                                    OnClick="btnXoa_Click" CssClass="btn-action btn-delete" 
                                    OnClientClick="return confirm('Bạn chắc chắn muốn xóa đơn này?')">Xóa</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>