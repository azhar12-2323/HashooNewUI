<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="ReceiptList.aspx.vb" Inherits="Inventory_Transactions_ReceiptList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <style type="text/css">
        .hashoo-card label.hashoo-form-label::before,
        .hashoo-card label.hashoo-form-label::after { content: none !important; }
        .hashoo-card .chzn-container,
        .hashoo-container .chzn-container { display: none !important; }
        html body form .hashoo-card select.hashoo-form-control {
            display: block !important;
            width: 100% !important;
            appearance: auto !important;
            -webkit-appearance: menulist !important;
            -moz-appearance: menulist !important;
        }
        .rl-date-wrap { position: relative; width: 100%; }
        .rl-date-wrap .hashoo-form-control { width: 100% !important; padding-right: 40px !important; }
        .rl-date-wrap img {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            width: 20px;
            height: 20px;
        }
        .rl-advance-header {
            cursor: pointer;
            padding: 12px 15px;
            background-color: #f8f9fa;
            border-radius: 6px;
            border: 1px solid #dee2e6;
            margin-bottom: 12px;
        }
        .rl-advance-header strong { font-size: 15px; color: #333; }
        .rl-grid-wrap {
            width: 100%;
            overflow-x: auto;
            max-height: 600px;
            overflow-y: auto;
            border: 1px solid #dee2e6;
            border-radius: 8px;
        }
        .rl-export-btn,
        html body form input.rl-export-btn {
            width: 80px !important;
            height: 23px !important;
            max-width: none !important;
            display: inline-block !important;
            vertical-align: middle !important;
            border: 0 !important;
            padding: 0 !important;
            background: transparent !important;
        }
    </style>

    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Receipt List</h4>
                <p class="hashoo-page-subtitle">Search and manage receipt notes</p>
            </div>

            <asp:UpdatePanel ID="updtReciptListk" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <div class="text-center mb-3">
                                        <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                    </div>

                                    <div class="row g-3 mb-4">
                                        <div class="col-md-6">
                                            <label for="<%= ddlStatus.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Status</label>
                                            <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" EnableTheming="false" CssClass="hashoo-form-control"></asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="<%= txtTransactionID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Receipt ID</label>
                                            <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter Receipt ID"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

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

                                    <asp:Panel ID="pnlCollapsible_signatories" runat="server" CssClass="rl-advance-header">
                                        <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" Style="margin-right: 10px;" />
                                        <strong>Advanced Search</strong>
                                    </asp:Panel>

                                    <asp:Panel ID="pnlSignatories" runat="server">
                                        <div class="row g-3 mt-2">
                                            <div class="col-md-4">
                                                <label for="<%= ddlFormID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Receipt Type</label>
                                                <asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="ddlFormID" Enabled="false" runat="server" EnableTheming="false" CssClass="hashoo-form-control"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= ddlWarehouseID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Store</label>
                                                <asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="ddlWarehouseID" runat="server" EnableTheming="false" CssClass="hashoo-form-control"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= txtFromDate.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">From Date</label>
                                                <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                                    <ContentTemplate>
                                                        <div class="rl-date-wrap">
                                                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                            <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                            <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate"
                                                                Format="dd/MM/yyyy" PopupButtonID="imgFromDate">
                                                            </asp:CalendarExtender>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>

                                            <div class="col-md-4">
                                                <label for="<%= txtItem.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Item / Article</label>
                                                <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                    <ContentTemplate>
                                                        <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" placeholder="Search item or article"></asp:TextBox>
                                                        <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                                            TargetControlID="txtItem" CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="30" UseContextKey="False">
                                                        </asp:AutoCompleteExtender>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                                <div id="AutoCompleteMyElement"></div>
                                                <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= txtPOID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">PO ID</label>
                                                <asp:TextBox ID="txtPOID" runat="server" CssClass="hashoo-form-control" placeholder="Enter PO ID"></asp:TextBox>
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= txtToDate.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">To Date</label>
                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                    <ContentTemplate>
                                                        <div class="rl-date-wrap">
                                                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                            <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                            <asp:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate"
                                                                Format="dd/MM/yyyy" PopupButtonID="imgToDate">
                                                            </asp:CalendarExtender>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>

                                            <div class="col-md-4">
                                                <label for="<%= ddlPreperedBy.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Prepared By</label>
                                                <asp:DropDownList ID="ddlPreperedBy" runat="server" EnableTheming="false" CssClass="hashoo-form-control"></asp:DropDownList>
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= ddlOriginType.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Origin Type</label>
                                                <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="ddlOriginType" Enabled="false" runat="server" AutoPostBack="True" EnableTheming="false" CssClass="hashoo-form-control"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                            <div class="col-md-4">
                                                <label for="<%= txtOriginID.ClientID %>" class="form-label fw-bold text-dark" style="font-size: 16px;">Origin</label>
                                                <asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                                    <ContentTemplate>
                                                        <asp:HiddenField ID="hdnOriginID" runat="server" />
                                                        <asp:TextBox ID="txtOriginID" runat="server" AutoPostBack="true" MaxLength="50" TabIndex="10" CssClass="hashoo-form-control" placeholder="Search origin"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="rfvOriginID" runat="server" ControlToValidate="txtOriginID"
                                                            ErrorMessage="Origin is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:AutoCompleteExtender ID="aceOriginID" runat="server" ServiceMethod="GetOriginList"
                                                            TargetControlID="txtOriginID" CompletionListElementID="Div" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedValue">
                                                        </asp:AutoCompleteExtender>
                                                        <div id="Div"></div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                    </asp:Panel>

                                    <div style="display: none;">
                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtDocumentID" runat="server" Visible="false"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlPurchasedBy" runat="server" AppendDataBoundItems="true" Visible="false" EnableTheming="false"></asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlPurchaseType" runat="server" AppendDataBoundItems="true" Visible="false" EnableTheming="false"></asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>

                                    <div class="d-flex justify-content-center align-items-center gap-3 mt-4">
                                        <asp:Button ID="btnView" AccessKey="V" runat="server" Text="Search" CssClass="hashoo-btn hashoo-btn-primary" Style="min-width: 120px;" CausesValidation="false" />
                                        <asp:Button ID="btnCreate" runat="server" Text="New" CssClass="hashoo-btn hashoo-btn-primary" Style="min-width: 120px;" CausesValidation="false" />
                                        <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel"
                                            ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80" Height="23" AccessKey="E"
                                            CausesValidation="false" CssClass="rl-export-btn" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="ibtnExport" />
                </Triggers>
            </asp:UpdatePanel>

            <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                <ContentTemplate>
                    <div class="row">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card mt-3">
                                <div class="hashoo-card-body">
                                    <div class="hashoo-table-wrapper rl-grid-wrap">
                                        <asp:GridView ID="GridView1" EmptyDataText="No Data Found!" DataKeyNames="Transaction ID"
                                            AutoGenerateColumns="false" Visible="false" runat="server" Width="100%" AllowPaging="false" AllowSorting="True"
                                            ShowFooter="false" EnableTheming="false" GridLines="None"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0">
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No.">
                                                    <ItemTemplate>
                                                        <%#((CInt(ViewState("currentPageNumber")) - 1) * 50) + (Container.DataItemIndex + 1)%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Transaction ID" HeaderText="Receipt ID" />
                                                <asp:BoundField DataField="Make_Date" HeaderText="Date" />
                                                <asp:BoundField DataField="DocumentTR_ID" HeaderText="Document" />
                                                <asp:BoundField DataField="ID" HeaderText="Supplier" />
                                                <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" />
                                                <asp:BoundField DataField="Sent By" HeaderText="Sent By" />
                                                <asp:BoundField DataField="Sent To" HeaderText="Sent To" />
                                            </Columns>
                                        </asp:GridView>

                                        <asp:GridView ID="GridView2" EmptyDataText="No Data Found!" DataKeyNames="Transaction ID"
                                            AutoGenerateColumns="false" runat="server" Width="100%" AllowPaging="false" AllowSorting="True"
                                            ShowFooter="false" EnableTheming="false"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0"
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
                                                        <%#((CInt(ViewState("currentPageNumber")) - 1) * 50) + (Container.DataItemIndex + 1)%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Receipt ID" HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <a href='<%# "Receipt.aspx?OperationMode=Edit&TransactionID=" & Container.DataItem("Transaction ID") & "&SentTo=" & Container.DataItem("Sent_To") %>'
                                                            target="_parent" style="color: #007bff; text-decoration: underline; font-weight: 500;">
                                                            <%# DataBinder.Eval(Container.DataItem, "Transaction ID")%>
                                                        </a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Make_Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="DocumentTR_ID" HeaderText="Receipt Type" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="ID" HeaderText="Supplier/Department" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="Sent By" HeaderText="Sent By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="Sent To" HeaderText="Sent To" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                                <asp:BoundField DataField="ActivityType_Name" HeaderText="Pending Action" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                            </Columns>
                                        </asp:GridView>
                                    </div>

                                    <div class="d-flex justify-content-center mt-4 gap-2 flex-wrap">
                                        <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="First" OnCommand="ChangePage" Visible="False" CausesValidation="false" Style="min-width: 100px;" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Previous" OnCommand="ChangePage" Visible="False" CausesValidation="false" Style="min-width: 100px;" />
                                        <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Next" OnCommand="ChangePage" Visible="False" CausesValidation="false" Style="min-width: 100px;" />
                                        <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Last" OnCommand="ChangePage" Visible="False" CausesValidation="false" Style="min-width: 100px;" />
                                    </div>

                                    <div class="text-center mt-3">
                                        <asp:Label ID="lblPageText1" runat="server" Visible="False" CssClass="text-dark fw-medium" Style="font-size: 14px;"> Page </asp:Label>
                                        <asp:Label ID="lblCurrentPage" runat="server" Visible="False" CssClass="text-primary fw-bold" Style="font-size: 15px;"></asp:Label>
                                        <asp:Label ID="lblPageText2" runat="server" Visible="False" CssClass="text-dark fw-medium" Style="font-size: 14px;"> of </asp:Label>
                                        <asp:Label ID="lbltotalPages" runat="server" Visible="False" CssClass="text-primary fw-bold" Style="font-size: 15px;"></asp:Label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>

    <script type="text/javascript">
        function SelectedValue(source, eventArgs) {
            var hdnOriginID = document.getElementById('<%= hdnOriginID.ClientID %>');
            var selectedText = source._element.value;
            if (selectedText.indexOf(' | ') >= 0) {
                var parts = selectedText.split(' | ');
                hdnOriginID.value = parts[0].trim();
                source._element.value = parts[1].trim();
            } else if (eventArgs && eventArgs.get_value) {
                hdnOriginID.value = eventArgs.get_value();
            }
        }
    </script>
</asp:Content>
