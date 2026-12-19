<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuanLyUser.aspx.cs" Inherits="QLSanBongMini.Admin.QuanLyUser" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Quản Lý Người Dùng - PHUOC ADMIN</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root { --primary: #27ae60; --dark: #2c3e50; --danger: #e74c3c; }
        body { font-family: 'Segoe UI', sans-serif; background-color: #f0f2f5; display: flex; margin: 0; }
        
        /* Sidebar đồng bộ tuyệt đối */
        .sidebar { width: 260px; height: 100vh; background: var(--dark); color: white; padding: 20px; position: fixed; }
        .sidebar h2 { color: var(--primary); text-align: center; margin-bottom: 30px; }
        .nav-item { padding: 15px; color: #adb5bd; text-decoration: none; display: block; border-radius: 5px; margin-bottom: 5px; transition: 0.3s; }
        .nav-item i { width: 25px; }
        .nav-item:hover, .nav-item.active { background: rgba(255,255,255,0.1); color: var(--primary); }
        
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 30px; }
        .card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
        .header-flex { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        
        .gv-style { width: 100%; border-collapse: collapse; border-radius: 8px; overflow: hidden; }
        .gv-style th { background: #f8f9fa; padding: 15px; text-align: left; border-bottom: 2px solid #eee; }
        .gv-style td { padding: 15px; border-bottom: 1px solid #eee; }
        
        .edit-input { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        .badge-role { padding: 5px 10px; border-radius: 20px; font-size: 11px; font-weight: bold; background: #eee; color: #555; }
        
        .btn-tool { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; cursor: pointer; border: none; display: inline-block; }
        .btn-edit { background: #3498db; color: white; }
        .btn-delete { background: var(--danger); color: white; margin-left: 5px; }
        .btn-save { background: var(--primary); color: white; margin-right: 5px; }
        .btn-cancel { background: #95a5a6; color: white; }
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
                <div class="header-flex">
                    <h3><i class="fas fa-user-shield"></i> QUẢN LÝ NGƯỜI DÙNG</h3>
                    <asp:Label ID="lblMsg" runat="server" Font-Bold="true"></asp:Label>
                </div>

                <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" CssClass="gv-style" 
                    DataKeyNames="UserID" GridLines="None"
                    OnRowEditing="gvUsers_RowEditing" 
                    OnRowCancelingEdit="gvUsers_RowCancelingEdit" 
                    OnRowUpdating="gvUsers_RowUpdating">
                    <Columns>
                        <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="True" ItemStyle-Width="50px" />
                        
                        <asp:TemplateField HeaderText="Họ Tên">
                            <ItemTemplate><%# Eval("FullName") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("FullName") %>' CssClass="edit-input"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="SĐT / Tài khoản">
                            <ItemTemplate><%# Eval("PhoneNumber") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtPhone" runat="server" Text='<%# Bind("PhoneNumber") %>' CssClass="edit-input"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Mật Khẩu">
                            <ItemTemplate>******</ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtPass" runat="server" Text='<%# Bind("Password") %>' CssClass="edit-input"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Vai Trò">
                            <ItemTemplate><span class="badge-role"><%# Eval("RoleName") %></span></ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlRole" runat="server" CssClass="edit-input">
                                    <asp:ListItem Value="1">Quản trị viên</asp:ListItem>
                                    <asp:ListItem Value="2">Nhân viên</asp:ListItem>
                                    <asp:ListItem Value="3">Khách hàng</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Thao Tác">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-tool btn-edit">Sửa</asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" OnClick="btnDelete_Click" 
                                    CommandArgument='<%# Eval("UserID") %>' CssClass="btn-tool btn-delete"
                                    OnClientClick="return confirm('Xóa người dùng sẽ mất hết lịch sử đặt sân của họ. Bạn chắc chứ?')">Xóa</asp:LinkButton>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn-tool btn-save">Lưu</asp:LinkButton>
                                <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-tool btn-cancel">Hủy</asp:LinkButton>
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>