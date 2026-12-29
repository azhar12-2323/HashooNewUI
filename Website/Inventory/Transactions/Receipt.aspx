<%@ Page Language="vb"
    AutoEventWireup="false"
    CodeFile="Receipt.aspx.vb"
    Inherits="WebInventory_Receipt"
    EnableViewStateMac="true"
    MasterPageFile="~/MasterPage.master"
    EnableViewState="true" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <style>
        #ctl00_BodyContentPlaceHolder_TabReceipt_tabReceiptDetail_dgReceiptDetail tr:nth-child(1) td {
            font-size: 12px !important;
            font-weight: bold !important;
            text-align: center !important;
            vertical-align: middle !important;
            color: #fff !important;
            padding: 9px !important;
            height: 30px !important;
        }
    </style>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="hashoo-page-title mb-1">Receipt Note</h4>
                    <p class="hashoo-page-subtitle mb-0">Fields marked with <span class="text-danger">*</span> are mandatory</p>
                </div>
            </div>
            <!-- Main Form Card -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                <ContentTemplate>
                                    <!-- Hidden Fields -->
                                    <asp:HiddenField ID="hdnROSD" runat="server"></asp:HiddenField>
                                    <div style="display: none">
                                        <asp:TextBox ID="txtPurchaseOrder_ID" runat="server"></asp:TextBox>
                                        <asp:TextBox ID="txtRec_Quantities" runat="server"></asp:TextBox>
                                        <asp:TextBox ID="txtItem_IDs" runat="server"></asp:TextBox>
                                        <asp:TextBox ID="txtSerial_No" runat="server"></asp:TextBox>
                                        <asp:TextBox ID="txtDescription" runat="server"></asp:TextBox>
                                        <asp:TextBox ID="txthdnApprovalSequence" runat="server" Style="display: none;"></asp:TextBox>
                                        <asp:TextBox ID="txtApprovals" runat="server" Style="display: none;"></asp:TextBox>
                                    </div>

                                    <asp:UpdatePanel ID="Ajaxpanel1" runat="server">
                                        <ContentTemplate>
                                            <asp:LinkButton ID="lbtnRef" runat="server" Visible="false">Print </asp:LinkButton>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:HiddenField ID="hdnRoutingID" runat="server"></asp:HiddenField>

                                    <!-- Error/Message Display -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                        </div>
                                    </div>

                                    <!-- Bootstrap Grid Layout -->
                                    <div class="hashoo-form-section">
                                        <!-- Row 1: Receipt ID & Receipt Date -->
                                        <div class="row mb-4">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Receipt ID</label>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" ReadOnly="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                    <asp:Label ID="lblReceiptID" runat="server" CssClass="hashoo-form-control-static"></asp:Label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblReceiptDate" runat="server" Text="Receipt Date"></asp:Label>
                                                        <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="updReceiptDate" runat="server">
                                                        <ContentTemplate>
                                                            <asp:HiddenField ID="hdnReceiptDate" runat="server" Value="" />
                                                            <asp:HiddenField ID="hdnReceiptTime" runat="server" Value="" />

                                                            <div class="row">
                                                                <div class="col-md-8">
                                                                    <div class="input-group">
                                                                        <asp:TextBox ID="txtReceivingDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="hashoo-form-control"></asp:TextBox>
                                                                        <asp:Image ID="imgReceivingDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" CssClass="calendar-icon" Width="20" Height="20" />
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:TextBox ID="txtReceiptTime" SkinID="small-textbox" runat="server" CssClass="hashoo-form-control" meta:resourcekey="txtTimeFromResource1" ValidationGroup="vgrpUpdateTask"></asp:TextBox>
                                                                    <ajaxToolkit:MaskedEditExtender ID="TimeEditExtender" TargetControlID="txtReceiptTime" Mask="99:99" MaskType="Time" AcceptAMPM="true" CultureAMPMPlaceholder="" CultureName="en-us" MessageValidatorTip="true" runat="server">
                                                                    </ajaxToolkit:MaskedEditExtender>
                                                                </div>
                                                            </div>

                                                            <ajaxToolkit:CalendarExtender ID="ceReceivingDate" CssClass="MyCalendar" runat="server"
                                                                TargetControlID="txtReceivingDate" Format="dd/MM/yyyy" PopupButtonID="imgReceivingDate">
                                                            </ajaxToolkit:CalendarExtender>

                                                            <asp:RegularExpressionValidator ID="revReceiveDate" runat="server" CssClass="error"
                                                                ErrorMessage="Receipt date is required as dd/mm/yyyy." Display="Dynamic" ControlToValidate="txtReceivingDate"
                                                                EnableClientScript="true" ValidationGroup="Save" Enabled="true" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$"></asp:RegularExpressionValidator>

                                                            <asp:RequiredFieldValidator ID="rfvReceiveDate" runat="server" CssClass="error" ErrorMessage="Receipt Date is required."
                                                                Display="Dynamic" ControlToValidate="txtReceivingDate" EnableClientScript="true" ValidationGroup="Save" Enabled="true"></asp:RequiredFieldValidator>


                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>

                                                </div>
                                            </div>


                                        </div>

                                        <!-- Row 2: Property & Receipt Type -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Property</label>
                                                    <asp:Label ID="lblProperty" runat="server" CssClass="hashoo-form-control-static"></asp:Label>
                                                    <div style="display: none">
                                                        <asp:Label ID="lblPropertyID" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Receipt Type <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlDocumentID" runat="server" Enabled="false" AutoPostBack="True" CssClass="hashoo-form-control" OnSelectedIndexChanged="ddlDocumentID_SelectedIndexChanged">
                                                            </asp:DropDownList>
                                                            <asp:RequiredFieldValidator ID="rfvDocumentID" runat="server" CssClass="error" ErrorMessage="Document is required!"
                                                                Display="Dynamic" EnableClientScript="true" ControlToValidate="ddlDocumentID" ValidationGroup="Save" Enabled="true"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 3: Origin Type & Origin -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Origin Type</label>
                                                    <asp:DropDownList ID="ddlOriginTypeID" Visible="true" Enabled="false" runat="server" AutoPostBack="True" CssClass="hashoo-form-control">
                                                    </asp:DropDownList>
                                                    <asp:RequiredFieldValidator ID="rfvOriginTypeID" Visible="false" ValidationGroup="Save" InitialValue="0" runat="server" CssClass="error"
                                                        ErrorMessage="Origin Type is required." Display="Dynamic" ControlToValidate="ddlOriginTypeID"
                                                        EnableClientScript="true" Enabled="true"></asp:RequiredFieldValidator>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Origin <span class="error">*</span></label>
                                                    <asp:HiddenField ID="hdnOriginID" runat="server" />
                                                    <asp:TextBox ID="txtOriginID" runat="server" AutoPostBack="true" CssClass="hashoo-form-control" OnTextChanged="txtOriginID_TextChanged" MaxLength="50" TabIndex="10"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvOriginID" runat="server" ControlToValidate="txtOriginID"
                                                        ErrorMessage="Origin is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save" Enabled="true">
                                                    </asp:RequiredFieldValidator>
                                                    <asp:AutoCompleteExtender ID="aceOriginID" runat="server" ServiceMethod="GetOriginList"
                                                        TargetControlID="txtOriginID" CompletionListElementID="Div" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedValue">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="Div"></div>
                                                    <asp:Label ID="lblEmpDepartment" runat="server" Visible="false"></asp:Label>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 4: Store & Delivery Challan No -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblStore" runat="server" Text="Store"></asp:Label>
                                                        <span id="store" runat="server" class="error">*</span></label>
                                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlWarehouseID" AutoPostBack="true" Visible="true" OnSelectedIndexChanged="ddlWarehouseID_SelectedIndexChanged" runat="server" CssClass="hashoo-form-control">
                                                            </asp:DropDownList>
                                                            <asp:RequiredFieldValidator ID="rfvWarehouseID" Visible="true" InitialValue="-1" ValidationGroup="Save" runat="server" CssClass="error" ErrorMessage="Store is required."
                                                                Display="Dynamic" ControlToValidate="ddlWarehouseID" EnableClientScript="true" Enabled="true"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                            <div class="col-md-6" id="tdtxtDeliveryChallan" runat="server">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label" id="tdlblDeliveryChallan" runat="server">
                                                        <asp:Label ID="lblDelivery" runat="server" Text="Delivery Challan No."></asp:Label>
                                                        <span id="dcnumber" runat="server" class="error">*</span></label>
                                                    <asp:TextBox ID="txtdeliverychallan" placeholder="Min. 03 and Max. 20 characters." runat="server" MaxLength="20" CssClass="hashoo-form-control"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvDeliveryChallan" ValidationGroup="Save" runat="server" CssClass="error" ErrorMessage="Delivery Challan No. is required."
                                                        Display="Dynamic" EnableClientScript="true" ControlToValidate="txtdeliverychallan" Enabled="true"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator Display="Dynamic" EnableClientScript="true" ControlToValidate="txtdeliverychallan" ID="RegularExpressionValidator3" ValidationExpression="^[\s\S]{03,20}$" runat="server" ErrorMessage="Min. 03 and Max. 20 characters required." ValidationGroup="Save" Enabled="true"></asp:RegularExpressionValidator>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 5: Issue Note (conditional) -->
                                        <div class="row mb-3" id="tdtxtIssueNote" runat="server">
                                            <div class="col-md-6" id="tdlblIssueNoteID" runat="server">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblIssueNoteID" Visible="false" runat="server" Text="Issue Note ID"></asp:Label>
                                                        <span id="spnIssueNoteID" runat="server" class="error"></span>
                                                    </label>
                                                    <asp:HiddenField ID="hdnIssueNote" runat="server" />
                                                    <asp:TextBox ID="txtIssueNote" Visible="false" AutoPostBack="true" OnTextChanged="txtIssueNote_TextChanged" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvtxtIssueNote" Enabled="false" runat="server" CssClass="error" ErrorMessage="Issue Note is required."
                                                        Display="Dynamic" EnableClientScript="true" ControlToValidate="txtIssueNote" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                                    <asp:AutoCompleteExtender ID="aceIssueNote" runat="server" ServiceMethod="GetIssueNoteList"
                                                        TargetControlID="txtIssueNote" CompletionListElementID="DivIssueNote" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssueNote">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="DivIssueNote"></div>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 6: Invoice No & Invoice Date -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblInvoiceNo" runat="server" Text="Invoice No."></asp:Label></label>
                                                    <asp:TextBox ID="txtInvoiceNo" runat="server" MaxLength="50" CssClass="hashoo-form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblInvoiceDate" runat="server" Text="Invoice Date"></asp:Label>
                                                        <span id="spanInvoiceDate" runat="server" class="error">*</span></label>
                                                    <div class="input-group">
                                                        <asp:TextBox ID="txtInVoiceDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="hashoo-form-control"></asp:TextBox>
                                                        <asp:Image ID="imgInvoiceDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" CssClass="calendar-icon" Width="20" Height="20" />
                                                    </div>
                                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server"
                                                        TargetControlID="txtInVoiceDate" Format="dd/MM/yyyy" PopupButtonID="imgInvoiceDate">
                                                    </ajaxToolkit:CalendarExtender>
                                                    <asp:RequiredFieldValidator ID="rfvInvoiceDate" ValidationGroup="Save" runat="server" CssClass="error" ErrorMessage="Invoice Date is required."
                                                        Display="Dynamic" EnableClientScript="true" ControlToValidate="txtInVoiceDate" Enabled="true"></asp:RequiredFieldValidator>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 7: RFQ No & Required for Department -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblImporRef" runat="server" Text="RFQ No."></asp:Label></label>
                                                    <asp:TextBox ID="txtIssueRef" runat="server" MaxLength="20" CssClass="hashoo-form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblRequiredForDepartment" runat="server" Text="Required for Department"></asp:Label></label>
                                                    <asp:HiddenField ID="hdnDepartmentID" runat="server" />
                                                    <asp:TextBox ID="txtDepartment" runat="server" AutoPostBack="true" Enabled="false" MaxLength="50" TabIndex="10" CssClass="hashoo-form-control"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="acedepartment" runat="server" ServiceMethod="GetDepartmentList"
                                                        TargetControlID="txtDepartment" CompletionListElementID="Div3" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedDeptCode">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="Div3"></div>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 8: Status & Closed (conditional) -->
                                        <div class="row mb-3" style="display: none;">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblStatusCaption" runat="server" Visible="false" Text="Status"></asp:Label></label>
                                                    <asp:Label ID="lblStatus" runat="server" Visible="false" CssClass="hashoo-form-control-static"></asp:Label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <asp:Label ID="isClosed" runat="server" Text="Closed" Visible="false"></asp:Label>
                                                    <asp:CheckBox ID="chkIsClosed" runat="server" Enabled="false" Visible="false"></asp:CheckBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="btnAddItem" EventName="Click" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>
            <!-- End Main Form Card -->

            <!-- Search Article & PO Detail Section (Merged) -->
            <div class="row mb-3" id="Purchasing" runat="server">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="background-color: #3f51b5; color: white; padding: 12px 20px; border-radius: 4px 4px 0 0;">
                            <h5 class="mb-0" style="font-size: 16px; font-weight: 600; color: white;">PO Details</h5>
                        </div>
                        <div class="hashoo-card-body">
                            <!-- Search Article -->
                            <div class="row mb-4">
                                <div class="col-12">
                                    <asp:HiddenField ID="hdnItemSearch" runat="server" />
                                    <div style="display: flex; justify-content: center; align-items: center; gap: 10px;">
                                        <asp:TextBox ID="txtItemSearch" placeholder="Search by Article Name" runat="server" CssClass="hashoo-form-control" Style="width: 400px;"></asp:TextBox>
                                        <asp:Button ID="btnSearchItem" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Search PO" OnClick="btnSearchItem_Click" EnableViewState="false" />
                                    </div>
                                    <asp:AutoCompleteExtender ID="aceItemSearch" runat="server" ServiceMethod="GetItemName"
                                        TargetControlID="txtItemSearch" CompletionListElementID="DivItemSearch" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemCode">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivItemSearch"></div>
                                </div>
                            </div>

                            <!-- PO Detail Grid -->
                            <div style="border-top: 1px solid #dee2e6; padding-top: 15px;">
                                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                    <ContentTemplate>
                                        <div style="display: none;">
                                            <ajaxToolkit:CollapsiblePanelExtender ID="CollapsiblePanelExtender1" runat="server"
                                                CollapseControlID="pnlCollapsible_SourceDetail" ExpandControlID="pnlCollapsible_SourceDetail"
                                                TargetControlID="pnlSourceDetail" ImageControlID="ImgSourceDetail" Enabled="true"
                                                ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                                Collapsed="false" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                            </ajaxToolkit:CollapsiblePanelExtender>
                                        </div>
                                        <asp:Panel ID="pnlCollapsible_SourceDetail" runat="server" CssClass="collapsible-header" Visible="false">
                                            <p class="p" style="cursor: pointer;">
                                                <asp:Image ID="ImgSourceDetail" runat="server" ImageAlign="AbsMiddle" />
                                                <span style="position: relative; left: 5px;">PO Detail</span>
                                                <p style="border-bottom: 1px dashed #CCCCCC; margin: 0 auto; position: relative; top: -12px; width: 99%;" />
                                            </p>
                                        </asp:Panel>
                                        <asp:Panel ID="pnlSourceDetail" runat="server">
                                            <div class="hashoo-table-wrapper" style="margin-bottom: 10px; max-height: 180px; overflow-y: auto;">
                                                <asp:GridView ID="gvReceiptSourceDetail" runat="server" ShowFooter="True" AutoGenerateColumns="false"
                                                    AutoGenerateSelectButton="false" DataKeyNames="Transaction_ID" AllowPaging="false"
                                                    CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;"
                                                    SkinID="WithOutPaging">
                                                    <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                    <Columns>
                                                        <asp:TemplateField HeaderText="Select">
                                                            <ItemTemplate>
                                                                <asp:RadioButton ID="chkselect" runat="server" onclick="CheckOtherIsCheckedByGVID(this);" Checked='<%# Eval("Checked")%>'></asp:RadioButton>
                                                                <div style="display: none;">
                                                                    <table>
                                                                        <asp:Label ID="ID" Text='<%# Eval("Purchase_Order_ID")%>' runat="server"></asp:Label>
                                                                        <asp:Label ID="lblBranch_ID" Text='<%# Eval("Branch_ID")%>' runat="server"></asp:Label>
                                                                    </table>
                                                                </div>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="PO ID">
                                                            <ItemTemplate>
                                                                <a href='<%# "../../Procurement/Transaction/PurchaseOrderBS.aspx?OperationMode=Edit&SentTo="+ User.Identity.Name +"&POID=" + DataBinder.Eval(Container.DataItem,"Purchase_Order_ID").ToString %>'
                                                                    target="_blank">
                                                                    <%# DataBinder.Eval(Container.DataItem, "Transaction_ID").ToString%>
                                                                </a>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Department">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("Department_Name")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Delivery Deadline">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("Delivery_Date")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Property">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("Branch_Name")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Over Group">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("Category")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Subject">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("PO_Subject")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </div>
                                            <div class="text-center mt-3">
                                                <asp:UpdatePanel ID="UpdatePanel20" runat="server">
                                                    <ContentTemplate>
                                                        <asp:Button ID="btnLoadItems" runat="server" Width="100px" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item" Visible="false"></asp:Button>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </asp:Panel>
                                    </ContentTemplate>
                                </asp:UpdatePanel>

                                <!-- Load Item Section -->
                                <div class="text-center mt-3">
                                    <asp:DropDownList ID="ddlSourceType" runat="server" CssClass="hashoo-form-control d-inline-block me-2" Style="width: auto!important;">
                                        <asp:ListItem>PO</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:Button ID="btnAddItem" AccessKey="I" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Load Item" OnClientClick="return validateHeaderFields();"></asp:Button>
                                    <asp:Label ID="lblAddItem" runat="server" CssClass="hashoo-form-label" Style="margin-left: 10px;"></asp:Label>
                                </div>
                            </div>
                            <!-- Close border-top div -->
                        </div>
                    </div>
                </div>
            </div>

            <!-- Store Return Section (conditional) -->
            <div class="row mb-3" id="StoreReturn" runat="server" visible="false">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <div class="row mb-3">
                                <div class="col-12 text-center">
                                    <asp:HiddenField ID="hdnStoreReturnItem" runat="server" />
                                    <asp:HiddenField ID="hdnStockItem" runat="server" />
                                    <asp:HiddenField ID="hdnSerialized" runat="server" />
                                    <label class="hashoo-form-label me-2">Search Article</label>
                                    <asp:TextBox ID="txtSearchArticle" placeholder="Search by Article Name" OnTextChanged="txtSearchArticle_TextChanged" AutoPostBack="true" runat="server" Width="400px" CssClass="hashoo-form-control d-inline-block" Style="width: 400px!important;"></asp:TextBox>
                                    <asp:Button ID="btnAddItem_StoreReturn" runat="server" CssClass="hashoo-btn hashoo-btn-primary ms-2" Text="Add Item" OnClick="btnAddItem_StoreReturn_Click" EnableViewState="false" />
                                    <asp:AutoCompleteExtender ID="aceStoreReturnItemSearch" runat="server" ServiceMethod="GetStoreReturnItemName"
                                        TargetControlID="txtSearchArticle" CompletionListElementID="DivItemStoreReturnSearch" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedStoreReturnItemCode">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivItemStoreReturnSearch"></div>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-12 text-center">
                                    <asp:Label ID="lblStockQty" runat="server" Text="Issued Qty " CssClass="me-2"></asp:Label>
                                    <asp:Label ID="lblnQty" Visible="true" runat="server" Font-Bold="true" Width="75px" CssClass="me-3"></asp:Label>
                                    <asp:Label ID="lblPending" runat="server" Text="Pending Qty " CssClass="me-2"></asp:Label>
                                    <asp:Label ID="lblPendingQty" Font-Bold="true" runat="server"></asp:Label>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12 text-center">
                                    <asp:Label ID="lbltranfQty" Text="Return Qty" runat="server" CssClass="me-2"></asp:Label>
                                    <span id="spntxtTransferQty" runat="server" class="error">*</span>
                                    <asp:TextBox ID="txtTransfertqty" Width="100px" Text="0.00" SkinID="text-small" runat="server" CssClass="hashoo-form-control d-inline-block me-2" Style="width: 100px!important;"></asp:TextBox>
                                    <asp:FilteredTextBoxExtender ID="fteTransfertqty" runat="server" TargetControlID="txtTransfertqty"
                                        FilterType="Custom" ValidChars=".0123456789" />
                                    <asp:Label ID="lbl_UnitPrice" Text="Unit Price" runat="server" CssClass="me-2"></asp:Label>
                                    <asp:Label ID="lbl_txtUnitPrice" Text="0.00" Font-Bold="true" runat="server" CssClass="me-2"></asp:Label>
                                    <asp:Label ID="lblMeasurementType" Visible="false" runat="server" Text="UoM " CssClass="me-2"></asp:Label>
                                    <asp:Label ID="lblUoM" Visible="true" runat="server" Font-Bold="true" Width="100px"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Item/Article Detail Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="background-color: #3f51b5; color: white; padding: 12px 20px; border-radius: 4px 4px 0 0;">
                            <h5 class="mb-0" style="font-size: 16px; font-weight: 600; color: white;">Item/Article Detail</h5>
                        </div>
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                <ContentTemplate>
                                    <div style="display: none;">
                                        <ajaxToolkit:CollapsiblePanelExtender ID="cpeReceiptDetail" runat="server"
                                            CollapseControlID="pnlCollapsible_ReceiptDetail" ExpandControlID="pnlCollapsible_ReceiptDetail"
                                            TargetControlID="pnlReceiptDetail" ImageControlID="ImgRceiptDetail" Enabled="true"
                                            ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                            Collapsed="false" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                        </ajaxToolkit:CollapsiblePanelExtender>
                                    </div>
                                    <asp:Panel ID="pnlCollapsible_ReceiptDetail" runat="server" CssClass="collapsible-header" Visible="false">
                                        <p class="p" style="cursor: pointer;">
                                            <asp:Image ID="ImgRceiptDetail" runat="server" ImageAlign="AbsMiddle" />
                                            <span style="position: relative; left: 5px;">Item/Article</span>
                                            <p style="border-bottom: 1px dashed #CCCCCC; margin: 0 auto; position: relative; top: -12px;" />
                                        </p>
                                    </asp:Panel>

                                    <asp:Panel ID="pnlReceiptDetail" runat="server" CssClass="tbl-content-cms">
                                        <asp:Label ID="lblErrorReceiptDetail" runat="server" Style="color: Red;"></asp:Label>
                                        <div class="hashoo-table-wrapper" style="margin-bottom: 10px; max-height: 648px; overflow-y: auto; overflow-x: auto;">
                                            <asp:DataGrid ID="dgReceiptDetail" runat="server" PageSize="25" OnItemDataBound="dgReceiptDetail_ItemDataBound" AutoGenerateColumns="False"
                                                DataKeyField="UniqueID">
                                                <Columns>
                                                    <asp:EditCommandColumn UpdateText="Update" CancelText="Cancel" EditText="Edit" Visible="false">
                                                        <ItemStyle Width="30px"></ItemStyle>
                                                    </asp:EditCommandColumn>
                                                    <asp:TemplateColumn>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnDel" Text="Delete" runat="server" CommandName="Delete" Visible="false"></asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="S.No.">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("SNo")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="PO ID">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPOTransaction_ID" runat="server" Text='<%# Container.DataItem("i_PO_Transaction_ID")%>'></asp:Label>
                                                            <%--<%#Container.DataItem("i_PO_Transaction_ID")%>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Over Group ">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCategory_Name" runat="server" Text='<%# Container.DataItem("Category_Name")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="PO_Item_Detail_ID" Visible="false">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPO_Item_Detail_ID" runat="server" Text='<%# Container.DataItem("iPO_Item_Detail_ID")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="PO_Transaction_ID" Visible="false">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPO_Transaction_ID" runat="server" Text='<%# Container.DataItem("i_PO_Transaction_ID")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Item ID">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblItem_ID" runat="server" Text='<%# Container.DataItem("Item_ID")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="Item/Article Name">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblItem_Name" runat="server" Text='<%# Container.DataItem("Item_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtItem" Visible="false" runat="server" OnTextChanged="txtitem_TextChanged" AutoPostBack="true"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                                                TargetControlID="txtItem" CompletionInterval="0" EnableCaching="True" MinimumPrefixLength="1"
                                                                CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30" UseContextKey="True">
                                                            </asp:AutoCompleteExtender>
                                                            <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />

                                                            <asp:RequiredFieldValidator ID="rfvItem" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtItem" ErrorMessage="Item is required!" EnableViewState="False" Display="None"
                                                                Enabled="False"></asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Stock Item">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblStockItem" runat="server" Text='<%# Container.DataItem("Stock_Item")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Description" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol">
                                                        <ItemTemplate>
                                                            <%#  Container.DataItem("Description") %>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Add_Description" Visible="false" MaxLength="500" runat="server"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="Edit_Description" MaxLength="500" runat="server"
                                                                Text='<%# Container.DataItem("Description")%>'></asp:TextBox>
                                                        </EditItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Serial No.">
                                                        <ItemTemplate>

                                                            <asp:TextBox ID="txtSerialNo" runat="server" Width="120px" Text='<%# Container.DataItem("Serial_No")%>'></asp:TextBox>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Add_SerialNo" Visible="false" runat="server" Width="120px"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="Edit_SerialNo" Width="120px" MaxLength="30" Text='<%# Container.DataItem("Serial_No") %>'
                                                                runat="server">
                                                            </asp:TextBox>
                                                        </EditItemTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="Ordered Qty">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblOrdered_Quantity" runat="server" Text='<%# Container.DataItem("Ordered_Quantity")%>'></asp:Label>

                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="Balance Qty">
                                                        <ItemTemplate>

                                                            <asp:Label ID="lblBalance_Quantity" runat="server" Text='<%# String.Format("{0:N2}", Container.DataItem("POBalanceQty"))%>'></asp:Label>

                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Balance_Qty" Visible="false" runat="server"></asp:TextBox>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Received Qty">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtReceived_Qty" SkinID="small-textboxNumeric" runat="server" Width="60px" Text='<%# String.Format("{0:N2}", Container.DataItem("iReceived_Qty"))%>'></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="revtxtReceived_Qty" runat="server" CssClass="error" Display="None" EnableClientScript="False" ValidationGroup="Save" ErrorMessage="Quantity can't have more than 2 decimal places"
                                                                ControlToValidate="txtReceived_Qty" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>
                                                            <asp:FilteredTextBoxExtender ID="ftetxtReceived_Qty" runat="server" TargetControlID="txtReceived_Qty"
                                                                FilterType="Numbers,custom" ValidChars=".0123456789" />
                                                            <asp:RequiredFieldValidator ID="rfvtxtReceived_Qty" ValidationGroup="Save" runat="server" CssClass="error" ErrorMessage="Received Quantity is required!"
                                                                Display="None" EnableClientScript="False" ControlToValidate="txtReceived_Qty"></asp:RequiredFieldValidator>
                                                            <%--<asp:FilteredTextBoxExtender ID="ftetxtReceived_Qty" runat="server" TargetControlID="txtReceived_Qty"
													FilterType="Numbers,custom" ValidChars=".0123456789">
												</asp:FilteredTextBoxExtender>--%>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Add_Received_Qty" Visible="false" SkinID="small-textboxNumeric" runat="server" Width="60px"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="fteAdd_Received_Qty" runat="server" TargetControlID="Add_Received_Qty"
                                                                FilterType="Numbers">
                                                            </asp:FilteredTextBoxExtender>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Tolerance Qty">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txttoleranceqty" runat="server" SkinID="small-textboxNumeric" Width="50px" Text='<%# String.Format("{0:N2}", Container.DataItem("Tolerance_Qty"))%>'></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="revtoleranceqty" runat="server" CssClass="error" Display="None" EnableClientScript="False" ValidationGroup="Save" ErrorMessage="Tolerance quantity can't have more than 2 decimal places"
                                                                ControlToValidate="txttoleranceqty" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>
                                                            <asp:FilteredTextBoxExtender ID="ftetoleranceqty" runat="server" TargetControlID="txttoleranceqty"
                                                                FilterType="Numbers,custom" ValidChars=".0123456789" />
                                                            <%--<asp:FilteredTextBoxExtender ID="ftetoleranceqty" runat="server" TargetControlID="txttoleranceqty"
													FilterType="Numbers,custom" ValidChars=".0123456789">
												</asp:FilteredTextBoxExtender>--%>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txttoleranceqty" Visible="false" runat="server" SkinID="small-textboxNumeric" Width="50px"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftetoleranceqty" runat="server" TargetControlID="txttoleranceqty"
                                                                FilterType="Numbers">
                                                            </asp:FilteredTextBoxExtender>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Rejected Qty">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtRejected_Qty" SkinID="small-textboxNumeric" runat="server" Width="50px" Text='<%# String.Format("{0:N2}", Container.DataItem("Rejected_Qty"))%>'></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="revRejected_Qty" runat="server" CssClass="error" Display="None" EnableClientScript="False" ValidationGroup="Save" ErrorMessage="Rejected Quantity can't have more than 2 decimal places"
                                                                ControlToValidate="txtRejected_Qty" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>
                                                            <asp:FilteredTextBoxExtender ID="ftetxtRejected_Qty" runat="server" TargetControlID="txtRejected_Qty"
                                                                FilterType="Numbers,custom" ValidChars=".0123456789" />
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Add_Rejected_Qty" Visible="false" SkinID="small-textboxNumeric" runat="server" Width="50px"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="fteAdd_Rejected_Qty" runat="server" TargetControlID="Add_Rejected_Qty"
                                                                FilterType="Numbers">
                                                            </asp:FilteredTextBoxExtender>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>
                                                    <asp:TemplateColumn HeaderText="UoM"><%--Change by Owais--%>
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblUOM" runat="server" Text='<%# Container.DataItem("Measurement_Type")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Unit Price">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="lblUnit_price" runat="server" Width="70px" Enabled="false" SkinID="small-textboxNumeric" Text='<%# String.Format("{0:##,##0.##}",Container.DataItem("Unit_Price"))%> '></asp:TextBox>
                                                            <%--Changes by Owais--%>
                                                            <asp:FilteredTextBoxExtender ID="fteUnit_Price" runat="server" ValidChars="0123456789." TargetControlID="lblUnit_price" FilterMode="ValidChars"></asp:FilteredTextBoxExtender>
                                                            <%--Changes by Owais--%>
                                                        </ItemTemplate>

                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Total Price">
                                                        <ItemTemplate>

                                                            <asp:Label ID="lblTotal_Value" runat="server" Text='<%#String.Format("{0:##,##0.##}", Container.DataItem("Total_Value"))%>'></asp:Label>

                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <%--<asp:TextBox ID="lblUnit_price" runat="server" Enabled="true" SkinID="small-textboxNumeric" Width="70px"></asp:TextBox>--%>
                                                            <asp:Label ID="lblTotal_Value" runat="server" Enabled="false" SkinID="small-textboxNumeric" Width="70px"></asp:Label>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="GST %" Visible="true">

                                                        <ItemTemplate>

                                                            <asp:DropDownList ID="ddlgsttax" runat="server" AppendDataBoundItems="true"
                                                                DataSource='<%#fillddlGst()%>' DataTextField="GstTax" DataValueField="GstTax" SelectedValue='<%# Bind("GstTax")%>'>
                                                                <asp:ListItem Value="0.00" Text="N/A"></asp:ListItem>
                                                            </asp:DropDownList>

                                                        </ItemTemplate>

                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="GST Amount">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txttotalamount" Enabled="false" Text='<%#String.Format("{0:##,##0.##}", Container.DataItem("TotalPer"))%>' runat="server" SkinID="small-textboxNumeric"
                                                                MaxLength="10" Width="80px"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Total Amount (Incl. GST)">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtTaxValue" Enabled="false" Text='<%#String.Format("{0:##,##0.##}", Container.DataItem("TotalTaxValue"))%>' runat="server" SkinID="small-textboxNumeric"
                                                                MaxLength="10" Width="100px"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Remarks">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtRemarks" MaxLength="500" runat="server" Width="200px" Text='<%# Container.DataItem("Remarks")%>'></asp:TextBox>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="Add_Remarks" MaxLength="500" Visible="false" runat="server" Width="200px"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="Edit_Remarks" Width="200px" MaxLength="500" Text='<%# Container.DataItem("Remarks") %>'
                                                                runat="server">
                                                            </asp:TextBox>
                                                        </EditItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Manufacturing Date">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtManufacturingDate" runat="server" SkinID="small-textbox"
                                                                MaxLength="10" Width="100px" Text='<%#String.Format("{0:dd/MM/yyyy}", Container.DataItem("Manufacturing_Date"))%>'></asp:TextBox>
                                                            <asp:Image ID="imgManufacturingDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" />
                                                            <ajaxToolkit:CalendarExtender ID="ceManufacturingDate" CssClass="MyCalendar ah-calendar-fix" runat="server"
                                                                TargetControlID="txtManufacturingDate" Format="dd/MM/yyyy" PopupButtonID="imgManufacturingDate">
                                                            </ajaxToolkit:CalendarExtender>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Expiry Date">
                                                        <ItemTemplate>
                                                            <div style="position: relative">
                                                                <asp:TextBox ID="txtExpiryDate" runat="server" SkinID="small-textbox"
                                                                    MaxLength="10" Width="100px" Text='<%#String.Format("{0:dd/MM/yyyy}", Container.DataItem("Expiry_Date"))%>'></asp:TextBox>
                                                                <asp:Image ID="imgExpiryDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" />
                                                                <ajaxToolkit:CalendarExtender ID="ceExpiryDate" CssClass="MyCalendar" runat="server"
                                                                    TargetControlID="txtExpiryDate" Format="dd/MM/yyyy" PopupButtonID="imgExpiryDate">
                                                                </ajaxToolkit:CalendarExtender>
                                                            </div>
                                                        </ItemTemplate>

                                                    </asp:TemplateColumn>

                                                    <asp:TemplateColumn HeaderText="Warranty Period">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtWarrantyperiod" runat="server" CssClass="textBoxRightSmall1" SkinID="small-textboxNumeric" Width="50px" Text='<%# Container.DataItem("Warranty_Period")%>'></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="fteWarrantyperiod" runat="server" TargetControlID="txtWarrantyperiod"
                                                                FilterType="Numbers">
                                                            </asp:FilteredTextBoxExtender>
                                                            <%--Changes by Owais--%>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtWarrantyperiod" Visible="false" runat="server" CssClass="textBoxRightSmall1" SkinID="small-textboxNumeric" Width="50px"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="fteWarrantyperiod" runat="server" TargetControlID="txtWarrantyperiod"
                                                                FilterType="Numbers">
                                                            </asp:FilteredTextBoxExtender>
                                                            <%--Changes by Owais--%>
                                                        </FooterTemplate>
                                                    </asp:TemplateColumn>
                                                    <%--<asp:TemplateColumn HeaderText="Is Serialized">--%>
                                                    <asp:TemplateColumn HeaderText="Serialized"><%--Change by Owais--%>
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblIsSerialized" runat="server" Text='<%# Container.DataItem("Is_Serialized")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateColumn>
                                                </Columns>
                                            </asp:DataGrid>
                                        </div>
                                        <asp:UpdatePanel ID="UpdatePanel33" runat="server">
                                            <ContentTemplate>
                                                <div class="text-center" style="margin-top: 15px; margin-bottom: 15px;">
                                                    <asp:UpdatePanel ID="UpdatePanel3171" runat="server">
                                                        <ContentTemplate>
                                                            <asp:Button ID="btnCalculateTotalPrice" runat="server" CssClass="hashoo-btn hashoo-btn-primary" OnClick="btnCalculateTotalPrice_Click"
                                                                Text="Calculate Total Price" />
                                                            <asp:HiddenField ID="hdnBudgeted_Value" runat="server" />
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </asp:Panel>

                                </ContentTemplate>
                            </asp:UpdatePanel>

                            <asp:TabContainer ID="TabReceipt" runat="server" ActiveTabIndex="1" Width="100%"
                                CssClass="Tab" ScrollBars="None">
                                <asp:TabPanel runat="server" HeaderText="PO Detail" ID="tabPanelPO" Visible="false">
                                    <ContentTemplate>
                                        <asp:ListView ID="lvReceiptTemplate" runat="server">
                                            <LayoutTemplate>
                                                <table id="Table2" runat="server" border="0" width="100%">
                                                    <tr id="Tr1" runat="server">
                                                        <td id="Td1" runat="server">
                                                            <table id="itemPlaceholderContainer" runat="server" style="width: 100%;" cellspacing="0">
                                                                <tr id="Tr2" runat="server" class="Header-Class">
                                                                    <th></th>
                                                                    <th>S.No.
                                                                    </th>
                                                                    <th>Item ID
                                                                    </th>
                                                                    <th style="width: 150px">Item Name
                                                                    </th>
                                                                    <th style="width: 150px">Description
                                                                    </th>
                                                                    <th>Serial No.
                                                                    </th>
                                                                    <th>Ord Qty
                                                                    </th>
                                                                    <th>Unit Price
                                                                    </th>
                                                                    <th>Tot Rec
                                                                    </th>
                                                                    <th>Rec Qty
                                                                    </th>

                                                                </tr>
                                                                <tr id="itemPlaceholder" runat="server">
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </LayoutTemplate>
                                            <ItemTemplate>
                                                <tr class='<%# iif(Container.DataItemIndex Mod 2=0,"Row-Class","Alternet-Row-Class") %>'>
                                                    <td>
                                                        <asp:Button ID="btnAdd" runat="server" CommandName="AddItem" Text="Add" CommandArgument='<%# eval("Item_ID")  +","+ eval("Transaction_ID") %>'
                                                            ValidationGroup="receipttemplate" />
                                                        <asp:HiddenField ID="hdnFEDRate" runat="server" Value='<%# eval("FED_Rate") %>' />
                                                        <asp:HiddenField ID="hdnTaxRate" runat="server" Value='<%# eval("Tax_Rate") %>' />
                                                        <asp:HiddenField ID="hdnUnitPrice" runat="server" Value='<%# eval("Unit_Price") %>' />
                                                        <asp:HiddenField ID="hdnItem_ID" runat="server" Value='<%# eval("Item_ID") %>' />
                                                    </td>
                                                    <td>
                                                        <%#Eval("SNo")%>
                                                    </td>
                                                    <td>
                                                        <%#Eval("Item_ID")%>
                                                    </td>
                                                    <td>
                                                        <%#Eval("Name")%>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtDesc" runat="server" MaxLength="500" Text='<%# eval("Item_Description") %>'></asp:TextBox>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtSerialNo" MaxLength="50" runat="server" Text=""></asp:TextBox>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblOrderedQuantity" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Ordered_Quantity"))%>'></asp:Label>
                                                    </td>

                                                    <td>
                                                        <asp:Label ID="lblUnitPrice" runat="server" Text='<%# String.Format("{0:##,##0.##}",Eval("Unit_Price"))%>'></asp:Label>
                                                    </td>

                                                    <td>
                                                        <asp:Label ID="lblReceiveCount" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Receive_Count"))%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtReceiveQuantity" SkinID="small-textboxNumeric" Width="50px" MaxLength="10"
                                                            runat="server" Text="0"></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="fteRecQuantity" runat="server" TargetControlID="txtReceiveQuantity"
                                                            FilterType="Custom" ValidChars=".0123456789" />
                                                        <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" ControlToValidate="txtReceiveQuantity"
                                                            ErrorMessage="Quantity is required!" Text="" Display="None" ValidationGroup="receipttemplate"></asp:RequiredFieldValidator>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Transaction_ID" Visible="false" runat="server" Text='<%# Eval("Transaction_ID")%>'></asp:Label>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:ListView>
                                    </ContentTemplate>
                                </asp:TabPanel>
                                <asp:TabPanel runat="server" Visible="False" HeaderText="Costing" ID="tabPanelFinancialSummary">
                                    <ContentTemplate>

                                        <asp:ListView ID="lvFinancialSummary" Visible="False" runat="server" DataKeyNames="ID">
                                            <LayoutTemplate>
                                                <table id="Table2" runat="server" border="0" width="100%">
                                                    <tr id="Tr1" runat="server">
                                                        <td id="Td1" runat="server">
                                                            <table id="itemPlaceholderContainer" runat="server" class="tablestyle" cellspacing="0"
                                                                width="100%">
                                                                <tr id="Tr2" runat="server" class="Header-Class">
                                                                    <th style="width: 60px">Item ID
                                                                    </th>
                                                                    <th style="width: 200px">Item Name
                                                                    </th>
                                                                    <th style="width: 120px">Description
                                                                    </th>
                                                                    <th>Rec Qty
                                                                    </th>
                                                                    <th>Unit Price
                                                                    </th>
                                                                    <th>Total Value
                                                                    </th>
                                                                    <th>GST %
                                                                    </th>
                                                                    <th>FED %
                                                                    </th>
                                                                    <th>Handling Charges
                                                                    </th>
                                                                </tr>
                                                                <tr id="itemPlaceholder" runat="server">
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center">
                                                            <asp:Button ID="btnAdd" runat="server" CommandName="AddItem" Text="Update" />
                                                        </td>
                                                    </tr>
                                                </table>
                                            </LayoutTemplate>
                                            <ItemTemplate>
                                                <tr class='<%# iif(Container.DataItemIndex Mod 2=0,"Row-Class","Alternet-Row-Class") %>'>
                                                    <td>
                                                        <%#Eval("Item_ID")%>
                                                    </td>
                                                    <td>
                                                        <%#Eval("Name")%>
                                                    </td>
                                                    <td>
                                                        <%#Eval("Description")%>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblReceiveQuantity" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Receive_Quantity"))%>'></asp:Label>
                                                        <asp:Label ID="lblMeasurementType" runat="server" Text='<%# Eval("Measurement_Type")%>'></asp:Label>
                                                    </td>
                                                    </td>
										<td>
                                            <asp:TextBox ID="txtUnitPrice" SkinID="small-textboxNumeric" runat="server" Text='<%# String.Format("{0:##,##0.##}",Eval("Unit_Price"))%>'></asp:TextBox>
                                            <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2txtUnitPrice" runat="server"
                                                TargetControlID="txtUnitPrice" FilterType="Custom" ValidChars=".0123456789" />
                                        </td>
                                                    <td>
                                                        <asp:TextBox ID="txtTotalValue" SkinID="small-textboxNumeric" runat="server" Text='<%# String.Format("{0:#.##}",Eval("Total_Value"))%>'></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender5txtTotalValue" runat="server"
                                                            TargetControlID="txtTotalValue" FilterType="Custom" ValidChars=".0123456789" />
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtTaxRate" SkinID="small-textboxNumeric" runat="server" Text='<%# String.Format("{0:#.##}",Eval("Tax_Rate"))%>'></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtTaxRate"
                                                            FilterType="Custom" ValidChars=".0123456789" />
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFedRate" SkinID="small-textboxNumeric" runat="server" Text='<%# String.Format("{0:#.##}",Eval("Fed_Rate"))%>'></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtFedRate"
                                                            FilterType="Custom" ValidChars=".0123456789" />
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txthandlingCharges" SkinID="small-textboxNumeric" runat="server"
                                                            Text='<%# String.Format("{0:#.##}",Eval("Handling_Charges"))%>'></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txthandlingCharges"
                                                            FilterType="Custom" ValidChars=".0123456789" />
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                            <EmptyItemTemplate>
                                                There is no Item in the Receipt list
                                            </EmptyItemTemplate>
                                        </asp:ListView>
                                    </ContentTemplate>
                                </asp:TabPanel>

                                <asp:TabPanel runat="server" ID="tabExpenseDetail" HeaderText="Other Expenses" Visible="false">
                                    <ContentTemplate>

                                        <center>
								<asp:ListView ID="lvExpenseType" runat="server" Visible="False" InsertItemPosition="LastItem">
									<LayoutTemplate>
										<table id="Table2" runat="server" border="0" width="500px">
											<tr id="Tr1" runat="server">
												<td id="Td1" runat="server">
													<table id="itemPlaceholderContainer" runat="server" class="tablestyle" cellspacing="0"
														width="100%">
														<tr id="Tr2" runat="server" class="Header-Class">
															<th></th>
															<th style="width: 200px">Expense Type
															</th>

															<th>Amount
															</th>
															<th>Remarks
															</th>
														</tr>
														<tr id="itemPlaceholder" runat="server">
														</tr>
													</table>
												</td>
											</tr>
										</table>
									</LayoutTemplate>
									<ItemTemplate>
										<tr class='<%# iif(Container.DataItemIndex Mod 2=0,"Row-Class","Alternet-Row-Class") %>'>
											<td>
												<div style="width: 90px">
													<asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CommandArgument='<%# eval("Receipt_Expense_Detail_ID") %>' />
													<asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CommandArgument='<%# eval("Receipt_Expense_Detail_ID") %>' />
												</div>
											</td>
											<td>
												<%#Eval("Expense_Type_Name")%>
											</td>

											<td>
												<asp:Label ID="lblExpenseAmount" runat="server" Text='<%#String.Format("{0:N2}", Eval("Expense_Amount"))%>'></asp:Label>
											</td>

											<td>
												<asp:Label ID="lblRemarks" runat="server" Text='<%#String.Format("{0:N2}", Eval("Remarks"))%>'></asp:Label>
											</td>
										</tr>
									</ItemTemplate>
									<EditItemTemplate>
										<tr class="selectedrowstyle">
											<td style="width: 200px">
												<asp:Button ID="UpdateButton" runat="server" CommandName="Update" CommandArgument='<%#  Eval("Receipt_Expense_Detail_ID") %>'
													Text="Update" />
												<asp:Button ID="CancelButton" runat="server" CommandName="Cancel" CausesValidation="false"
													Text="Cancel" />
											</td>
											<td>
												<asp:DropDownList SkinID="WithOutJquery" runat="server" ID="ddlExpenseType"
													DataValueField="Expense_Type_ID" DataTextField="Expense_Type_Name" DataSource='<%# fillddlExpenseType()%>'
													SelectedValue='<%# Eval("Expense_Type_ID") %>' />
											</td>

											<td>
												<asp:TextBox ID="txtExpenseAmount" SkinID="small-textboxNumeric" runat="server"
													Text='<%# string.Format("{0:F2}",Eval("Expense_Amount")) %>'></asp:TextBox>
												<asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2txtExpenseAmount" runat="server"
													TargetControlID="txtExpenseAmount" FilterType="Custom" ValidChars=".0123456789" />
											</td>
											<td>
												<asp:TextBox ID="txtRemarksEdit" runat="server"
													Text='<%# Eval("Remarks") %>'></asp:TextBox>
											</td>
										</tr>
									</EditItemTemplate>
									<InsertItemTemplate>
										<tr valign="middle" class="footerstyle">

											<td>
												<asp:DropDownList AppendDataBoundItems="true" SkinID="WithOutJquery"
													OnInit="ddlExpenseType_Init" runat="server" ID="ddlExpenseType" DataValueField="Expense_Type_ID"
													DataTextField="Expense_Type_Name">
													<asp:ListItem Text="-- Select --" Value=""></asp:ListItem>
												</asp:DropDownList>
											</td>

											<td>
												<asp:TextBox ID="txtExpenseAmount" runat="server" SkinID="small-textboxNumeric"
													Text="0.00"></asp:TextBox>
												<asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2txtExpenseAmount" runat="server"
													TargetControlID="txtExpenseAmount" FilterType="Custom" ValidChars=".0123456789" />
											</td>
											<td>
												<asp:TextBox ID="txtRemarks" runat="server" Text=""></asp:TextBox>
											</td>
										</tr>
									</InsertItemTemplate>
								</asp:ListView>
							</center>
                                    </ContentTemplate>
                                </asp:TabPanel>
                            </asp:TabContainer>
                            <br />
                            <asp:UpdatePanel ID="updpnlCompute" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnAvgUnitPrice" AccessKey="A" Visible="false" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Average Price"
                                        align="left"></asp:Button>
                                </ContentTemplate>
                            </asp:UpdatePanel>


                            <div id="trNetAmountdetails" runat="server" visible="false">
                                Total Value:<asp:TextBox ID="txtTotalValue" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="95px" />&nbsp;
							GST Amount:<asp:TextBox ID="txtTotalTax" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="95px" />&nbsp;
							FED Amount:<asp:TextBox ID="txtTotalFed" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="95px" />&nbsp;
							Handling Charges:<asp:TextBox ID="txtTotalHandlingCharges" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="95px" />&nbsp;
							<br />
                                <br />
                                Total Amount:<asp:TextBox ID="txtTotalAmount" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="95px" />&nbsp;
						Advance %:<asp:TextBox ID="txtAdvanceRate" Width="40px" CssClass="textBoxRight" runat="server" Text="0"></asp:TextBox>
                                <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txtAdvanceRate" FilterType="Custom" ValidChars=".1234567890" />

                                Advance:<asp:TextBox ID="txtAdvance" runat="server" Text="0" CssClass="textBoxRight" Width="75px"></asp:TextBox>&nbsp;
						Total Expense:<asp:TextBox ID="txtExpense" runat="server" Text="0" ReadOnly="true" CssClass="textBoxRight" Width="75px"></asp:TextBox>&nbsp;
					
                            </div>
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
                                    <div style="float: left; margin-left: 35px;">
                                        <asp:RadioButton ID="rdbFullQtyReceived" Text="Full Quantity Received"
                                            runat="server" GroupName="A" Enabled="False" Visible="false" />
                                        <asp:RadioButton ID="rdbPartialQtyReceived" Text="Partial Quantity Received"
                                            runat="server" GroupName="A" Enabled="False" Visible="false" />
                                    </div>
                                    <div style="float: right; margin-right: 187px;">
                                        <asp:TextBox ID="txtNetAmount" runat="server" Text="0" Visible="False" ReadOnly="true"
                                            SkinID="small-textboxNumeric"></asp:TextBox>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>

                            <%--                <div id="Div1" runat="server">--%>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Attachment Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="background-color: #3f51b5; color: white; padding: 12px 20px; border-radius: 4px 4px 0 0;">
                            <h5 class="mb-0" style="font-size: 16px; font-weight: 600; color: white;">Attachments</h5>
                        </div>
                        <div class="hashoo-card-body">
                            <asp:CollapsiblePanelExtender ID="cepAttachmentDetail" runat="server"
                                CollapseControlID="pnlCollapsible_AttachmentDetailsHeader"
                                Collapsed="False"
                                CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png" Enabled="True"
                                ExpandControlID="pnlCollapsible_AttachmentDetailsHeader"
                                ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                ImageControlID="AttachmentImg"
                                TargetControlID="pnlCollapsible_AttachmentDetails">
                            </asp:CollapsiblePanelExtender>
                            <asp:Panel ID="pnlCollapsible_AttachmentDetailsHeader" runat="server" Style="display: none">
                                <asp:Image ID="AttachmentImg" runat="server" ImageAlign="AbsMiddle" Style="display: none" />
                            </asp:Panel>
                            <asp:Panel ID="pnlCollapsible_AttachmentDetails" runat="server">
                                <asp:UpdatePanel ID="asdf" runat="server">
                                    <ContentTemplate>
                                        <div class="hashoo-table-wrapper">
                                            <asp:GridView ID="gvAttachmentDetail" runat="server" Width="100%" ShowFooter="True"
                                                DataKeyNames="Receipt_Attachment_Detail_ID" AutoGenerateColumns="False"
                                                CssClass="table table-bordered table-hover mb-0"
                                                HeaderStyle-BackColor="#3f51b5" HeaderStyle-ForeColor="White" HeaderStyle-Font-Bold="true">
                                                <Columns>
                                                    <asp:TemplateField>
                                                        <FooterTemplate>
                                                            <asp:LinkButton ID="btnAttachmentAdd" Text="Add" runat="server" CssClass="hashoo-btn hashoo-btn-sm hashoo-btn-primary" CommandName="Add" ValidationGroup="gvAttachmentDetail"></asp:LinkButton>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnAttachmentDel" runat="server" CssClass="hashoo-btn hashoo-btn-sm hashoo-btn-danger" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="ID">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Receipt_Attachment_Detail_ID")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Attachment Type">
                                                        <FooterTemplate>
                                                            <asp:DropDownList ID="ddlAMRAttachmentTypeAdd" SkinID="WithOutJquery" runat="server" CssClass="hashoo-form-control" DataValueField="AMR_Attachment_Type_ID"
                                                                DataTextField="AMR_Attachment_Type_Name" DataSource='<%#fillddlDCAttachmentType()%>' />
                                                            <asp:RequiredFieldValidator ID="rfvAMRAttachmentTypeAdd" runat="server" EnableViewState="False"
                                                                CssClass="error" EnableClientScript="False" ControlToValidate="ddlAMRAttachmentTypeAdd"
                                                                Display="None" ErrorMessage="Attachment Type is required!" Enabled="False"></asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("AMR_Attachment_Type_Name")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Attachment">
                                                        <FooterTemplate>
                                                            <asp:FileUpload ID="fuAttachmentAdd" runat="server" CssClass="hashoo-form-control" Width="250px" />
                                                            <asp:RequiredFieldValidator ID="rfvAttachmentAdd" runat="server" EnableViewState="False"
                                                                CssClass="error" EnableClientScript="False" ControlToValidate="fuAttachmentAdd"
                                                                Display="None" ErrorMessage="Attachment is required!" Enabled="False"></asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="hlAttachmentView" runat="server" CssClass="hashoo-btn hashoo-btn-sm hashoo-btn-info" CommandArgument='<%# IIf(UserProfileInfo.GetProfile.CompanyID.ToString() = "1", System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "PSL\ReceiptAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString(), System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "HHL\ReceiptAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString())%>' OnClick="hlAttachmentView_Click">View</asp:LinkButton>
                                                            <%--<asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl='<%#"../ReceiptAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment")%>' Target="_blank">View</asp:HyperLink>--%>

                                                            <%--<asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl='<%#"../ReceiptAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment")%>' Target="_blank">View</asp:HyperLink>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField DataField="Attachment" HeaderText="File"></asp:BoundField>
                                                    <asp:TemplateField HeaderText="Attachment Ref No.">
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="txtAttachmentRefNoEdit" runat="server" CssClass="hashoo-form-control" Text='<%# Container.DataItem("Attachment_Ref_No") %>'></asp:TextBox>
                                                        </EditItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtAttachmentRefNoAdd" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Attachment_Ref_No")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="gvAttachmentDetail" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>


            <!-- Approval Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="background-color: #3f51b5; color: white; padding: 12px 20px; border-radius: 4px 4px 0 0;">
                            <h5 class="mb-0" style="font-size: 16px; font-weight: 600; color: white;">Approval</h5>
                        </div>
                        <div class="hashoo-card-body">
                            <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_Signatories"
                                ExpandControlID="pnlCollapsible_Signatories" TargetControlID="pnlSignatories"
                                ImageControlID="pnlCollapsible_Signatories_Image1" Enabled="true" ExpandDirection="Vertical"
                                ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                                CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                            </ajaxToolkit:CollapsiblePanelExtender>
                            <asp:Panel ID="pnlCollapsible_Signatories" runat="server" Style="display: none">
                                <asp:Image ID="pnlCollapsible_Signatories_Image1" runat="server" ImageAlign="AbsMiddle" Style="display: none" />
                            </asp:Panel>
                            <asp:Panel ID="pnlSignatories" runat="server">
                                <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                    <ContentTemplate>
                                        <div class="hashoo-form-section">
                                            <div class="row mb-3">
                                                <div class="col-md-6">
                                                    <div class="hashoo-form-group">
                                                        <label class="hashoo-form-label">Prepared By</label>
                                                        <div style="display: flex; gap: 10px;">
                                                            <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="hashoo-form-control" MaxLength="30"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvPreparedBy" runat="server"
                                                                CssClass="error" ErrorMessage="Prepared By is required!" Display="Dynamic" ControlToValidate="txtPreparedBy"
                                                                EnableClientScript="true" ValidationGroup="Save" Enabled="true"></asp:RequiredFieldValidator>
                                                            <asp:TextBox ID="txtPreparedDate" runat="server" CssClass="hashoo-form-control" MaxLength="10"></asp:TextBox>
                                                            <asp:RequiredFieldValidator
                                                                ID="rfvPreparedDate" runat="server" CssClass="error" ErrorMessage="Prepared Date is required."
                                                                Display="Dynamic" ControlToValidate="txtPreparedDate" EnableClientScript="true" ValidationGroup="Save" Enabled="true"></asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3" style="display: none;">
                                                <div class="col-md-6">
                                                    <div class="hashoo-form-group">
                                                        <asp:TextBox ID="txtGivenBy" runat="server" CssClass="hashoo-form-control"
                                                            MaxLength="30" ReadOnly="True"></asp:TextBox>
                                                        <asp:TextBox ID="txtGivenDate" runat="server" CssClass="hashoo-form-control"
                                                            MaxLength="10" ReadOnly="True"></asp:TextBox>
                                                        <asp:CheckBox ID="chkGivenByApproved" runat="server" Text="Accepted"></asp:CheckBox>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3">
                                                <div class="col-md-6">
                                                    <div class="hashoo-form-group">
                                                        <label class="hashoo-form-label">
                                                            <asp:Label ID="lblCheckedby" runat="server" Visible="false"> </asp:Label>
                                                            <asp:Label ID="ApprovalSequence_1" Text="1" runat="server" Visible="False"></asp:Label>
                                                        </label>
                                                        <div style="display: flex; gap: 10px; align-items: center;">
                                                            <asp:TextBox ID="txtCheckedBy" runat="server" CssClass="hashoo-form-control" MaxLength="30" ReadOnly="True" Visible="false"></asp:TextBox>
                                                            <asp:TextBox ID="txtCheckedDate" runat="server" CssClass="hashoo-form-control" MaxLength="10" ReadOnly="True" Visible="false"></asp:TextBox>
                                                            <asp:CheckBox ID="chkCheckedByApproved" runat="server" Text="Approved" Enabled="false" Visible="false"></asp:CheckBox>
                                                            <asp:CheckBox ID="chkIssueNoteGeneration" runat="server" Text="Generate Issue Note for Direct Article" Visible="false"></asp:CheckBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3">
                                                <div class="col-md-6">
                                                    <div class="hashoo-form-group">
                                                        <label class="hashoo-form-label">
                                                            <asp:Label ID="lblApprovedBy2" runat="server" Visible="False"></asp:Label>
                                                        </label>
                                                        <div style="display: flex; gap: 10px; align-items: center;">
                                                            <asp:TextBox ID="txtApprove2By" runat="server" CssClass="hashoo-form-control" MaxLength="30" ReadOnly="True" Visible="false"></asp:TextBox>
                                                            <asp:TextBox ID="txtApprove2Date" runat="server" CssClass="hashoo-form-control" MaxLength="10" ReadOnly="True" Visible="false"></asp:TextBox>
                                                            <asp:CheckBox ID="chkApprove2ByApproved" runat="server" Text="Approved" Visible="false"></asp:CheckBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3">
                                                <div class="col-md-6">
                                                    <div class="hashoo-form-group">
                                                        <label class="hashoo-form-label">
                                                            <asp:Label ID="lblApprovedBy3" runat="server" Visible="False"></asp:Label>
                                                        </label>
                                                        <div style="display: flex; gap: 10px;">
                                                            <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlApproved3By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                    </asp:DropDownList>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                            <asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtApprove3Date" runat="server" CssClass="hashoo-form-control" Visible="False"></asp:TextBox>
                                                                    <asp:DropDownList ID="ddlIsddlApproval3" runat="server" CssClass="hashoo-form-control" onchange="SelectedApprovalSequence('Approval3')" AutoPostBack="false" Visible="False" SkinID="WithOutJquery">
                                                                        <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                        <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3">
                                                <div class="col-md-12">
                                                    <div class="hashoo-form-group">
                                                        <label class="hashoo-form-label">Comment</label>
                                                        <asp:UpdatePanel ID="Ajaxpanel20" runat="server">
                                                            <ContentTemplate>
                                                                <asp:TextBox ID="txtSendingReasonEdit" runat="server" CssClass="hashoo-form-control"
                                                                    TextMode="MultiLine" Rows="2"> </asp:TextBox>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row mb-3">
                                                <div class="col-md-12">
                                                    <asp:UpdatePanel ID="Ajaxpanel17" runat="server">
                                                        <ContentTemplate>
                                                            <asp:ValidationSummary ID="vsReceipt" runat="server" CssClass="alert alert-danger"
                                                                ShowSummary="false" ShowMessageBox="false" Enabled="false"></asp:ValidationSummary>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-12 text-center">
                                                    <asp:UpdatePanel ID="Ajaxpanel18" runat="server">
                                                        <ContentTemplate>
                                                            <div style="display: inline-block; gap: 10px;">
                                                                <asp:Button ID="btnSave" Enabled="false" AccessKey="S" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Save" CausesValidation="true" OnClientClick="return SelectedValuesDisabale();" EnableViewState="false" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                                <asp:Button ID="btnApprove" runat="server" Visible="false" OnClientClick="SelectedApprovalSequence('Approve')" CssClass="hashoo-btn hashoo-btn-success" CausesValidation="true" EnableViewState="false" ValidationGroup="Save" Text="Approve" OnClick="btnSave_Click"></asp:Button>
                                                                <asp:Button ID="btnSentBack" runat="server" Visible="false" OnClientClick="SelectedApprovalSequence('Send Back To Initiator')" CausesValidation="true" EnableViewState="false" CssClass="hashoo-btn hashoo-btn-warning" ValidationGroup="Save" Text="Send Back To Initiator" OnClick="btnSave_Click"></asp:Button>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </asp:Panel>
                        </div>
                    </div>

                </div>
            </div>

            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="background-color: #3f51b5; color: white; padding: 12px 20px; border-radius: 4px 4px 0 0;">
                            <h5 class="mb-0" style="font-size: 16px; font-weight: 600; color: white;">Routing</h5>
                        </div>
                        <div class="hashoo-card-body">
                            <ajaxToolkit:CollapsiblePanelExtender ID="cpeApprovals" runat="server" CollapseControlID="pnlCollapsible_Approvals"
                                ExpandControlID="pnlCollapsible_Approvals" TargetControlID="pnlApprovals" ImageControlID="pnlCollapsible_Approvals_Image1"
                                Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                            </ajaxToolkit:CollapsiblePanelExtender>
                            <asp:Panel ID="pnlCollapsible_Approvals" Visible="true" runat="server" Style="display: none">
                                <asp:Image ID="pnlCollapsible_Approvals_Image1" runat="server" ImageAlign="AbsMiddle" Style="display: none" />
                            </asp:Panel>
                            <asp:Panel ID="pnlApprovals" runat="server">
                                <div class="hashoo-table-wrapper">
                                    <asp:GridView ID="gvForwardSummary" Width="100%" runat="server" AutoGenerateSelectButton="false"
                                        AutoGenerateColumns="false" ShowFooter="false" SkinID="WithOutPaging"
                                        CssClass="table table-bordered table-hover mb-0"
                                        HeaderStyle-BackColor="#3f51b5" HeaderStyle-ForeColor="White" HeaderStyle-Font-Bold="true">
                                        <Columns>
                                            <asp:BoundField DataField="User_ID" HeaderText="Sent By"></asp:BoundField>
                                            <asp:BoundField DataField="Routing_Sent_To" HeaderText="Sent To"></asp:BoundField>
                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Sent_Date"
                                                HeaderText="Sent Date"></asp:BoundField>
                                            <asp:BoundField DataField="Sent_Comments" HeaderText="Comment" ControlStyle-CssClass="Charactor"></asp:BoundField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </asp:Panel>
                            <%--</ContentTemplate>
		</asp:UpdatePanel>
                            --%>

                            <!-- Close hashoo-main-content -->
                        </div>


                    </div>

                </div>
            </div>



            <!-- Routing Section -->

            <script type="text/javascript">

                function IAmSelectedPO(source, eventArgs) {
                    var name = source._element.value;
                }

                function SelectedApprovalSequence(selected) {
                    $("#Display1").hide();
                    $("#<%=txtApprovals.ClientID%>").val(selected);
                }

                function CheckOtherIsCheckedByGVID(rb) {

                    var isChecked = rb.checked;
                    var row = rb.parentNode.parentNode;
                    var currentRdbID = rb.id;
                    parent = document.getElementById("<%= gvReceiptSourceDetail.ClientID%>");
                    var items = parent.getElementsByTagName('input');

                    for (i = 0; i < items.length; i++) {
                        if (items[i].id != currentRdbID && items[i].type == "radio") {
                            if (items[i].checked) {
                                items[i].checked = false;
                            }
                        }
                    }
                    onclickChkTrunsactionID(rb)
                }

                function onclickChkTrunsactionID(s, e) {

                    var Transaction_ID = $("#<%=txtPurchaseOrder_ID.ClientID%>").val();

            var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;

            if (s.checked == true) {

                $("#<%=txtPurchaseOrder_ID.ClientID%>").val(GetSelectedValue)
                }
                else {

                    var RemoveTransaction_ID = Transaction_ID.replace(GetSelectedValue, '');
                    $("#<%=txtPurchaseOrder_ID.ClientID%>").val(RemoveTransaction_ID)

                        }
                    }

                    function SelectedValue(source, eventArgs) {

                        var evalue = eventArgs.get_value();
                        var DepCode = document.getElementById('<% = hdnOriginID.ClientID%>');
                        var SelectedDepart = document.getElementById('<%=lblEmpDepartment.ClientID%>');
                        //DepCode.value = evalue.split(' | ')[0];
                        var name = source._element.value.split(' | ');
                        console.log(name)
                        if (evalue.split(' | ').length > 1) {
                            SelectedDepart.innerHTML = evalue.split(' | ')[1];
                            //console.log('Check in');
                        }
                        DepCode.value = name[0].trim();
                        source._element.value = name[1].trim();
                    }

                    function SelectedIssueNote(source, eventArgs) {

                        var evalue = eventArgs.get_value();
                        var DepCode = document.getElementById('<% = hdnStoreReturnItem.ClientID%>');
                        DepCode.value = name[0].trim();
                        source._element.value = name[0].trim();
                    }

                    function SelectedItemCode(source, eventArgs) {

                        var evalue = eventArgs.get_value();
                        var DepCode = document.getElementById('<% = hdnItemSearch.ClientID%>');
                        DepCode.value = evalue;

                        var name = source._element.value.split(' | ');
                        $("#hdnItemSearch").val(name[0].trim());
                        DepCode.value = name[0].trim();
                        console.log(DepCode);
                        source._element.value = name[1].trim();
                    }


                    function SelectedStoreReturnItemCode(source, eventArgs) {

                        var evalue = eventArgs.get_value();
                        var DepCode = document.getElementById('<% = hdnStoreReturnItem.ClientID%>');
                        DepCode.value = evalue;

                        var name = source._element.value.split(' | ');
                        $("#hdnStoreReturnItem").val(name[0].trim());
                        DepCode.value = name[0].trim();
                        console.log(DepCode);
                        source._element.value = name[1].trim();
                    }

                    function SelectedDeptCode(source, eventArgs) {

                        var evalue = eventArgs.get_value();
                        var DepID = document.getElementById('<%=hdnDepartmentID.ClientID%>');
                        DepID.value = evalue;
                        var name = source._element.value.split(' | ');
                        $("#hdnDepartmentID").val(name[0].trim());
                        DepID.value = name[0].trim();
                        console.log(DepCode);
                        source._element.value = name[1].trim();
                    }

                    function SelectedValuesDisabale() {
                        document.body.classList.add('save-attempted');
                        var isValid = true;
                        var firstErrorTop = null;

                        function checkEmpty(fieldId, validatorId, initialValue) {
                            var field = document.getElementById(fieldId);
                            var validator = document.getElementById(validatorId);
                            if (!field || !validator) return;
                            var val = field.tagName === 'SELECT' ? field.value : field.value.trim();
                            var isEmpty = (val === '' || val === '--Select--' || (initialValue !== undefined && val === initialValue));
                            if (isEmpty) {
                                validator.style.display = 'inline';
                                validator.style.visibility = 'visible';
                                isValid = false;
                                if (firstErrorTop === null) {
                                    try { firstErrorTop = $(validator).offset().top; } catch (e) { }
                                }
                            } else {
                                validator.style.display = 'none';
                                validator.style.visibility = 'hidden';
                            }
                        }

                        checkEmpty('<%= txtReceivingDate.ClientID %>', '<%= rfvReceiveDate.ClientID %>');
                        checkEmpty('<%= ddlDocumentID.ClientID %>', '<%= rfvDocumentID.ClientID %>', '0');
                        checkEmpty('<%= txtOriginID.ClientID %>', '<%= rfvOriginID.ClientID %>');
                        checkEmpty('<%= ddlWarehouseID.ClientID %>', '<%= rfvWarehouseID.ClientID %>', '-1');
                        checkEmpty('<%= txtdeliverychallan.ClientID %>', '<%= rfvDeliveryChallan.ClientID %>');
                        checkEmpty('<%= txtInVoiceDate.ClientID %>', '<%= rfvInvoiceDate.ClientID %>');
                        checkEmpty('<%= txtPreparedBy.ClientID %>', '<%= rfvPreparedBy.ClientID %>');
                        checkEmpty('<%= txtPreparedDate.ClientID %>', '<%= rfvPreparedDate.ClientID %>');

                        if (!isValid) {
                            if (firstErrorTop !== null) {
                                setTimeout(function () { $("html,body").animate({ scrollTop: firstErrorTop - 100 }, 600); }, 50);
                            }
                            return false;
                        }

                        showLoadingPanel();
                        $("#Display").hide();
                        return true;
                    }

                    function validateHeaderFields() {
                        document.body.classList.add('save-attempted');
                        var isValid = true;
                        var firstErrorTop = null;

                        function checkEmpty(fieldId, validatorId, initialValue) {
                            var field = document.getElementById(fieldId);
                            var validator = document.getElementById(validatorId);
                            if (!field || !validator) return;
                            if (validator.style.display === 'none' && field.offsetParent === null) return;
                            var val = field.tagName === 'SELECT' ? field.value : field.value.trim();
                            var isEmpty = (val === '' || val === '--Select--' || (initialValue !== undefined && val === initialValue));
                            if (isEmpty) {
                                validator.style.display = 'inline';
                                validator.style.visibility = 'visible';
                                isValid = false;
                                if (firstErrorTop === null) {
                                    try { firstErrorTop = $(validator).offset().top; } catch (e) { }
                                }
                            } else {
                                validator.style.display = 'none';
                                validator.style.visibility = 'hidden';
                            }
                        }

                        checkEmpty('<%= txtReceivingDate.ClientID %>', '<%= rfvReceiveDate.ClientID %>');
            checkEmpty('<%= ddlDocumentID.ClientID %>', '<%= rfvDocumentID.ClientID %>', '0');
            checkEmpty('<%= txtOriginID.ClientID %>', '<%= rfvOriginID.ClientID %>');
            checkEmpty('<%= ddlWarehouseID.ClientID %>', '<%= rfvWarehouseID.ClientID %>', '-1');
            checkEmpty('<%= txtdeliverychallan.ClientID %>', '<%= rfvDeliveryChallan.ClientID %>');
            checkEmpty('<%= txtInVoiceDate.ClientID %>', '<%= rfvInvoiceDate.ClientID %>');

            if (!isValid) {
                if (firstErrorTop !== null) {
                    setTimeout(function () { $("html,body").animate({ scrollTop: firstErrorTop - 100 }, 600); }, 50);
                }
                return false;
            }

            return true;
        }

        //window.onbeforeunload = function () {
        //    return 'Transaction is in process.';
        //}

            </script>
</asp:Content>
