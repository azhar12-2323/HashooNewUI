<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="SupplierRequestList.aspx.cs" Inherits="SupplierRequestList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <div class="hashoo-main-content hashoo-transaction supplier-request-list">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Supplier List</h4>
            </div>
            <asp:UpdatePanel ID="updtMrrList" runat="server">
                <ContentTemplate>
                    <div class="hashoo-card mb-3">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                <ContentTemplate>
                                    <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <div id="dvSupplier" runat="server">
                                <div class="row mb-4">
                                    <div class="col-md-4">
                                        <asp:Label ID="lblStatus" runat="server" Text="Status" CssClass="hashoo-form-label"></asp:Label>
                                        <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control">
                                            <asp:ListItem Text="Pending Your Action" Value="1" Selected="true"></asp:ListItem>
                                            <asp:ListItem Text="Revision" Value="2"></asp:ListItem>
                                            <asp:ListItem Text="Pending Next Level Action" Value="3"></asp:ListItem>
                                            <asp:ListItem Text="Cancelled" Value="4"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-md-4">
                                        <asp:Label ID="lblSupplierListID" runat="server" Text="Supplier ID" CssClass="hashoo-form-label"></asp:Label>
                                        <asp:TextBox ID="txtSupplierID" runat="server" CssClass="hashoo-form-control">
                                        </asp:TextBox>
                                    </div>
                                    <div class="col-md-4">
                                        <asp:Label ID="lblSupplierName" runat="server" Text="Supplier Name" CssClass="hashoo-form-label"></asp:Label>
                                        <asp:TextBox ID="txtSupplierName" runat="server" CssClass="hashoo-form-control">
                                        </asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            <div class="text-center">
                                <asp:Button ID="btnView" runat="server" Text="View" OnClick="btnView_Click" CssClass="hashoo-btn hashoo-btn-primary me-2" />
                                <asp:Button ID="btnCreate" runat="server" Text="New" OnClick="btnCreate_Click" CssClass="hashoo-btn hashoo-btn-primary" />
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <asp:ImageButton runat="server" ID="ibtnExport" Visible="false" ToolTip="Export to Excel"
                ImageUrl="../../Images/excel-logo.jpg" Height="26px" Width="26px" Style="position: relative; left: 15px; margin-top: 5px" AccessKey="E" />

            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
                    <div class="hashoo-card mb-3">
                        <div class="hashoo-card-body">
                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                <asp:GridView ID="gvSupplierList" EmptyDataText="No Data Found." SkinID="WithOutPaging" AutoGenerateColumns="false" Width="110%" runat="server" ShowFooter="false" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; color: #000000; font-size: 14px;">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No.">
                                            <ItemTemplate>
                                                <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Transaction ID">
                                            <ItemTemplate>
                                                <a href='<%# "MasterSupplierSetup.aspx?OperationMode=Edit&SUPPID=" + DataBinder.Eval(Container.DataItem, "Supplier_Request_Master_ID") + "&SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName") + "&PreparedBy=" + DataBinder.Eval(Container.DataItem, "Prepared_By")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Supplier_Request_Master_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="SupplierName" HeaderText="Supplier Name" />
                                        <asp:BoundField DataField="User_ID" HeaderText="User ID" />
                                        <asp:BoundField DataField="NTR_No" HeaderText="National Tax Number" />
                                        <asp:BoundField DataField="Sales_Tax_No" HeaderText="Sales Tax Number" />
                                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By" />
                                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                                        <asp:BoundField DataField="Sent_To" HeaderText="Last Sent To" />
                                        <asp:BoundField DataField="Pending Action" HeaderText="Pending Action" />
                                        <asp:BoundField DataField="Status" HeaderText="Active" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                            <div class="supplier-pagination text-center" style="margin-top: 20px; margin-bottom: 20px;" align="center">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                <br />
                                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">
    <style type="text/css">
        .newStyle1 { clip: rect(auto, auto, auto, 144px); }
        .supplier-request-list .hashoo-form-label { display: block; font-size: 16px; font-weight: 600; color: #212529; margin-bottom: 10px; }
        .supplier-request-list .hashoo-form-control { display: block; width: 90%; max-width: 100%; box-sizing: border-box; }
        .supplier-request-list .hashoo-table th { background: #495057 !important; color: white !important; font-size: 13px; font-weight: bold; }
        .supplier-request-list .hashoo-table td, .supplier-request-list .hashoo-table th { padding: 10px 12px; }
        .supplier-request-list .supplier-pagination input { margin: 3px; }
        @media (max-width: 767px) { .supplier-request-list .col-md-4 { margin-bottom: 16px; } .supplier-request-list .hashoo-form-control { width: 100%; } }
    </style>
</asp:Content>

