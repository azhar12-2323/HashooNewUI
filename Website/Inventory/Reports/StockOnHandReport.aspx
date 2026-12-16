<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="StockOnHandReport.aspx.cs" Inherits="StockOnHandReport" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<div class="hashoo-main-content"><div class="hashoo-container stock-detail-page">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Stock Detail Report</h4><p class="hashoo-page-subtitle">Search and generate Stock Detail Report</p></div>
<asp:UpdatePanel ID="updtMrrList" runat="server">
        <ContentTemplate>

<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                            <ContentTemplate>
                                <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </ContentTemplate>
                        </asp:UpdatePanel>
<div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
<div class="card-body" style="padding:20px;">
<div class="row">
<div class="col-md-4"><div class="form-group">
<label>Property <span class="error">*  </span></label>
<asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group">
<label>From Date <span class="error">*  </span></label>
<div class="input-group"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate" ErrorMessage="From Date required."></asp:RequiredFieldValidator>
</div></div>
<div class="col-md-4"><div class="form-group">
<label>Store <span class="error">*  </span></label>
<asp:UpdatePanel ID="Ajaxpanel23" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvWarehouse" runat="server" ControlToValidate="ddlWarehouse" ErrorMessage="Store is required."></asp:RequiredFieldValidator>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group">
<label>To Date <span class="error">*  </span></label>
<div class="input-group"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate" ErrorMessage="To Date required."></asp:RequiredFieldValidator>
</div></div>
<div class="col-md-4"><div class="form-group">
<label>Item Group</label>
<asp:UpdatePanel ID="UpdatePanel3" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlItemGroup" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group">
<label>Item/Article</label>
<asp:UpdatePanel ID="UpdatePanel31" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>
                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                    ServiceMethod="GetItemList" TargetControlID="txtItem"
                                    CompletionListElementID="AutoCompleteMyElement"
                                    CompletionInterval="0" EnableCaching="True"
                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                    CompletionListCssClass="CompletionListCssClass"
                                    CompletionSetCount="30"
                                    UseContextKey="True">
                                </asp:AutoCompleteExtender>
                                <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtItem">*</asp:RequiredFieldValidator>--%>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group">
<label>Expenditure Type</label>
<asp:DropDownList ID="ddlExpType" runat="server" CssClass="form-control">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group">
<label>View Articles</label>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlStoreItems" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                    <asp:ListItem Text="Stock" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Non-Stock" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
</div>
<div id="tblbutton" class="row"><div class="col-md-12 text-center">
<asp:Button ID="btnView" runat="server" Text="View" CssClass="btn btn-primary" OnClick="btnView_Click" />
<asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel"
                            ImageUrl="~/App_Themes/Main/img/excel2.jpg" OnClick="ibtnExport_Click" Height="23px" Width="90px" Style="margin-left: 15px" AccessKey="E" />
</div></div></div></div>
        </ContentTemplate>
    </asp:UpdatePanel>

    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
        <ContentTemplate>

            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Stock Detail List</h2></div>
<div class="card-body" style="padding:20px;">
<div class="table-responsive" style="width:100%;overflow:auto;max-height:600px;">

                <asp:GridView ID="gvArticleList" CssClass="table table-striped table-bordered table-hover" EmptyDataText="No Data Found!" SkinID="WithOutPaging" AutoGenerateColumns="false" Width="150%" runat="server" ShowFooter="false">
                    <Columns>
                        <%--<asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <asp:BoundField DataField="Property" HeaderText="Property" />
                        <asp:BoundField DataField="Store" HeaderText="Store" />
                        <asp:BoundField DataField="Item_Group_Category" HeaderText="Item Group" />
                        <asp:BoundField DataField="Article ID" HeaderText="Article ID" />
                        <asp:BoundField DataField="Article Name" HeaderText="Item/Article Name" />
                        <asp:BoundField DataField="Measurement_Type" HeaderText="UoM" />
                        <asp:BoundField DataField="Stock_Item" HeaderText="Stock Item" />
                        <asp:BoundField DataField="Exp_Type" HeaderText="Expenditure Type" />
                        <asp:BoundField DataField="Opening_Qty" HeaderText="Opening Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="OB_Total_Price" HeaderText="Opening Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="PurchaseReturnQty" HeaderText="Purchase Return Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="PurchaseReturnTotal" HeaderText="Purchase Return Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="Rec_Qty" HeaderText="Rec Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="Re_Total_Price" HeaderText="Receiving Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="Total_Rec_Qty" HeaderText="Total Rec Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="Total_Re_Total_Price" HeaderText="Total Receiving Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="StoreReturnQty" HeaderText="Store Return Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="TotalStoreReturn" HeaderText="Store Return Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="Issue_Qty" HeaderText="Issue Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="IN_Total_Price" HeaderText="Issuance Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="Total_Issue_Qty" HeaderText="Total Issue Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="Total_IN_Total_Price" HeaderText="Total Issuance Amount" DataFormatString="{0:N}" />

                        <asp:BoundField DataField="Avail_Balance" HeaderText="Balance Qty" DataFormatString="{0:N}" />
                        <asp:BoundField DataField="Avail_Balance_Amount" HeaderText="Balance Amount" DataFormatString="{0:N}" />

                    </Columns>
                </asp:GridView>
            </div>
            <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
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
</div></div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ibtnExport" />
        </Triggers>
    </asp:UpdatePanel>
</div></div>
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">
    <style type="text/css">
        .stock-detail-page .form-group { margin-bottom: 20px; }
        .stock-detail-page .form-group label { display:block; font-weight:600; margin-bottom:8px; font-size:15px; }
        .stock-detail-page .form-control { width:100% !important; box-sizing:border-box; }
        .stock-detail-page .input-group { display:flex; align-items:center; gap:8px; }
        .stock-detail-page .input-group input { flex:1; min-width:0; }
        .stock-detail-page .input-group img { cursor:pointer; flex:none; }
        .stock-detail-page .table-responsive table { white-space:nowrap; min-width:100%; }
        .stock-detail-page .table-responsive th { background:#495057; color:white; padding:10px; }
        .stock-detail-page .table-responsive td { padding:8px; }

        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }
    </style>

</asp:Content>

