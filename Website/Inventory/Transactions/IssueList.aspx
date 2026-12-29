<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="IssueList.aspx.vb" Inherits="Inventory_Transactions_IssueList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction" style="padding-top: 20px;">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Issue List</h4>
                <p class="hashoo-page-subtitle">Search and manage inventory issue transactions</p>
            </div>

    <asp:UpdatePanel ID="updtIssueList" runat="server">
        <ContentTemplate>

            <!-- Search Filters Card -->
            <div class="row mb-3">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                <ContentTemplate>

                                    <!-- Success/Error Message -->
                                    <div id="dvMsgRow" runat="server" visible="false" style="display: none;">
                                        <div class="alert alert-info" role="alert" style="border-radius: 8px; padding: 15px 20px; margin-bottom: 25px;">
                                            <asp:Label ID="lblerror" runat="server"></asp:Label>
                                        </div>
                                    </div>

                                    <!-- Basic Search Row -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                Status
                                            </label>
                                            <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                Issue ID
                                            </label>
                                            <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter Issue ID" style="width: 90%; display: block;"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Advanced Search Collapsible Section -->
                                    <ajaxToolkit:CollapsiblePanelExtender ID="cpeAdvanceSearch" runat="server" CollapseControlID="pnlCollapsible_AdvanceSearch"
                                        ExpandControlID="pnlCollapsible_AdvanceSearch" TargetControlID="pnlAdvanceSearch"
                                        ImageControlID="imgAdvanceSearch" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                        Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                    </ajaxToolkit:CollapsiblePanelExtender>

                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <div class="hashoo-card" style="border: 1px solid #e0e0e0;">
                                                <div class="hashoo-card-header" style="cursor: pointer; background-color: #f8f9fa; border-bottom: 1px solid #dee2e6; padding: 12px 20px;">
                                                    <asp:Panel ID="pnlCollapsible_AdvanceSearch" runat="server" CssClass="d-flex align-items-center">
                                                        <asp:Image ID="imgAdvanceSearch" runat="server" ImageAlign="AbsMiddle" style="margin-right: 10px;" />
                                                        <span style="font-weight: 600; color: #495057;">Advanced Search</span>
                                                    </asp:Panel>
                                                </div>
                                                <asp:Panel ID="pnlAdvanceSearch" runat="server">
                                                    <div class="hashoo-card-body">
                                                        <!-- Row 1: Trans Name, From Date, IR ID -->
                                                        <div class="row mb-3">
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    Trans Name
                                                                </label>
                                                                <asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:DropDownList ID="ddlFormID" SkinID="WithOutJquery" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                                        </asp:DropDownList>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    From Date
                                                                </label>
                                                                <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                                                    <ContentTemplate>
                                                                        <div style="display: flex; align-items: center; width: 90%;">
                                                                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" style="flex: 1;"></asp:TextBox>
                                                                            <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="margin-left: 8px; cursor: pointer;" />
                                                                            <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate"
                                                                                Format="dd/MM/yyyy" PopupButtonID="imgFromDate">
                                                                            </asp:CalendarExtender>
                                                                        </div>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    IR ID
                                                                </label>
                                                                <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:TextBox ID="txtPOID" runat="server" CssClass="hashoo-form-control" placeholder="Enter IR ID" style="width: 90%; display: block;"></asp:TextBox>
                                                                        <div id="AutoCompleteMyElement"></div>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>

                                                        <!-- Row 2: Store, To Date, Prepared By -->
                                                        <div class="row mb-3">
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    Store
                                                                </label>
                                                                <asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:DropDownList ID="ddlWarehouseID" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                                        </asp:DropDownList>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    To Date
                                                                </label>
                                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                                    <ContentTemplate>
                                                                        <div style="display: flex; align-items: center; width: 90%;">
                                                                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" style="flex: 1;"></asp:TextBox>
                                                                            <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="margin-left: 8px; cursor: pointer;" />
                                                                            <asp:CalendarExtender ID="ceToDate" runat="server" CssClass="MyCalendar"
                                                                                Format="dd/MM/yyyy" PopupButtonID="imgToDate" TargetControlID="txtToDate">
                                                                            </asp:CalendarExtender>
                                                                        </div>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    Prepared By
                                                                </label>
                                                                <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="hashoo-form-control" placeholder="Enter Prepared By" style="width: 90%; display: block;"></asp:TextBox>
                                                                <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetPreparedBy"
                                                                    TargetControlID="txtPreparedBy" CompletionListElementID="acePreparedByDiv" CompletionInterval="0"
                                                                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                    CompletionSetCount="30" UseContextKey="True" OnClientItemSelected="SelectedEmployeeID">
                                                                </asp:AutoCompleteExtender>
                                                                <asp:HiddenField ClientIDMode="Static" ID="hdnPreparedBy" runat="server"></asp:HiddenField>
                                                                <div id="acePreparedByDiv"></div>
                                                            </div>
                                                        </div>

                                                        <!-- Row 3: Item/Article Name, Issue To -->
                                                        <div class="row mb-3">
                                                            <div class="col-md-6">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    Item/Article Name
                                                                </label>
                                                                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                                            <ContentTemplate>
                                                                                <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" placeholder="Search Item" style="width: 90%; display: block;"></asp:TextBox>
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
                                                                        <div id="AutoCompleteMyElement2"></div>
                                                                        <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                                    Issue To
                                                                </label>
                                                                <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                                    <ContentTemplate>
                                                                        <div style="display: flex; gap: 10px; width: 90%;">
                                                                            <asp:DropDownList ID="ddlOriginType" runat="server" AutoPostBack="True" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="flex: 1;">
                                                                            </asp:DropDownList>
                                                                            <asp:DropDownList ID="ddlOriginID" runat="server" AutoPostBack="false" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="flex: 1;">
                                                                            </asp:DropDownList>
                                                                        </div>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>

                                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                            <ContentTemplate>
                                                                <%--  <asp:DropDownList ID="ddlPurposeID" runat="server" CssClass="select" Width="100px"></asp:DropDownList>--%>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <asp:UpdatePanel ID="UpdatePanel123" runat="server">
                                                            <ContentTemplate>
                                                                <%-- <asp:TextBox ID="txtDocumentID" runat="server" CssClass="textBoxLeft" Width="100px"></asp:TextBox>--%>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>

                                                    </div>
                                                </asp:Panel>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Action Buttons -->
                                    <div class="row">
                                        <div class="col-12 text-center">
                                            <asp:Button ID="btnView" AccessKey="V" runat="server" Text="Search" CssClass="hashoo-btn hashoo-btn-primary me-2" style="min-width: 120px;" />
                                            <asp:Button ID="btnCreate" runat="server" Text="New" CssClass="hashoo-btn hashoo-btn-success me-2" style="min-width: 120px;" />
                                            <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                                Width="80" Height="23" AccessKey="E" Style="display: inline;" />
                                        </div>
                                    </div>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>

        </ContentTemplate>
    </asp:UpdatePanel>

    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
        <ContentTemplate>

            <!-- Grid View Section -->
            <div class="row">
                <div class="col-12">
                    <div class="hashoo-card mt-3">
                        <div class="hashoo-card-body" style="padding: 0;">
                            <div class="table-responsive">
                                <asp:GridView ID="GridView1" runat="server"
                                    EmptyDataText="No Data Found!" 
                                    DataKeyNames="Transaction ID"
                                    AutoGenerateColumns="false" 
                                    AllowSorting="True" 
                                    ShowFooter="false"
                                    CssClass="table table-hover hashoo-grid" 
                                    GridLines="None">
                                    <HeaderStyle CssClass="hashoo-grid-header" />
                                    <RowStyle CssClass="hashoo-grid-row" />
                                    <AlternatingRowStyle CssClass="hashoo-grid-alt-row" />
                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No." ItemStyle-Width="60px" HeaderStyle-CssClass="text-center" ItemStyle-CssClass="text-center">
                                            <ItemTemplate>
                                                <%#((CInt(ViewState("currentPageNumber")) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Issue ID" ItemStyle-Width="120px">
                                            <ItemTemplate>
                                                <a href="IssueBS.aspx?OperationMode=Edit&TransactionID=<%#Container.DataItem("Transaction ID")%>&SentTo=<%#Container.DataItem("Sent To")%>"
                                                    target="_parent" class="hashoo-link">
                                                    <%# DataBinder.Eval(Container.DataItem, "Transaction ID")%>
                                                </a>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:BoundField DataField="Date" HeaderText="Date" ItemStyle-Width="110px" HeaderStyle-CssClass="text-center" ItemStyle-CssClass="text-center" />
                                        <asp:BoundField DataField="Document" HeaderText="Trans Type" ItemStyle-Width="150px" />
                                        <asp:BoundField DataField="External_Ref_No1" HeaderText="IR ID / Receipt ID" ItemStyle-Width="150px" />
                                        <asp:BoundField DataField="PR_ID" HeaderText="PR ID" Visible="false" />
                                        <asp:BoundField DataField="Issue_Type" HeaderText="Issue Type" ItemStyle-Width="120px" />
                                        <asp:BoundField DataField="Issue_To" HeaderText="Issue To" ItemStyle-Width="150px" />
                                        <asp:BoundField DataField="Warehouse_Name" HeaderText="Store" ItemStyle-Width="150px" />
                                        <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" ItemStyle-Width="120px" />
                                        <asp:BoundField DataField="Sent By" HeaderText="Sent By" ItemStyle-Width="120px" />
                                        <asp:BoundField DataField="Sent To" HeaderText="Sent To" ItemStyle-Width="120px" />
                                        <asp:BoundField DataField="Checked By" HeaderText="Checked By" ItemStyle-Width="120px" />
                                        <asp:BoundField DataField="Checked Date" HeaderText="Checked Date" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-Width="110px" HeaderStyle-CssClass="text-center" ItemStyle-CssClass="text-center" />
                                        <%--<asp:BoundField DataField="Department" HeaderText="Department" />--%>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pagination Section -->
            <div class="row mt-3 mb-5">
                <div class="col-12 text-center">
                    <div class="hashoo-pagination">
                        <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-outline-primary me-2" CommandName="First"
                            OnCommand="ChangePage" Visible="False" />
                        <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-outline-primary me-2" CommandName="Previous"
                            OnCommand="ChangePage" Visible="False" />
                        <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-outline-primary me-2" CommandName="Next"
                            OnCommand="ChangePage" Visible="False" />
                        <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-outline-primary me-2" CommandName="Last"
                            OnCommand="ChangePage" Visible="False" />
                        <br />
                        <asp:Label ID="lblPageText1" runat="server" Visible="False" style="margin-top: 10px; display: inline-block;"> Page </asp:Label>
                        <asp:Label ID="lblCurrentPage" runat="server" Visible="False" style="font-weight: 600; display: inline-block;"></asp:Label>
                        <asp:Label ID="lblPageText2" runat="server" Visible="False" style="display: inline-block;"> of </asp:Label>
                        <asp:Label ID="lbltotalPages" runat="server" Visible="False" style="font-weight: 600; display: inline-block;"></asp:Label>
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ibtnExport" />
        </Triggers>
    </asp:UpdatePanel>

    </div>
    <!-- /.hashoo-container -->
</div>
<!-- /.hashoo-main-content -->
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
