<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PhanHoi.aspx.cs" Inherits="QLSanBongMini.Admin.PhanHoi" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản Lý Phản Hồi - PHUOC ADMIN</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary: #27ae60; --dark: #2c3e50; --danger: #e74c3c; }
        body { font-family: 'Segoe UI', sans-serif; background-color: #f0f2f5; display: flex; margin: 0; }
        
        /* Sidebar đồng bộ */
        .sidebar { width: 260px; height: 100vh; background: var(--dark); color: white; padding: 20px; position: fixed; }
        .sidebar h2 { color: var(--primary); text-align: center; margin-bottom: 30px; }
        .nav-item { padding: 15px; color: #adb5bd; text-decoration: none; display: block; border-radius: 5px; margin-bottom: 5px; }
        .nav-item.active { background: rgba(255,255,255,0.1); color: white; }
        
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 30px; }
        .card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
        
        /* GridView Phản hồi */
        .gv-style { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .gv-style th { background: #f8f9fa; padding: 15px; text-align: left; border-bottom: 2px solid #eee; color: var(--dark); }
        .gv-style td { padding: 15px; border-bottom: 1px solid #eee; vertical-align: top; }
        
        .msg-content { max-width: 400px; white-space: pre-wrap; font-style: italic; color: #555; }
        .btn-delete { background: var(--danger); color: white; padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; }
        .btn-delete:hover { opacity: 0.8; }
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
            <div class="card">
                <h3><i class="fas fa-comment-dots"></i> KHÁCH HÀNG GÓP Ý</h3>
                <p style="color:#777; font-size: 14px; margin-bottom: 20px;">Dưới đây là các tin nhắn khách hàng gửi từ trang Liên hệ.</p>
                
                <asp:GridView ID="gvFeedbacks" runat="server" AutoGenerateColumns="False" CssClass="gv-style" 
                    GridLines="None" DataKeyNames="FeedbackID">
                    <Columns>
                        <asp:BoundField DataField="FeedbackID" HeaderText="ID" ItemStyle-Width="50px" />
                        <asp:TemplateField HeaderText="Khách Hàng">
                            <ItemTemplate>
                                <strong><%# Eval("FullName") %></strong><br />
                                <small style="color: #888;"><%# Eval("Email") %></small>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Nội Dung Phản Hồi">
                            <ItemTemplate>
                                <div class="msg-content"><%# Eval("Message") %></div>
                                <small style="color: #aaa;">Gửi lúc: <%# Eval("CreatedAt", "{0:dd/MM/yyyy HH:mm}") %></small>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Thao Tác">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDelete" runat="server" OnClick="btnDelete_Click" 
                                    CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn-delete"
                                    OnClientClick="return confirm('Bạn có chắc muốn xóa phản hồi này?')">
                                    <i class="fas fa-trash"></i> Xóa
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div style="text-align:center; padding: 20px; color: #999;">Chưa có phản hồi nào từ khách hàng.</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>