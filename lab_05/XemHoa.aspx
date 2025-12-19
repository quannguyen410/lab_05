<%@ Page Title="Xem hoa" Language="C#" MasterPageFile="~/Layout.master" AutoEventWireup="true" CodeBehind="XemHoa.aspx.cs" Inherits="lab_05.XemHoa" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row mb-4">
            <div class="col-md-12">
                <label for="ddlLoai" class="form-label">Danh mục loại</label>
                <asp:DropDownList ID="ddlLoai" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlLoai_SelectedIndexChanged">
                </asp:DropDownList>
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
    </div>
</asp:Content>

