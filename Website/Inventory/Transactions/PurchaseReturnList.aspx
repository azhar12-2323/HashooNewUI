<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="PurchaseReturnList.aspx.vb" Inherits="Inventory_Transactions_IssueList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<div class="hashoo-main-content hashoo-transaction">
<div class="hashoo-container">
<div class="hashoo-page-header">
<h4 class="hashoo-page-title">Purchase Return List</h4>
<p class="hashoo-page-subtitle">Search and manage purchase returns</p>
</div>
<asp:UpdatePanel ID="updtIssueList" runat="server">
<ContentTemplate>
<div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                            <ContentTemplate>
                                <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </ContentTemplate>
                        </asp:UpdatePanel><div class="row mb-4">
<div class="col-md-6">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Status</label>
<asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" style="width: 80%; display: block;">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div>
<div class="col-md-6">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Purchase Return ID</label>
<asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" style="width: 80%; display: block;" placeholder="Enter Purchase Return ID"></asp:TextBox>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div>
</div><div class="row mb-3"><div class="col-12">
<ajaxToolkit:CollapsiblePanelExtender ID="cpeAdvanceSearch" runat="server" CollapseControlID="pnlCollapsible_AdvanceSearch"
                            ExpandControlID="pnlCollapsible_AdvanceSearch" TargetControlID="pnlAdvanceSearch"
                            ImageControlID="imgAdvanceSearch" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                            Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                        </ajaxToolkit:CollapsiblePanelExtender>
                        <asp:Panel ID="pnlCollapsible_AdvanceSearch" runat="server" CssClass="collapsible-header" style="cursor: pointer; padding: 10px; background: #f8f9fa; border-radius: 5px; margin-bottom: 10px;">
                            <p class="p mb-0" style="font-size: 16px; font-weight: 600; cursor: pointer;">
                                <asp:Image ID="imgAdvanceSearch" runat="server" ImageAlign="AbsMiddle" />
                                Advance Search
                            </p>
                        </asp:Panel>
                        <asp:Panel ID="pnlAdvanceSearch" runat="server">
<div class="row mb-4">
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Trans Name</label>
<asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlFormID" Enabled="false" SkinID="WithOutJquery" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
</div>
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Store</label>
<asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlWarehouseID" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
</div>
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">From Date</label>
<asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                            <ContentTemplate>
<div style="position: relative; width: 90%;">
                                                <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" style="width: 100%; padding-right: 40px;" placeholder="dd/MM/yyyy" SkinID="small-textbox"></asp:TextBox>
                                                <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate"
                                                    Format="dd/MM/yyyy" PopupButtonID="imgFromDate">
                                                </asp:CalendarExtender>
                                            </div>
</ContentTemplate>
                                        </asp:UpdatePanel>
</div>
</div><div class="row mb-4">
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Item/Article Name</label>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                <ContentTemplate>
                                                    <%--<asp:TextBox ID="txtProjectioncode" runat="server" Text="" CssClass="textBoxLeft"
                            Width="100px"></asp:TextBox>--%>
                                                    <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;" placeholder="Search item"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                                CompletionInterval="0" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionListElementID="AutoCompleteMyElement2"
                                                                CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionSetCount="30"
                                                                EnableCaching="True" FirstRowSelected="true" MinimumPrefixLength="1"
                                                                ServiceMethod="GetItemList" TargetControlID="txtItem" UseContextKey="True">
                                                            </asp:AutoCompleteExtender>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                    <div id="AutoCompleteMyElement2">
                                                    </div>
                                                    <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">IR ID</label>
<asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtPOID" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;" placeholder="Enter IR ID"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel><div id="AutoCompleteMyElement"></div>
</div>
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">To Date</label>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
<div style="position: relative; width: 90%;">
                                                <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" style="width: 100%; padding-right: 40px;" placeholder="dd/MM/yyyy" SkinID="small-textbox"></asp:TextBox>
                                                <asp:Image ID="imgToDate" runat="server"
                                                    ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                <asp:CalendarExtender ID="ceToDate" runat="server" CssClass="MyCalendar"
                                                    Format="dd/MM/yyyy" PopupButtonID="imgToDate" TargetControlID="txtToDate">
                                                </asp:CalendarExtender>
                                            </div>
</ContentTemplate>
                                        </asp:UpdatePanel>
</div>
</div><div class="row mb-4">
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Prepared By</label>
<asp:TextBox ID="txtPreparedBy" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;" placeholder="Search employee"></asp:TextBox>
                                            <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetPreparedBy"
                                                TargetControlID="txtPreparedBy" CompletionListElementID="acePreparedByDiv" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="30" UseContextKey="True" OnClientItemSelected="SelectedEmployeeID">
                                            </asp:AutoCompleteExtender>
                                            <asp:HiddenField ClientIDMode="Static" ID="hdnPreparedBy" runat="server"></asp:HiddenField>
                                            <div id="acePreparedByDiv">
                                            </div>
                                        
</div>
<div class="col-md-4">
<label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Issue To</label>
<asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                <ContentTemplate>
                                                    <div class="d-flex gap-2" style="width: 90%;">
                                                                <asp:DropDownList ID="ddlOriginType" Enabled="false" runat="server" AutoPostBack="True"
                                                                    SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 45%; display: block;">
                                                                </asp:DropDownList>
                                                            
                                                                <asp:DropDownList ID="ddlOriginID" runat="server" AutoPostBack="false"
                                                                    SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 55%; display: block;">
                                                                </asp:DropDownList>
                                                            </div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
</div><asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                <ContentTemplate>
                                                    <%--  <asp:DropDownList ID="ddlPurposeID" runat="server" CssClass="select" Width="100px">
                                </asp:DropDownList>--%>
                                                    <%--  <asp:TextBox ID="txtJobCode" runat="server" Text="" CssClass="textBoxLeft" Width="100px"></asp:TextBox>--%>
                                                </ContentTemplate>
                                            </asp:UpdatePanel><asp:UpdatePanel ID="UpdatePanel123" runat="server">
                                                <ContentTemplate>
                                                    <%-- <asp:TextBox ID="txtDocumentID" runat="server" CssClass="textBoxLeft" Width="100px"></asp:TextBox>--%>
                                                </ContentTemplate>
                                            </asp:UpdatePanel></asp:Panel>
</div></div>
<div class="row mb-3"><div class="col-12 text-center"><asp:Button ID="btnView" AccessKey="V" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="Search"
                            ></asp:Button>
                        &nbsp;
                        <asp:Button ID="btnCreate" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="New"  />
                        &nbsp;
                          <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                              Width="80" Height="23" AccessKey="E" Style="display: inline-block; vertical-align: middle;" />
                    </div></div>
</div></div></div></div>
</ContentTemplate></asp:UpdatePanel>
<div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
<asp:UpdatePanel ID="UpdatePanel4" runat="server">
        <ContentTemplate>
            
            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                <asp:GridView ID="GridView1" EmptyDataText="No Data Found!" DataKeyNames="Transaction ID"
                    AutoGenerateColumns="false" runat="server" Width="100%" AllowSorting="True" ShowFooter="false"
                    SkinID="WithOutPaging" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
<HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
<EmptyDataRowStyle CssClass="text-center text-muted p-4" />
<RowStyle CssClass="table-row" />
<AlternatingRowStyle CssClass="table-alt-row" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((CInt(ViewState("currentPageNumber")) - 1) * 20) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>



                        <asp:TemplateField HeaderText="Purchase Return ID">
                            <ItemTemplate>
                                <a href="PurchaseReturn.aspx?OperationMode=Edit&TransactionID=<%#Container.DataItem("Transaction ID")%>&SentTo=<%#Container.DataItem("Sent To")%>" id="a"
                                    onclick="showred()" target="_parent">
                                    <%# DataBinder.Eval(Container.DataItem, "Transaction ID")%>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Date" HeaderText="Date" />
                        <asp:BoundField DataField="Document" HeaderText="Trans Type" />
                        <asp:BoundField DataField="External_Ref_No1" HeaderText="Receipt ID"></asp:BoundField>                        
                        <asp:BoundField DataField="Issue_Type" HeaderText="Issue Type" />
                        <asp:BoundField DataField="Issue_To" HeaderText="Issue To" />
                        <asp:BoundField DataField="Warehouse_Name" HeaderText="Store" />
                        <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" />
                        <asp:BoundField DataField="Sent By" HeaderText="Sent By" />
                        <asp:BoundField DataField="Sent To" HeaderText="Sent To" />
                        <asp:BoundField DataField="Checked By" HeaderText="Checked By" />
                        <asp:BoundField DataField="Checked Date" HeaderText="Checked Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <%--<asp:BoundField DataField="Department" HeaderText="Department" />--%>
                        <%--<asp:TemplateField HeaderText="">
                            <ItemTemplate>
                                <a href="issue.aspx?TransactionID=<%#Container.DataItem("Transaction ID")%>" target="_parent">View </a>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                    </Columns>
                </asp:GridView>
            </div>

            <div class="d-flex justify-content-center mt-4 gap-2 flex-wrap" style="margin-bottom: 20px;">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last"
                    OnCommand="ChangePage" Visible="False" />
                <span class="ms-3 d-flex align-items-center text-dark fw-medium" style="font-size: 16px;">
                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"> Page </asp:Label><asp:Label ID="lblCurrentPage" runat="server"
                        Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label><asp:Label
                            ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent">of</asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"></asp:Label>
</span>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ibtnExport" />
        </Triggers>
    </asp:UpdatePanel></div></div></div></div>
</div></div>
<script language="javascript" type="text/javascript">

    function IAmSelected(source, eventArgs) {

        //alert(" Key : " + eventArgs.get_text() + "  Value :  " + eventArgs.get_value());
        document.getElementById('ctl00_BodyContentPlaceHolder_hdnServiceID').value = eventArgs.get_value();

        //alert(document.getElementById('ctl00_BodyContentPlaceHolder_TabIssue_tabIssueDetail_dgIssueDetail_ctl02_hdnItemCode').value);
    }

    function SelectedEmployeeID(source, eventArgs) {
        var name = source._element.value.split(' | ');
        source._element.value = name[0].trim();
        $("#<%=txtPreparedBy.ClientID%>").val(name[1].trim())
            $("#<%=hdnPreparedBy.ClientID%>").val(name[0].trim())
        }
    </script>
</asp:Content>
