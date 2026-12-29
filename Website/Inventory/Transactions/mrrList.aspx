<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" CodeFile="mrrList.aspx.vb" Inherits="Inventory_Transactions_mrrList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Issue Request List</h4>
                <p class="hashoo-page-subtitle">Search and manage issue requests</p>
            </div>

    <script type="text/javascript">
        function SelectedRequiredID(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnRequiredID = document.getElementById('<%=hdnRequiredID.ClientID%>');
            hdnRequiredID.value = evalue;
            var name = source._element.value;
            source._element.value = name;
        }
        function SelectedItem(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnitemCode = document.getElementById('<%=hdnitemCode.ClientID%>');
            hdnitemCode.value = evalue;
            var name = source._element.value;
            source._element.value = name;
        }
        function SelectedPreparedBy(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnPreparedByID = document.getElementById('<%=hdnPreparedByID.ClientID%>');
            hdnPreparedByID.value = evalue;
            var name = source._element.value;
            source._element.value = name;
        }
    </script>

    <asp:UpdatePanel ID="updtMrrList" runat="server">
        <ContentTemplate>

            <!-- Search Filters Card -->
            <div id="dvIssueRequestSearchList" runat="server">
            <div class="row mb-3">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel runat="server">
                                <ContentTemplate>

                                    <!-- Success/Error Message -->
                                    <div id="dvMsgRow" runat="server" visible="false">
                                        <div class="alert alert-info" role="alert" id="dvMsg" runat="server" visible="false" style="border-radius: 8px; padding: 15px 20px; margin-bottom: 25px;">
                                            <asp:Image ID="imgMaster" runat="server" style="margin-right: 10px;" />
                                            <asp:Label ID="lblerror" runat="server"></asp:Label>
                                        </div>
                                    </div>

                                    <!-- Backward Compatibility Error Div -->
                                    <div id="dvError" runat="server" visible="false" class="alert alert-danger" style="border-radius: 8px; padding: 15px 20px; margin-bottom: 25px;">
                                        <asp:Image ID="imgError" runat="server" ImageUrl="~/App_Themes/Main/img/error.png" style="margin-right: 10px;" />
                                    </div>

                                    <!-- Hidden UpdatePanel for Backward Compatibility -->
                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server" Visible="false">
                                        <ContentTemplate>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>

                                    <!-- Basic Search Filters -->
                                    <div class="row g-3 mb-4">
                                        <!-- Status -->
                                        <div class="col-md-6">
                                            <label for="<%= ddlStatus.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Status</label>
                                            <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" style="width: 90%;"></asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>

                                        <!-- Issue Request ID -->
                                        <div class="col-md-6">
                                            <label for="<%= txtTransactionID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Issue Request ID</label>
                                            <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter Issue Request ID" style="width: 90%;"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Advanced Search Section -->
                                    <div class="mb-3">
                                        <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" 
                                            CollapseControlID="pnlCollapsible_signatories"
                                            ExpandControlID="pnlCollapsible_signatories" 
                                            TargetControlID="pnlSignatories"
                                            ImageControlID="imgSignatories" 
                                            Enabled="true" 
                                            ExpandDirection="Vertical" 
                                            ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                            Collapsed="true" 
                                            CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                        </ajaxToolkit:CollapsiblePanelExtender>

                                        <asp:Panel ID="pnlCollapsible_signatories" runat="server" CssClass="mb-3" style="cursor: pointer; padding: 12px 15px; background-color: #f8f9fa; border-radius: 6px; border: 1px solid #dee2e6;">
                                            <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" style="margin-right: 10px;" />
                                            <strong style="font-size: 15px; color: #333;">Advanced Search</strong>
                                        </asp:Panel>

                                        <asp:Panel ID="pnlSignatories" runat="server">
                                            <div class="row g-3 mt-2">
                                                <!-- Row 1: Item/Article and From Date -->
                                                <div class="col-md-6">
                                                    <label for="<%= txtItem.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Item / Article</label>
                                                    <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" placeholder="Search item or article" style="width: 90%;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                                ServiceMethod="GetItemList" 
                                                                TargetControlID="txtItem"
                                                                CompletionListElementID="AutoCompleteMyElement2"
                                                                CompletionInterval="0" 
                                                                EnableCaching="True"
                                                                MinimumPrefixLength="1" 
                                                                FirstRowSelected="true"
                                                                CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass"
                                                                CompletionListCssClass="CompletionListCssClass"
                                                                OnClientItemSelected="SelectedItem"
                                                                CompletionSetCount="30"
                                                                UseContextKey="true">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="AutoCompleteMyElement2"></div>
                                                            <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <div class="col-md-6">
                                                    <label for="<%= txtFromDate.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">From Date</label>
                                                    <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                                        <ContentTemplate>
                                                            <div style="position: relative; width: 90%;">
                                                                <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" style="width: 100%; padding-right: 40px;"></asp:TextBox>
                                                                <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" 
                                                                    style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer; width: 20px; height: 20px;" />
                                                                <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></asp:CalendarExtender>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <!-- Row 2: Prepared By and To Date -->
                                                <div class="col-md-6">
                                                    <label for="<%= txtPreparedByID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Prepared By</label>
                                                    <asp:UpdatePanel ID="UpdatePanel505" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtPreparedByID" runat="server" CssClass="hashoo-form-control" placeholder="Search prepared by" style="width: 90%;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="acPreparedBy" runat="server"
                                                                ServiceMethod="GetPreparedBys" 
                                                                TargetControlID="txtPreparedByID"
                                                                CompletionListElementID="AutoCompleteMyElement3"
                                                                CompletionInterval="0" 
                                                                EnableCaching="True"
                                                                MinimumPrefixLength="1" 
                                                                FirstRowSelected="true"
                                                                CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass"
                                                                CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30"
                                                                OnClientItemSelected="SelectedPreparedBy"
                                                                UseContextKey="true">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="AutoCompleteMyElement3"></div>
                                                            <asp:HiddenField ID="hdnPreparedByID" runat="server" Value="" />
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <div class="col-md-6">
                                                    <label for="<%= txtToDate.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">To Date</label>
                                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                        <ContentTemplate>
                                                            <div style="position: relative; width: 90%;">
                                                                <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" style="width: 100%; padding-right: 40px;"></asp:TextBox>
                                                                <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" 
                                                                    style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer; width: 20px; height: 20px;" />
                                                                <asp:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></asp:CalendarExtender>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <!-- Row 3: Required Type -->
                                                <div class="col-md-6">
                                                    <label for="<%= ddlOriginType.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Required Type</label>
                                                    <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlOriginType" runat="server" SkinID="WithOutJquery" AutoPostBack="True" CssClass="hashoo-form-control" style="width: 90%; margin-bottom: 10px;"></asp:DropDownList>
                                                            <asp:TextBox ID="txtOriginID" runat="server" CssClass="hashoo-form-control" placeholder="Search required type" style="width: 90%;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="acRequiredID" runat="server"
                                                                ServiceMethod="GetEmplyeeORDepartmentList" 
                                                                TargetControlID="txtOriginID"
                                                                CompletionListElementID="dvRequiredID"
                                                                CompletionInterval="0" 
                                                                EnableCaching="True"
                                                                MinimumPrefixLength="1" 
                                                                FirstRowSelected="true"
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

                                                <!-- Hidden Purpose Field -->
                                                <div class="col-md-6" style="display: none;">
                                                    <asp:UpdatePanel ID="Ajaxpanel10" Visible="false" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlPurposeID" Visible="false" runat="server"></asp:DropDownList>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </asp:Panel>
                                    </div>

                                    <!-- Action Buttons -->
                                    <div class="d-flex justify-content-center gap-3 mt-4">
                                        <asp:Button ID="btnView" AccessKey="V" runat="server" Text="Search" CssClass="hashoo-btn hashoo-btn-primary" style="min-width: 120px;" />
                                        <asp:Button ID="btnCreate" runat="server" Text="New" CssClass="hashoo-btn hashoo-btn-primary" style="min-width: 120px;" />
                                        <asp:ImageButton runat="server" ID="ibtnExport" Visible="false" ToolTip="Export to Excel"
                                            ImageUrl="../../Images/excel-logo.jpg" Height="28px" Width="28px" AccessKey="E" style="margin-left: 10px;" />
                                    </div>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>
            </div>

        </ContentTemplate>
    </asp:UpdatePanel>

    <!-- GridView Section -->
    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
        <ContentTemplate>
            <div class="row">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <div class="hashoo-card mt-3">
                        <div class="hashoo-card-body">
                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 8px;">
                                <asp:GridView ID="GridView1" 
                                    EmptyDataText="No Data Found!" 
                                    DataKeyNames="Issue_Request_ID" 
                                    AutoGenerateColumns="false" 
                                    runat="server" 
                                    ShowFooter="false"
                                    CssClass="hashoo-table table table-bordered table-hover mb-0"
                                    Width="150%"
                                    HeaderStyle-BackColor="#495057"
                                    HeaderStyle-ForeColor="White"
                                    HeaderStyle-Font-Bold="true"
                                    HeaderStyle-Font-Size="14px"
                                    HeaderStyle-Wrap="false"
                                    RowStyle-Font-Size="14px"
                                    RowStyle-ForeColor="#000000">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No." HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                            <ItemTemplate>
                                                <%#((CInt(ViewState("currentPageNumber")) - 1)*50) + (Container.DataItemIndex + 1)%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="IR ID">
                                            <ItemTemplate>
                                                <a href='<%# "mrrBS.aspx?SentTo=" & DataBinder.Eval(Container.DataItem, "Sent To ID") & "&IRRID=" & DataBinder.Eval(Container.DataItem, "Issue_Request_ID")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Issue_Request_ID")%>);"
                                                    target="_parent" style="color: #007bff; text-decoration: underline; font-weight: 500;"><%# DataBinder.Eval(Container.DataItem, "Transaction ID")%></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <asp:BoundField DataField="Request_By_Department_Name" HeaderText="Request By Department" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Date" HeaderText="IR Date" DataFormatString="{0:dd/MM/yyyy}" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Store" HeaderText="Store" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Sent By" HeaderText="Sent By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Sent To" HeaderText="Sent To" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                    </Columns>
                                </asp:GridView>
                            </div>

                            <!-- Pagination Controls -->
                            <div class="d-flex justify-content-center mt-4 gap-2 flex-wrap">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" 
                                    CommandName="First" OnCommand="ChangePage" Visible="False" CausesValidation="false" style="min-width: 100px;" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" 
                                    CommandName="Previous" OnCommand="ChangePage" Visible="False" CausesValidation="false" style="min-width: 100px;" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" 
                                    CommandName="Next" OnCommand="ChangePage" Visible="False" CausesValidation="false" style="min-width: 100px;" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" 
                                    CommandName="Last" OnCommand="ChangePage" Visible="False" CausesValidation="false" style="min-width: 100px;" />
                            </div>
                            
                            <!-- Page Info -->
                            <div class="text-center mt-3">
                                <asp:Label ID="lblPageText1" runat="server" Visible="False" CssClass="text-dark fw-medium" style="font-size: 14px;"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" CssClass="text-primary fw-bold" style="font-size: 15px;"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False" CssClass="text-dark fw-medium" style="font-size: 14px;"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False" CssClass="text-primary fw-bold" style="font-size: 15px;"></asp:Label>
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
    <script type="text/javascript">
        function GetItem(link, Id) {
            var row = link.parentNode.parentNode;
            row.style.cssText = 'background-color:#e9ecef !important';
        }
    </script>
</asp:Content>
