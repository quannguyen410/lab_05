<%@ Page Title="Thêm hoa" Language="C#" MasterPageFile="~/Layout.master" AutoEventWireup="true" CodeBehind="ThemHoa.aspx.cs" Inherits="lab_05.ThemHoa" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card border-primary">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">Thêm hoa mới</h4>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="ddlLoai" class="form-label">Danh mục</label>
                            <asp:DropDownList ID="ddlLoai" runat="server" CssClass="form-select">
                            </asp:DropDownList>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtTenHoa" class="form-label">Tên hoa</label>
                            <asp:TextBox ID="txtTenHoa" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvTenHoa" runat="server" 
                                ControlToValidate="txtTenHoa" 
                                ErrorMessage="Tên hoa không được để trống" 
                                Display="Dynamic" 
                                ForeColor="Red" 
                                ValidationGroup="ThemHoa"
                                InitialValue=""
                                SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtGia" class="form-label">Giá</label>
                            <asp:TextBox ID="txtGia" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvGia" runat="server" 
                                ControlToValidate="txtGia" 
                                ErrorMessage="Giá bán không được để trống" 
                                Display="Dynamic" 
                                ForeColor="Red" 
                                ValidationGroup="ThemHoa"
                                InitialValue=""
                                SetFocusOnError="true"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="cvGia" runat="server" 
                                ControlToValidate="txtGia" 
                                Type="Integer" 
                                Operator="DataTypeCheck" 
                                ErrorMessage="Giá bán phải là số" 
                                Display="Dynamic" 
                                ForeColor="Red" 
                                ValidationGroup="ThemHoa"
                                SetFocusOnError="true"></asp:CompareValidator>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtNgayCapNhat" class="form-label">Ngày cập nhật</label>
                            <asp:TextBox ID="txtNgayCapNhat" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvNgayCapNhat" runat="server" 
                                ControlToValidate="txtNgayCapNhat" 
                                ErrorMessage="Ngày cập nhật không được để trống" 
                                Display="Dynamic" 
                                ForeColor="Red" 
                                ValidationGroup="ThemHoa"
                                SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="mb-3">
                            <label for="fileHinh" class="form-label">Hình</label>
                            <asp:FileUpload ID="fileHinh" runat="server" CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="rfvHinh" runat="server" 
                                ControlToValidate="fileHinh" 
                                ErrorMessage="Vui lòng chọn hình ảnh" 
                                Display="Dynamic" 
                                ForeColor="Red" 
                                ValidationGroup="ThemHoa"
                                SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="mb-3">
                            <asp:Button ID="btnThemMoi" runat="server" Text="Thêm mới" CssClass="btn btn-primary" OnClick="btnThemMoi_Click" ValidationGroup="ThemHoa" CausesValidation="true" />
                        </div>
                        
                        <asp:Label ID="lblThongBao" runat="server" CssClass="alert d-block mt-3" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

