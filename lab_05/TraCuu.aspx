<%@ Page Title="Tra cứu" Language="C#" MasterPageFile="~/Layout.master" AutoEventWireup="true" CodeBehind="TraCuu.aspx.cs" Inherits="lab_05.TraCuu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-body">
                        <div class="row align-items-end">
                            <div class="col-md-4">
                                <label for="txtGiaTu" class="form-label">Giá bán từ</label>
                                <asp:TextBox ID="txtGiaTu" runat="server" CssClass="form-control" Text="200000"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvGiaTu" runat="server" 
                                    ControlToValidate="txtGiaTu" 
                                    ErrorMessage="Giá từ không được để trống" 
                                    Display="Dynamic" 
                                    ForeColor="Red" 
                                    ValidationGroup="TraCuu"
                                    InitialValue=""
                                    SetFocusOnError="true"></asp:RequiredFieldValidator>
                                <asp:CompareValidator ID="cvGiaTu" runat="server" 
                                    ControlToValidate="txtGiaTu" 
                                    Type="Integer" 
                                    Operator="DataTypeCheck" 
                                    ErrorMessage="Giá từ phải là số" 
                                    Display="Dynamic" 
                                    ForeColor="Red" 
                                    ValidationGroup="TraCuu"
                                    SetFocusOnError="true"></asp:CompareValidator>
                            </div>
                            <div class="col-md-4">
                                <label for="txtGiaDen" class="form-label">đến</label>
                                <asp:TextBox ID="txtGiaDen" runat="server" CssClass="form-control" Text="400000"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvGiaDen" runat="server" 
                                    ControlToValidate="txtGiaDen" 
                                    ErrorMessage="Giá đến không được để trống" 
                                    Display="Dynamic" 
                                    ForeColor="Red" 
                                    ValidationGroup="TraCuu"
                                    InitialValue=""
                                    SetFocusOnError="true"></asp:RequiredFieldValidator>
                                <asp:CompareValidator ID="cvGiaDen" runat="server" 
                                    ControlToValidate="txtGiaDen" 
                                    Type="Integer" 
                                    Operator="DataTypeCheck" 
                                    ErrorMessage="Giá đến phải là số" 
                                    Display="Dynamic" 
                                    ForeColor="Red" 
                                    ValidationGroup="TraCuu"
                                    SetFocusOnError="true"></asp:CompareValidator>
                            </div>
                            <div class="col-md-4">
                                <asp:Button ID="btnTimKiem" runat="server" Text="Tìm kiếm" CssClass="btn btn-primary" OnClick="btnTimKiem_Click" ValidationGroup="TraCuu" CausesValidation="true" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row">
            <asp:Repeater ID="rptHoa" runat="server">
                <ItemTemplate>
                    <div class="col-md-3 mb-4">
                        <div class="card h-100">
                            <img src='<%# "Uploads/Hinh_San_Pham/" + Eval("Hinh") %>' class="card-img-top" alt='<%# Eval("TenHoa") %>' style="height: 200px; object-fit: cover;" />
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title"><%# Eval("TenHoa") %></h5>
                                <p class="card-text text-danger fw-bold">Giá bán: <%# string.Format("{0:N0}", Eval("Gia")) %> đồng</p>
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add To Cart" CssClass="btn btn-success mt-auto" />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        
        <asp:Label ID="lblThongBao" runat="server" CssClass="alert alert-info d-block mt-3" Visible="false"></asp:Label>
    </div>
</asp:Content>

