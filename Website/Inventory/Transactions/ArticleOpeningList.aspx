<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="ArticleOpeningList.aspx.cs" Inherits="ArticleOpeningList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Article Opening Request List</h4>
                <p class="hashoo-page-subtitle">Search and manage article opening requests</p>
            </div>
            <asp:UpdatePanel ID="updtMrrList" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                        <ContentTemplate>
                                            <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:Label ID="lblStatus" runat="server" Text="Status" CssClass="hashoo-form-label" style="display: block; margin-bottom: 10px;"></asp:Label>
                                                <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:Label ID="lblArticleRequestID" runat="server" Text="Article Request ID" CssClass="hashoo-form-label" style="display: block; margin-bottom: 10px;"></asp:Label>
                                                <asp:TextBox ID="txtArticleRequestID" runat="server" CssClass="hashoo-form-control" placeholder="Enter Article Request ID">
                                                </asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mb-3">
                                        <div class="col-12 text-center">
                                            <asp:Button ID="btnView" runat="server" Text="View" OnClick="btnView_Click" CssClass="hashoo-btn hashoo-btn-primary me-2" />
                                            <asp:Button ID="btnCreate" runat="server" Text="New" OnClick="btnCreate_Click" CssClass="hashoo-btn hashoo-btn-primary me-2" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <asp:ImageButton runat="server" ID="ibtnExport" Visible="false" ToolTip="Export to Excel"
                ImageUrl="../../Images/excel-logo.jpg" Height="26px" Width="26px" Style="display: inline-block; vertical-align: middle; margin: 5px 15px;" AccessKey="E" />

            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                        <asp:GridView ID="gvArticleList" EmptyDataText="No Data Found!" SkinID="WithOutPaging" AutoGenerateColumns="false" Width="100%" runat="server" ShowFooter="false"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No.">
                                                    <ItemTemplate>
                                                        <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Article Opening ID">
                                                    <ItemTemplate>
                                                        <%--<asp:LinkButton ID="lbtnArticleOPTransactionID" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>' CommandArgument='<%# "ArticleRequestID=" + DataBinder.Eval(Container.DataItem, "Article_Request_ID").ToString() + "&" + "SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName").ToString()%>' OnCommand="lbtnArticleOPTransactionID_Command">
                                                        </asp:LinkButton>--%>
                                                        <a href='<%# "ArticleOpeningSetup.aspx?OperationMode=Edit&ArticleRequestID=" + DataBinder.Eval(Container.DataItem, "Article_Request_ID") + "&SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName")%>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Article_Request_ID")%>);"
                                                            target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                                                <asp:BoundField DataField="Department" HeaderText="Department" />
                                                <asp:BoundField DataField="Over_Group" HeaderText="Over Group" />
                                                <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By" />
                                                <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                                                <asp:BoundField DataField="Sent_To" HeaderText="Sent To" />
                                                <asp:BoundField DataField="Status_Name" HeaderText="Status" />
                                            </Columns>
                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                            <RowStyle CssClass="table-row" />
                                            <AlternatingRowStyle CssClass="table-alt-row" />
                                        </asp:GridView>
                                    </div>
                                    <div class="d-flex flex-wrap justify-content-center align-items-center mt-4 gap-2" style="margin-bottom: 20px;">
                                        <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                        <span class="ms-3 d-flex align-items-center text-dark fw-medium" style="font-size: 16px;">
                                            <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                                            <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent" CssClass="mx-1 text-primary"></asp:Label>
                                            <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                                            <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent" CssClass="mx-1 text-primary"></asp:Label>
                                        </span>
                                    </div>
                                </div>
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
        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }
    </style>
</asp:Content>


