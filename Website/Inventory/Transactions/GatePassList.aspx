<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="GatePassList.aspx.cs" Inherits="Inventory_Transactions_GatePassList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Gate Pass List</h4>
                <p class="hashoo-page-subtitle">Search and manage gate passes</p>
            </div>

            <asp:UpdatePanel ID="updtMrrList" runat="server">
                <ContentTemplate>

                    <!-- Search Filters Card -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <!-- Error / Message -->
                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                        <ContentTemplate>
                                            <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red; display: block; margin-bottom: 15px; font-weight: 600;"></asp:Label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>

                                    <!-- Basic Search Row -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                Status
                                            </label>
                                            <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Style="width: 80%; display: block;">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                Gate Pass ID
                                            </label>
                                            <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter Gate Pass ID" Style="width: 80%; display: block;"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server"
                                                        ServiceMethod="GetTransactionIDS" TargetControlID="txtTransactionID"
                                                        CompletionListElementID="dvtrans"
                                                        CompletionInterval="0" EnableCaching="True"
                                                        MinimumPrefixLength="1" FirstRowSelected="true"
                                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass"
                                                        CompletionListCssClass="CompletionListCssClass"
                                                        OnClientItemSelected="SelectedTransaction"
                                                        CompletionSetCount="30"
                                                        UseContextKey="True">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="dvtrans"></div>
                                                    <asp:HiddenField ID="hdnTransactionID" runat="server" Value="" />
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Advanced Search Collapsible Section -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_signatories"
                                                ExpandControlID="pnlCollapsible_signatories" TargetControlID="pnlSignatories"
                                                ImageControlID="imgSignatories" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                                Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                            </ajaxToolkit:CollapsiblePanelExtender>
                                            <asp:Panel ID="pnlCollapsible_signatories" runat="server" CssClass="collapsible-header" Style="cursor: pointer; padding: 10px; background: #f8f9fa; border-radius: 5px; margin-bottom: 10px;">
                                                <p class="p mb-0" style="font-size: 16px; font-weight: 600;">
                                                    <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" />
                                                    Advance Search
                                                </p>
                                            </asp:Panel>
                                            <asp:Panel ID="pnlSignatories" runat="server">

                                                <!-- Issue Type (hidden, same as reference UI - controls kept for code-behind) -->
                                                <div style="display: none;">
                                                    <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlOriginType" runat="server" SkinID="WithOutJquery" AutoPostBack="True">
                                                                <asp:ListItem Text="All" Value="0" Selected="True"></asp:ListItem>
                                                                <asp:ListItem Text="Property" Value="B"></asp:ListItem>
                                                                <asp:ListItem Text="Supplier" Value="S"></asp:ListItem>
                                                                <asp:ListItem Text="Other" Value="O"></asp:ListItem>
                                                            </asp:DropDownList>
                                                            <asp:TextBox ID="txtOriginID" Visible="false" runat="server"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="acRequiredID" runat="server"
                                                                ServiceMethod="GetEmplyeeORDepartmentList" TargetControlID="txtOriginID"
                                                                CompletionListElementID="dvRequiredID"
                                                                CompletionInterval="0" EnableCaching="True"
                                                                MinimumPrefixLength="1" FirstRowSelected="true"
                                                                CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass"
                                                                CompletionListCssClass="CompletionListCssClass"
                                                                OnClientItemSelected="SelectedRequiredID"
                                                                CompletionSetCount="30"
                                                                UseContextKey="True">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="dvRequiredID"></div>
                                                            <asp:HiddenField ID="hdnRequiredID" runat="server" Value="" />
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <!-- Row 1: From Date, To Date, Item -->
                                                <div class="row mb-4">
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">From Date</label>
                                                        <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                                            <ContentTemplate>
                                                                <div style="position: relative; width: 90%;">
                                                                    <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" Style="width: 100%; padding-right: 40px;"></asp:TextBox>
                                                                    <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                                    <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></asp:CalendarExtender>
                                                                </div>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">To Date</label>
                                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                            <ContentTemplate>
                                                                <div style="position: relative; width: 90%;">
                                                                    <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" Style="width: 100%; padding-right: 40px;"></asp:TextBox>
                                                                    <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                                    <asp:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></asp:CalendarExtender>
                                                                </div>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Item / Article Name</label>
                                                        <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                            <ContentTemplate>
                                                                <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" placeholder="Search item" Style="width: 90%; display: block;"></asp:TextBox>
                                                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                                    ServiceMethod="GetItemList" TargetControlID="txtItem"
                                                                    CompletionListElementID="AutoCompleteMyElement2"
                                                                    CompletionInterval="0" EnableCaching="True"
                                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                                                    CompletionListCssClass="CompletionListCssClass"
                                                                    OnClientItemSelected="SelectedItem"
                                                                    CompletionSetCount="30"
                                                                    UseContextKey="true">
                                                                </asp:AutoCompleteExtender>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <div id="AutoCompleteMyElement2"></div>
                                                        <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                                        <asp:HiddenField ID="hdnItemName" runat="server" Value="" />
                                                    </div>
                                                </div>

                                                <!-- Row 2: Prepared By, Return Type, Check Out/In -->
                                                <div class="row mb-4">
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Prepared By</label>
                                                        <asp:UpdatePanel ID="UpdatePanel505" runat="server">
                                                            <ContentTemplate>
                                                                <asp:TextBox ID="txtPreparedByID" runat="server" CssClass="hashoo-form-control" placeholder="Search employee" Style="width: 90%; display: block;"></asp:TextBox>
                                                                <asp:AutoCompleteExtender ID="acPreparedBy" runat="server"
                                                                    ServiceMethod="GetPreparedBys" TargetControlID="txtPreparedByID"
                                                                    CompletionListElementID="AutoCompleteMyElement3"
                                                                    CompletionInterval="0" EnableCaching="True"
                                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                                                    CompletionListCssClass="CompletionListCssClass"
                                                                    CompletionSetCount="30"
                                                                    OnClientItemSelected="SelectedPreparedBy"
                                                                    UseContextKey="true">
                                                                </asp:AutoCompleteExtender>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <div id="AutoCompleteMyElement3"></div>
                                                        <asp:HiddenField ID="hdnPreparedByID" runat="server" Value="" />
                                                    </div>
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Return Type</label>
                                                        <asp:DropDownList ID="ddlReturnType" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                                            <asp:ListItem Text="Returnable" Value="1"></asp:ListItem>
                                                            <asp:ListItem Text="Non-Returnable" Value="0"></asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-4">
                                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px;">Check Out/In</label>
                                                        <asp:DropDownList ID="ddlCheckInCheckOut" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                                            <asp:ListItem Text="Ready for Check-Out" Value="39"></asp:ListItem>
                                                            <asp:ListItem Text="Check-In" Value="35"></asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>

                                                <!-- Purpose (hidden, same as original) -->
                                                <asp:UpdatePanel ID="Ajaxpanel10" Visible="false" runat="server">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="ddlPurposeID" Visible="false" runat="server"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>

                                            </asp:Panel>
                                        </div>
                                    </div>

                                    <!-- Search Button -->
                                    <div class="row mb-4">
                                        <div class="col-12 text-center gp-search-wrap">
                                            <asp:Button ID="btnView" AccessKey="V" runat="server" Text="Search" CssClass="hashoo-btn hashoo-btn-primary" OnClick="btnView_Click" Style="min-width: 150px; padding: 10px 30px;"></asp:Button>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Export Button (kept OUTSIDE UpdatePanel so Excel download works) -->
            <div class="row mb-3">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <asp:ImageButton runat="server" ID="ibtnExport" Visible="false" ToolTip="Export to Excel"
                        ImageUrl="../../Images/excel-logo.jpg" Height="26px" Width="26px" AccessKey="E" />
                </div>
            </div>

            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>

                    <!-- Results Grid Card -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <div class="hashoo-table-wrapper gp-grid-wrap">

                                        <asp:GridView ID="gvGatePass" EmptyDataText="No Data Found!" DataKeyNames="Gatepass_ID" AutoGenerateColumns="false" runat="server" ShowFooter="false"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0"
                                            HeaderStyle-BackColor="#495057"
                                            HeaderStyle-ForeColor="White"
                                            HeaderStyle-Font-Bold="true"
                                            HeaderStyle-HorizontalAlign="Center"
                                            RowStyle-HorizontalAlign="Center"
                                            AlternatingRowStyle-BackColor="#f8f9fa">
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No.">
                                                    <ItemTemplate>
                                                        <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Gate Pass ID">
                                                    <ItemTemplate>
                                                        <a href='<%# "GatePass.aspx?SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To") + "&GPID=" + DataBinder.Eval(Container.DataItem, "Gatepass_ID")%>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Gatepass_ID")%>);"
                                                            target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Issue_Type" HeaderText="Issue Type" />
                                                <asp:BoundField DataField="IssueTO" HeaderText="Issue To" />
                                                <asp:BoundField DataField="Is_Returnable" HeaderText="Return Type" />
                                                <asp:BoundField DataField="Created_By_ID" HeaderText="Prepared By" />
                                                <asp:BoundField DataField="Created_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                                                <asp:BoundField DataField="Sent_By" HeaderText="Sent By" />
                                                <asp:BoundField DataField="Sent_To_Name" HeaderText="Sent To" />
                                                <asp:BoundField DataField="Send_Date" HeaderText="Sent Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" />
                                                <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action" />
                                                <asp:BoundField DataField="Is_Closed" HeaderText="Closed" />
                                                <asp:BoundField DataField="Is_Active" HeaderText="Status" />

                                                <asp:TemplateField HeaderText="Print">
                                                    <ItemTemplate>
                                                        <asp:HyperLink ID="lnkPrint" NavigateUrl='<%# "../Reports/rptGatePass.aspx?Gatepass_ID="+ DataBinder.Eval(Container.DataItem,"Gatepass_ID") %>'
                                                            runat="server" Target="_parent">View</asp:HyperLink>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>

                                    </div>
                                    <!-- /.hashoo-table-wrapper -->

                                    <div class="gp-pager" style="margin-top: 25px; margin-bottom: 30px;" align="center">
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
                                </div>
                                <!-- /.hashoo-card-body -->
                            </div>
                            <!-- /.hashoo-card -->
                        </div>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

        </div>
        <!-- /.hashoo-container -->
    </div>
    <!-- /.hashoo-main-content -->

</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">
    <style type="text/css">
        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }

        /* ===== Gate Pass Grid (dark header, clean rows) ===== */
        .gp-grid-wrap {
            width: 100%;
            overflow-x: auto;
            border-radius: 8px;
        }
        .gp-grid-wrap table {
            width: 100% !important;
            border-collapse: separate !important;
            border-spacing: 0 !important;
            border: none !important;
            font-size: 13px;
            background: #fff !important;
        }
        .gp-grid-wrap table th {
            background: #495057 !important;
            background-image: none !important;
            color: #ffffff !important;
            font-weight: 600 !important;
            font-size: 14px;
            text-align: center !important;
            vertical-align: middle !important;
            padding: 12px 8px !important;
            border: none !important;
        }
        .gp-grid-wrap table th a {
            color: #ffffff !important;
        }
        .gp-grid-wrap table tr:first-child th:first-child {
            border-top-left-radius: 8px;
        }
        .gp-grid-wrap table tr:first-child th:last-child {
            border-top-right-radius: 8px;
        }
        .gp-grid-wrap table tr {
            background-color: #ffffff !important;
        }
        .gp-grid-wrap table tr:nth-child(odd) {
            background-color: #f8f9fa !important;
        }
        .gp-grid-wrap table td {
            background: transparent !important;
            color: #333333 !important;
            text-align: center !important;
            vertical-align: middle !important;
            padding: 10px 8px !important;
            border: none !important;
            border-bottom: 1px solid #ffffff !important;
        }
        .gp-grid-wrap table td a {
            color: #0d6efd !important;
            text-decoration: none !important;
            font-weight: 500;
        }
        .gp-grid-wrap table td a:hover {
            text-decoration: underline !important;
        }

        /* ===== Pager Buttons (blue pill) ===== */
        .gp-pager input[type="submit"],
        .gp-search-wrap input[type="submit"] {
            background: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%) !important;
            background-image: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%) !important;
            color: #ffffff !important;
            border: none !important;
            border-radius: 25px !important;
            font-weight: 600 !important;
            font-size: 14px !important;
            cursor: pointer;
            box-shadow: 0 2px 6px rgba(11, 87, 208, 0.35) !important;
            transition: all 0.2s ease;
            height: auto !important;
            line-height: normal !important;
        }
        .gp-pager input[type="submit"] {
            min-width: 94px;
            padding: 8px 18px !important;
            margin: 0 5px 8px 5px !important;
        }
        .gp-search-wrap input[type="submit"] {
            min-width: 94px;
            padding: 9px 26px !important;
        }
        .gp-pager input[type="submit"]:hover,
        .gp-search-wrap input[type="submit"]:hover {
            background: linear-gradient(135deg, #0b57d0 0%, #0842a0 100%) !important;
            box-shadow: 0 4px 10px rgba(11, 87, 208, 0.45) !important;
        }
        .gp-pager span {
            font-size: 15px;
            color: #212529;
        }
    </style>
    <script type="text/javascript">
        function GetItem(link, Id) {
            var row = link.parentNode.parentNode;
            row.style.cssText = 'background-color:#C0C0C0 !important';
        }
        function SelectedTransaction(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnTransaction = document.getElementById('<%=hdnTransactionID.ClientID%>');
            hdnTransaction.value = evalue
            var name = source._element.value
            source._element.value = name
        }
        function SelectedRequiredID(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnRequiredID = document.getElementById('<%=hdnRequiredID.ClientID%>');
            hdnRequiredID.value = evalue
            var name = source._element.value
            source._element.value = name
        }
        function SelectedItem(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnitemCode = document.getElementById('<%=hdnitemCode.ClientID%>');
            var hdnitemName = document.getElementById('<%=hdnItemName.ClientID%>');
            hdnitemCode.value = evalue
            var name = source._element.value
            source._element.value = name
            hdnitemName.value = name
        }
        function SelectedPreparedBy(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnPreparedByID = document.getElementById('<%=hdnPreparedByID.ClientID%>');
            hdnPreparedByID.value = evalue
            var name = source._element.value
            source._element.value = name
        }
    </script>
</asp:Content>
