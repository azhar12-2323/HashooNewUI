<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SupplierIDSCOA.aspx.cs" Inherits="Supplier_SupplierCOA" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .supplier-coa-page .hashoo-page-title { font-size: 28px; font-weight: 700; color: #495057; }
        .supplier-coa-page .hashoo-page-subtitle { font-size: 16px; color: #6c757d; text-align: left; }
        .supplier-coa-page .hashoo-card { background: #fff; margin-bottom: 20px; }
        .supplier-coa-page .hashoo-card-body { padding: 32px 40px; }
        .supplier-coa-page .hashoo-form-label { display: block; font-size: 16px; font-weight: 600; color: #212529; margin-bottom: 10px; }
        .supplier-coa-page select.hashoo-form-control,
        .supplier-coa-page input.hashoo-form-control { box-sizing: border-box; width: 200px; max-width: 100%; height: 30px; min-height: 0; padding: 4px 6px; border: 1px solid #d5d5d5; border-radius: 2px; font-size: 12px; color: #0082b4; }
        .supplier-coa-page .coa-actions { text-align: center; margin-top: 24px; }
        .supplier-coa-page .hashoo-table-wrapper { width: 100%; max-height: 600px; overflow: auto; border: 1px solid #dee2e6; border-radius: 4px; }
        .supplier-coa-page .hashoo-table { min-width: 100%; white-space: nowrap; font-size: 14px; }
        .supplier-coa-page .hashoo-table th { background: #495057; color: #fff; font-weight: 600; padding: 10px 12px; }
        .supplier-coa-page .hashoo-table td { padding: 8px 12px; vertical-align: middle; }
        .supplier-coa-page .hashoo-table .hiddencol { display: none !important; }
        @media (max-width: 768px) { .supplier-coa-page .hashoo-card-body { padding: 20px; } }
    </style>
    <div class="hashoo-main-content hashoo-transaction supplier-coa-page">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Setup Supplier Mapping with COA</h4>
                <p class="hashoo-page-subtitle">Fields marked with <span class="error">*</span> are mandatory</p>
            </div>
            <div class="hashoo-card">
                <div class="hashoo-card-body">
                    <asp:UpdatePanel ID="Ajaxpanel1" runat="server">
                        <ContentTemplate>
                            <asp:Label ID="lblError" runat="server" CssClass="error" Style="color: Red"> </asp:Label>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <div class="row">
                        <div class="col-md-6">
                            <label class="hashoo-form-label">Supplier</label>
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="hashoo-form-control">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                    <div class="coa-actions">
                        <%--  <asp:Button ID="btnSave" runat="server" Text="Save" ValidationGroup="Save" onclick="btnSave_Click" />
                        &nbsp;
                        <asp:Button ID="btnReset" runat="server" Text="Reset" onclick="btnReset_Click" />--%>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:Button ID="btnView" runat="server" Text="View" OnClick="btnView_Click" CssClass="hashoo-btn hashoo-btn-primary" />
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
            <div class="hashoo-card">
                <div class="hashoo-card-body">
                    <asp:UpdatePanel ID="upgrid" runat="server">
                        <ContentTemplate>
                            <div class="hashoo-table-wrapper">
                                <asp:GridView ID="gvSupplier" Width="105%" EmptyDataText="No Data Found!" SkinID="WithOutPaging" DataKeyNames="Supplier_ID" AutoGenerateColumns="false" runat="server" AllowPaging="False" AllowSorting="true" ShowFooter="true" CssClass="hashoo-table table table-bordered table-hover mb-0">
                                    <Columns>
                                        <asp:TemplateField ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txt_SupplierCOA_Code" Enabled="false" Text='<%# Eval("Supplier_COA_Code").ToString() %>' runat="server"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField ReadOnly="True" DataField="supplier_name" HeaderText="Supplier Name" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:TemplateField ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtSupplier_ID" Enabled="false" Text='<%# Eval("Supplier_ID").ToString() %>' runat="server"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Supplier COA Code">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtSupplier_COA_Code" Text='<%# Eval("Supplier_COA_Code").ToString() %>' runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <div class="coa-actions">
                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                            <ContentTemplate>
                                <asp:Button ID="btnSave" runat="server" Text="Save" Visible="false" ValidationGroup="Save" OnClick="btnSave_Click" CssClass="hashoo-btn hashoo-btn-success" />
                                &nbsp;
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
