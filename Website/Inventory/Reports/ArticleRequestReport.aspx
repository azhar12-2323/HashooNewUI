<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="ArticleRequestReport.aspx.cs" Inherits="ArticleRequestReport" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <div class="hashoo-main-content"><div class="hashoo-container article-request-page">
    <asp:UpdatePanel ID="updtMrrList" runat="server">
        <ContentTemplate>

            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Article Request Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Article Request Report</p>
            </div>
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                            <ContentTemplate>
                                <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </ContentTemplate>
                        </asp:UpdatePanel>
<div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
<div class="card-body article-filters" style="padding:20px;">
<div class="row">
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>Property</label>
                        <asp:DropDownList ID="ddlProperty" runat="server">
                        </asp:DropDownList>
                    </div></div>
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label><asp:Label ID="lblArticleRequestID" runat="server" Text="Article Request ID"></asp:Label></label>
                        <asp:TextBox ID="txtArticleRequestID" runat="server">
                        </asp:TextBox>
                    </div></div>
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>Over Group</label>
                        <asp:UpdatePanel ID="Ajaxpanel4" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlOverGroup" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>
</div>
<div class="row">
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>From Date</label>
                        <div class="article-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false"></asp:TextBox><asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <%--<asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate = "txtFromDate">*</asp:RequiredFieldValidator>--%>
                    </div></div>
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Active" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>To Date</label>
                        <div class="article-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false"></asp:TextBox><asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <%--<asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate = "txtToDate">*</asp:RequiredFieldValidator>--%>
                    </div></div>
</div>
<div class="row">
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>Pending Action</label>
                        <asp:DropDownList ID="ddlPendingAction" runat="server">
                        </asp:DropDownList>
                    </div></div>
                    <div class="col-md-4 col-sm-6"><div class="form-group">
                        <label>Final Approval</label>
                        <asp:DropDownList ID="ddlLastApproved" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>
</div>
<div id="tblbutton" class="article-actions">
<asp:Button ID="btnView" runat="server" Text="View" OnClick="btnView_Click" />
<asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel"
                            ImageUrl="~/App_Themes/Main/img/excel2.jpg" OnClick="ibtnExport_Click" Height="23px" Width="90px" Style="margin-left: 15px" AccessKey="E" />
</div>
</div></div>
        </ContentTemplate>
    </asp:UpdatePanel>

    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
        <ContentTemplate>

            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Article Request List</h2></div>
<div class="card-body" style="padding:20px;">
<div class="article-grid table-responsive">

                <asp:GridView CssClass="table table-striped table-bordered table-hover" ID="gvArticleList" EmptyDataText="No Data Found!" SkinID="WithOutPaging" AutoGenerateColumns="false" Width="100%" runat="server" ShowFooter="false">
                    <Columns>
                        <%--<asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Article Request ID">
                            <ItemTemplate>
                                <%--<asp:LinkButton ID="lbtnArticleOPTransactionID" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>' CommandArgument='<%# "ArticleRequestID=" + DataBinder.Eval(Container.DataItem, "Article_Request_ID").ToString() + "&" + "SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName").ToString()%>' OnCommand="lbtnArticleOPTransactionID_Command">
                                </asp:LinkButton>--%>
                                <a href='<%# "../Transactions/ArticleOpeningSetup.aspx?OperationMode=Edit&ArticleRequestID=" + DataBinder.Eval(Container.DataItem, "Article_Request_ID") + "&SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName")%>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Article_Request_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                        <asp:BoundField DataField="Department" HeaderText="Department" />
                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By" />
                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To" />
                        <asp:BoundField DataField="Send_Date" HeaderText="Send Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="Status_Name" HeaderText="Status" />
                        <asp:BoundField DataField="Over_Group" HeaderText="Over Group" />
                        <asp:BoundField DataField="Major_Group" HeaderText="Major Group" />
                        <asp:BoundField DataField="Item_Group" HeaderText="Item Group" />
                        <asp:BoundField DataField="Item_Group" HeaderText="Item Group" />
                        <asp:BoundField DataField="Article_Name" HeaderText="Item / Article Name" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />
                        <asp:BoundField DataField="UoM" HeaderText="UoM" />
                        <asp:BoundField DataField="Exp_Type" HeaderText="Exp Type" />
                        <asp:BoundField DataField="Item_Type" HeaderText="Item Type" />
                        <asp:BoundField DataField="Perishable" HeaderText="Perishable" />
                        <asp:BoundField DataField="Most_Frequent" HeaderText="Most Frequently Used" />
                        <asp:BoundField DataField="Serialized" HeaderText="Serialized" />
                        <asp:BoundField DataField="Stock_Item" HeaderText="Stock Item" />
                        <asp:BoundField DataField="Pending_Action" HeaderText="Pending Action" />
                        <asp:BoundField DataField="Last_Approval" HeaderText="Last Approved" />
                    </Columns>
                </asp:GridView>
            </div>
            <div class="article-pagination" align="center">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="button" CommandName="First" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="button" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="button" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="button" CommandName="Last" OnCommand="ChangePage" Visible="False" />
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
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .article-request-page .article-filters .form-group { margin-bottom:18px; }
        .article-request-page .article-filters .form-group > label { display:block; font-size:16px; font-weight:700; margin-bottom:10px; color:#343a40; }
        .article-request-page .article-filters select,
        .article-request-page .article-filters input[type=text] { display:block; width:100% !important; height:36px !important; box-sizing:border-box; padding:6px 10px; border:1px solid #ced4da; border-radius:4px; background-color:#fff; font-size:14px; }
        .article-request-page .article-date { display:flex; align-items:center; gap:8px; }
        .article-request-page .article-date input { flex:1; min-width:0; }
        .article-request-page .article-date img { width:22px; height:22px; cursor:pointer; }
        .article-request-page .article-actions { display:flex; align-items:center; justify-content:center; gap:12px; padding-top:8px; flex-wrap:wrap; }
        .article-request-page .article-actions input[type=submit] { background:#007bff; color:white; border:1px solid #007bff; border-radius:4px; padding:8px 24px; cursor:pointer; }
        .article-request-page .article-grid { width:100%; max-height:600px; overflow:auto; }
        .article-request-page .article-grid table { margin-bottom:0; width:100%; }
        .article-request-page .article-grid th { background:#495057 !important; color:#fff !important; font-weight:700; font-size:13px; white-space:nowrap; padding:10px; }
        .article-request-page .article-grid td { padding:8px 10px; }
        .article-request-page .article-pagination { margin-top:20px; }
        .article-request-page .article-pagination input[type=submit] { border:1px solid #6c757d; background:#fff; color:#495057; border-radius:4px; padding:6px 12px; margin:3px; }

        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }
    </style>

</asp:Content>


