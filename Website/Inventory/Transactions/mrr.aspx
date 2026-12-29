<%@ Page Language="vb" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="mrr.aspx.vb" MaintainScrollPositionOnPostback="true" MasterPageFile="~/MasterPage.master" Inherits="WebInventory_mrr" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Force Hide All Validation Messages -->
    <style type="text/css">
        span[id*="rfv"], span[id*="rev"], span[id*="cv"] {
            display: none !important;
            visibility: hidden !important;
        }
        
        /* Fix Section Header Sizing */
        .hashoo-card-header h5 {
            font-size: 1.125rem !important;
            font-weight: 600 !important;
            margin: 0 !important;
            color: #1a1a1a !important;
        }
        
        .hashoo-card-header {
            padding: 1rem 1.5rem !important;
            background-color: #f8f9fa !important;
            border-bottom: 1px solid #dee2e6 !important;
        }
        
        /* Modern Modal Styling */
        .Background_IRAZ {
            background-color: rgba(0, 0, 0, 0.5) !important;
            position: fixed !important;
            top: 0 !important;
            left: 0 !important;
            width: 100% !important;
            height: 100% !important;
            z-index: 1040 !important;
        }
        
        .Popup_AZ {
            background-color: #fff !important;
            border-radius: 8px !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15) !important;
            max-width: 95% !important;
            max-height: 90vh !important;
            overflow-y: auto !important;
            margin: 2% auto !important;
            z-index: 1050 !important;
        }
        
        .Item-Dailog-content-header {
            background-color: #0d6efd !important;
            color: white !important;
            padding: 1.25rem 1.5rem !important;
            border-radius: 8px 8px 0 0 !important;
            position: sticky !important;
            top: 0 !important;
            z-index: 10 !important;
        }
        
        .Item-Dailog-content-header h5 {
            color: white !important;
            font-size: 1.25rem !important;
            font-weight: 600 !important;
            margin: 0 !important;
        }
        
        .btn-close-white {
            filter: invert(1) grayscale(100%) brightness(200%) !important;
            background: transparent !important;
            border: none !important;
            opacity: 0.8 !important;
            font-size: 1.5rem !important;
        }
        
        .btn-close-white:hover {
            opacity: 1 !important;
        }
        
        .MostFrequentCheckBox {
            margin: 1rem !important;
        }
    </style>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="hashoo-page-title mb-1">Issue Request</h4>
                    <p class="hashoo-page-subtitle mb-0">Fields marked with <span class="text-danger">*</span> are mandatory</p>
                </div>
            </div>

            <!-- Main Form Card -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel runat="server">
                                <ContentTemplate>
                                    
                                    <!-- Hidden Fields -->
                                    <div style="display: none">
                                        <asp:TextBox ID="txthdnIRID" runat="server"></asp:TextBox>
                                    </div>

                                    <!-- Error/Message Display -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Bootstrap Grid Layout -->
                                    <div class="hashoo-form-section">

                                        <!-- Row: Clone IR Button -->
                                        <div class="row mb-3">
                                            <div class="col-md-12 text-end">
                                                <div style="display: none">
                                                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
                                                </div>
                                                <asp:Button ID="btnPRTemplateClone" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Clone IR" ValidationGroup="Save" UseSubmitBehavior="false" CausesValidation="false" OnClick="btnPRTemplateClone_Click" />

                                                <div id="CloID" style="height: 10px;">
                                                    <ajaxToolkit:ModalPopupExtender ID="mpClone" runat="server" PopupControlID="PanelPRClone" BehaviorID="PRCloneBehavior"
                                                        TargetControlID="btnPRTemplateClone" OkControlID="btnPRTemplateClone" BackgroundCssClass="Background_AZ">
                                                    </ajaxToolkit:ModalPopupExtender>

                                                    <asp:Panel ID="PanelPRClone" runat="server" CssClass="Popup_PRAZ">

                                        <div class="Item-Dailog-content-header">
                                            <div style="width: 146px !important">
                                                <p>
                                                    Item Search  
                                                </p>
                                            </div>
                                            <div style="display: block;">
                                                <div class="AHSearchWrapper" style="margin: -30px -2px -3px 90px; width: 520px">

                                                    <asp:TextBox
                                                        ID="txtPRItemSearch"
                                                        runat="server"
                                                        SkinID="ah-textbox-dashboard"
                                                        placeholder="Search by Item / Article Name"
                                                        MaxLength="100"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="aceSearchByItemonPRClone" runat="server" ServiceMethod="GetItemsByCategoryId"
                                                        TargetControlID="txtPRItemSearch" CompletionListElementID="DivClone" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                                    </asp:AutoCompleteExtender>
                                                    <asp:Button
                                                        ID="btnPrCloneSearch"
                                                        runat="server"
                                                        SkinID="ah-btn-dashboard"
                                                        Text="Search" OnClick="btnPrCloneSearch_Click" />

                                                </div>
                                                <div id="DivClone" style="width: 290px !important;">
                                                </div>
                                            </div>

                                            <span style="font-size: 12px; float: left; margin-top: -66px;">
                                                <asp:Label ID="lblErrorClone" runat="server" CssClass="error"></asp:Label>
                                            </span>

                                            <span id="ahPrClone">
                                                <i class="fa fa-times-circle" style="font-size: 24px; float: right; margin-top: -70px;" onclick="PRcancelClick();return false;" aria-hidden="true"></i>
                                            </span>
                                        </div>

                                        <div style="margin-left: 533px; margin-bottom: 20px;">
                                            <asp:Button ID="btnClone" runat="server" Text="Select" OnClick="btnClone_Click" />
                                        </div>

                                        <div style="width: 563px; height: 400px; overflow-y: scroll; position: relative; left: 40px; margin-top: 0;">
                                            <asp:GridView ID="gvPrClone" EmptyDataText="No IR is available." DataKeyNames="Issue_Request_ID" AutoGenerateColumns="false" runat="server" SkinID="WithOutPaging">
                                                <Columns>

                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:RadioButton ID="rbdIRIds" ClientIDMode="Static" AutoPostBack="true" GroupName="Fruits" runat="server" OnCheckedChanged="rbdIRIds_CheckedChanged" Checked='<%# Container.DataItem("Status_ID") %>' onchange='<%# "SelectedPRID(" + Container.DataItem("Issue_Request_ID").ToString() + ")"%>' />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField HeaderText="IR ID" DataField="Transaction_ID" />
                                                    <asp:BoundField HeaderText="IR Date" DataFormatString="{0:dd/MM/yyyy}" DataField="Make_Date" />

                                                </Columns>
                                                <EmptyDataRowStyle CssClass="emptyrow" />
                                                <HeaderStyle CssClass="headerstyle2" />
                                                <FooterStyle CssClass="footerstyle"></FooterStyle>
                                                <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                                <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>

                                            </asp:GridView>
                                        </div>
                                    </asp:Panel>
                                </div>
                                            </div>
                                        </div>

                                        <!-- Row: Issue Request ID (Hidden) -->
                                        <asp:HiddenField ID="hdnItemID" runat="server" />
                                        <div class="row mb-3" style="display: none;">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblIssueRequestID" Visible="false" Text="Issue Request ID" runat="server"></asp:Label>
                                                    </label>
                                                    <asp:UpdatePanel ID="UpdatePanel12" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtTransactionID" Visible="false" runat="server" ReadOnly="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvTransactionID" runat="server"
                                                                ErrorMessage="Transaction ID is required!" ControlToValidate="txtTransactionID"
                                                                EnableClientScript="False" Display="None" ValidationGroup="Save" Enabled="false"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 1: Property & Request Date -->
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
                                                    <label class="hashoo-form-label">Request Date <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="UpdatePanel13" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtMRRDate" runat="server" MaxLength="10" ReadOnly="True" CssClass="hashoo-form-control"></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="revMRRDate" runat="server" ErrorMessage="MRR date is required as dd/mm/yyyy!"
                                                                ControlToValidate="txtMRRDate" EnableClientScript="False" Display="None" ValidationGroup="Save" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$"></asp:RegularExpressionValidator>
                                                            <asp:RequiredFieldValidator ID="rfvMRRDate" runat="server" ErrorMessage="MRR Date is required!"
                                                                ControlToValidate="txtMRRDate" EnableClientScript="False" Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 2: Request by Department & Required Date -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Request by Department</label>
                                                    <asp:Label ID="lblDepartment" runat="server" CssClass="hashoo-form-control-static"></asp:Label>
                                                    <div style="display: none">
                                                        <asp:Label ID="lblDepartmentID" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-5">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Required Date <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="UpdatePanel14" runat="server">
                                                        <ContentTemplate>
                                                            <div class="hashoo-input-icon-wrapper">
                                                                <asp:TextBox ID="txtMRDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                                <asp:Image ID="imgMRDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" CssClass="hashoo-input-icon" />
                                                                <asp:CalendarExtender ID="ceMRDate" CssClass="MyCalendar" runat="server"
                                                                    TargetControlID="txtMRDate" Format="dd/MM/yyyy" PopupButtonID="imgMRDate">
                                                                </asp:CalendarExtender>
                                                                <asp:RegularExpressionValidator ID="revMRDate" runat="server" ErrorMessage="Material Required date is required as dd/mm/yyyy!"
                                                                    ControlToValidate="txtMRDate" EnableClientScript="False" Display="None" ValidationGroup="Save" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$"></asp:RegularExpressionValidator>
                                                                <asp:RequiredFieldValidator ID="rfvMRDate" runat="server" ErrorMessage="Material Required Date is required!"
                                                                    ControlToValidate="txtMRDate" EnableClientScript="False" Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 3: Required Type & Store -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Required Type <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="UpdatePanel15" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlRFTypeID" OnSelectedIndexChanged="ddlRFTypeID_SelectedIndexChanged" runat="server" AutoPostBack="True" Enabled="false" CssClass="hashoo-form-control">
                                                            </asp:DropDownList>
                                                            <asp:RequiredFieldValidator ID="rfvRFTypeID" runat="server" ErrorMessage="Required Type is required."
                                                                ControlToValidate="ddlRFTypeID" Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Store <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="upd_pnl_Store" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlStore" AutoPostBack="true" OnSelectedIndexChanged="ddlStore_SelectedIndexChanged" runat="server" CssClass="hashoo-form-control">
                                                            </asp:DropDownList>
                                                            <asp:RequiredFieldValidator ID="rfvStore" runat="server" ValidationGroup="Save"
                                                                ErrorMessage="Store is required." ControlToValidate="ddlStore" Display="None"></asp:RequiredFieldValidator>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 4: Required For & Status -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Required For <span class="error">*</span></label>
                                                    <asp:UpdatePanel ID="up_Required_For" runat="server">
                                                        <ContentTemplate>
                                                            <asp:HiddenField ID="hdnRequired" runat="server" />
                                                            <asp:TextBox ID="txtRequiredID" runat="server" AutoPostBack="true" MaxLength="50" TabIndex="10" CssClass="hashoo-form-control"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvDepartment" runat="server" ControlToValidate="txtRequiredID"
                                                                ErrorMessage="Required For is required." Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                                            <asp:AutoCompleteExtender ID="aceRequiredID" runat="server" ServiceMethod="GetEmplyeeORDepartmentList"
                                                                TargetControlID="txtRequiredID" CompletionListElementID="Div" CompletionInterval="0"
                                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedValue">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="Div"></div>
                                                            <asp:Label ID="lblDepartmentName" runat="server"></asp:Label>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblStatus" Text="Status" runat="server" Visible="false"></asp:Label>
                                                    </label>
                                                    <asp:Label ID="txtStatus" Text="Status" runat="server" Visible="false" CssClass="hashoo-form-control-static"></asp:Label>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 5: Segment -->
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Segment</label>
                                                    <div class="d-flex gap-2">
                                                        <asp:DropDownList ID="ddlMealPeriod" runat="server" CssClass="hashoo-form-control">
                                                        </asp:DropDownList>
                                                        <asp:DropDownList ID="ddlMealType" runat="server" CssClass="hashoo-form-control">
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">
                                                        <asp:Label ID="lblStore" runat="server" Visible="false" Text="Closed"></asp:Label>
                                                    </label>
                                                    <asp:UpdatePanel ID="UpdatePanel46" runat="server">
                                                        <ContentTemplate>
                                                            <asp:CheckBox ID="chkClosed" AutoPostBack="true" Visible="false" Enabled="false" runat="server" OnCheckedChanged="chkClosed_CheckedChanged" CssClass="hashoo-checkbox"></asp:CheckBox>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Row 6: Comment -->
                                        <div class="row mb-3">
                                            <div class="col-md-12">
                                                <div class="hashoo-form-group">
                                                    <label class="hashoo-form-label">Comment</label>
                                                    <asp:UpdatePanel ID="UpdatePanel17" runat="server">
                                                        <ContentTemplate>
                                                            <asp:TextBox ID="txtRemarks" runat="server" Width="100%" Rows="3" TextMode="MultiLine" CssClass="hashoo-form-control"></asp:TextBox>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Item Details Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card" id="dvCepISDetails" runat="server">
                        <!-- Card Header (Non-collapsible) -->
                        <div class="hashoo-card-header">
                            <h5 class="mb-0">Item / Article Detail</h5>
                        </div>

                        <div class="hashoo-card-body">
                            <!-- Perishable Checkbox -->
                            <div class="row mb-3">
                                <div class="col-md-12">
                                    <div class="hashoo-form-group">
                                        <asp:UpdatePanel ID="UpdatePanel41" runat="server">
                                            <ContentTemplate>
                                                <div class="d-flex align-items-center">
                                                    <asp:Label ID="lblPerishable" runat="server" Text="Show Perishable Article" Visible="true" CssClass="hashoo-form-label mb-0 me-2"></asp:Label>
                                                    <asp:CheckBox ID="chkbx_IsPerishable" Visible="true" AutoPostBack="true" OnCheckedChanged="chkbx_IsPerishable_CheckedChanged" runat="server" CssClass="hashoo-checkbox" />
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>

                            <!-- Item Search -->
                            <div class="row mb-3">
                                <div class="col-md-3">
                                    <label class="hashoo-form-label">Search Item / Article</label>
                                </div>
                                <div class="col-md-6">
                                    <asp:HiddenField ID="hdnItemSearch" runat="server" />
                                    <asp:TextBox ID="txtItemSearch" placeholder="Search by Item / Article Name" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceItemSearch" runat="server" ServiceMethod="GetItemName"
                                        TargetControlID="txtItemSearch" CompletionListElementID="DivItemSearch" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemCode">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivItemSearch"></div>
                                </div>
                                <div class="col-md-3">
                                    <asp:Button ID="btnSearchItem" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item" OnClick="btnSearchItem_Click" />
                                </div>
                            </div>

                            <!-- Pick Items Button -->
                            <div class="row mb-3">
                                <div class="col-md-12">
                                    <asp:Button ID="AddItems" runat="server" Text="Pick Items" UseSubmitBehavior="false" CausesValidation="true" ValidationGroup="AddItem" OnClick="AddItems_Click" CssClass="hashoo-btn hashoo-btn-primary" />
                                    
                                    <div style="display: none">
                                        <asp:Button ID="Cancel" runat="server" Text="Cancel" />
                                    </div>

                                    <div style="height: 10px;">
                                        <ajaxToolkit:ModalPopupExtender ID="mpIR" runat="server" PopupControlID="Panl1" BehaviorID="modalbehaviorIR" TargetControlID="AddItems"
                                            CancelControlID="Cancel" BackgroundCssClass="Background_IRAZ" OkControlID="AddItems" OnCancelScript="cancelClick();">
                                        </ajaxToolkit:ModalPopupExtender>

                                        <asp:Panel ID="Panl1" runat="server" CssClass="Popup_AZ">

                                            <!-- Modern Modal Header -->
                                            <div class="Item-Dailog-content-header">
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <h5 class="mb-0" style="color: white; font-weight: 600;">Categories & Items</h5>
                                                    <button type="button" class="btn-close btn-close-white" onclick="cancelClick();return false;" aria-label="Close"></button>
                                                </div>
                                                <div class="mt-3">
                                                    <div class="d-flex gap-2">
                                                        <asp:TextBox
                                                            ID="txtSearchGlobally"
                                                            runat="server"
                                                            CssClass="form-control"
                                                            placeholder="Search by Item / Article Name"
                                                            MaxLength="100"
                                                            style="flex: 1;"></asp:TextBox>
                                                        <asp:AutoCompleteExtender ID="aceSearchByItem" runat="server" ServiceMethod="GetTransactionByItemName"
                                                            TargetControlID="txtSearchGlobally" CompletionListElementID="Div2" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                                        </asp:AutoCompleteExtender>
                                                        <asp:Button
                                                            ID="BtnSearch"
                                                            runat="server"
                                                            CssClass="btn btn-light"
                                                            Text="Search" OnClick="BtnSearch_Click" />
                                                    </div>
                                                    <div id="Div2"></div>
                                                    <asp:Label ID="lblerror2" runat="server" CssClass="text-danger d-block mt-2"></asp:Label>
                                                </div>
                                            </div>
                                            
                                            <div style="display: none">
                                                <asp:TextBox ID="txtItemsID" runat="server"></asp:TextBox>
                                                <asp:TextBox ID="ClientTxt" runat="server"></asp:TextBox>
                                            </div>

                                            <!-- Modal Body -->                                            <table>
                                                <tr>
                                                    <td>
                                                        <asp:CheckBox ID="chkbx_MostFrequent" CssClass="MostFrequentCheckBox" runat="server" Text="Most frequently used item" AutoPostBack="true" OnCheckedChanged="chkbx_MostFrequent_CheckedChanged" />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblmdynamicChanges" runat="server" CssClass="dynamicname"></asp:Label>
                                                    </td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td></td>
                                                    <td>
                                                        <asp:Label ID="lblcdynamicChanges" runat="server" CssClass="dynamicname"></asp:Label>
                                                    </td>
                                                    <td>
                                                </tr>
                                            </table>

                                            <div class="ButtongSetting">
                                                <asp:Button ID="AddnClose" runat="server" Text="Add selected item & Close" UseSubmitBehavior="false" OnClick="AddnClose_Click" CssClass="ButtongSetting" />
                                            </div>
                                            <div id="DivhidenShow" runat="server" style="display: block; height: 10px; border: 0; border-top: 1px solid #ccc; margin: 11px 12px 4px 0px; padding: 0;"></div>
                                            <div>
                                                <asp:Label ID="lblsecondlevel_A" runat="server" CssClass="AddBoldSpecificfont"></asp:Label>
                                            </div>
                                            <div style="overflow: auto; width: 250px; height: 500px;">
                                                <asp:ListView runat="server" ID="ListCategorynItem" DataKeyNames="Category_ID">
                                                    <LayoutTemplate>
                                                        <table runat="server" id="table1">
                                                            <tr runat="server" id="itemPlaceholder"></tr>
                                                        </table>
                                                    </LayoutTemplate>
                                                    <ItemTemplate>
                                                        <tr runat="server">
                                                            <td valign="middle">
                                                                <span class="spritor" style="display: block;"></span>
                                                            </td>
                                                            <td>
                                                                <asp:LinkButton ID="Category_btn" Text='<%#Eval("Category_Name") %>' runat="server" OnClientClick="OnClick(this)" OnClick="Category_btn_Click1" CssClass="RemoveBoldSpecificfont" />
                                                                <div style="display: none">
                                                                    <asp:Label ID="ID_Category" runat="server" Text='<%#Eval("Category_ID") %>'></asp:Label>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                </asp:ListView>
                                            </div>
                                            <div style="width: 633px; position: relative; left: 259px; margin-top: -515px">
                                                <asp:GridView ID="CatalogID" AllowPaging="False" EmptyDataText="No item is available." DataKeyNames="Item_ID" AutoGenerateColumns="false" SkinID="WithOutPaging" runat="server">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:CheckBox ID="chkItemID" Checked='<%# Container.DataItem("StatusID") %>' runat="server" onclick="OnselectedValueDisplayintextbox(this)" />
                                                                <div style="display: none">
                                                                    <table>
                                                                        <asp:Label ID="ItemID" Text='<%# Eval("Item_ID")%>' runat="server"></asp:Label>
                                                                    </table>
                                                                </div>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField HeaderText="Item ID" DataField="Item_ID" />
                                                        <asp:BoundField HeaderText="Item / Article Name" DataField="Item_Name" />
                                                        <asp:BoundField HeaderText="Description" DataField="Description" />
                                                        <%--<asp:BoundField HeaderText="Requested Quantity" DataField="Quantity" />--%>
                                                        <asp:BoundField HeaderText="UoM" DataField="Measurement_Type" />
                                                        <%--                                                        <asp:BoundField HeaderText="Stock Available" DataField="StockQty" />--%>
                                                    </Columns>
                                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                                    <HeaderStyle CssClass="headerstyle2" />
                                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>

                                                </asp:GridView>
                                            </div>

                                            <div style="margin-top: 20px; margin-bottom: 70px; margin-left: 250px;" align="center">
                                                <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First" OnCommand="ChangePage"
                                                    Visible="False" />
                                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous"
                                                    OnCommand="ChangePage" Visible="False" />
                                                <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage"
                                                    Visible="False" />
                                                <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage"
                                                    Visible="False" />
                                                <br />
                                                <br />
                                                <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                    BorderColor="Transparent" ForeColor="#3495D0"> Page </asp:Label>
                                                <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                    BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                                <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                    BorderColor="Transparent" ForeColor="#3495D0"> of </asp:Label>
                                                <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                    BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                            </div>

                                        </asp:Panel>
                                    </div>

                                    <asp:UpdatePanel ID="UpdatePanel3509" runat="server">
                                        <ContentTemplate>
                                            <asp:Button ID="btnLoadItems" runat="server" Visible="false" CssClass="hashoo-btn hashoo-btn-primary"
                                                Text="Add Item"></asp:Button>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Item Detail GridView -->
                            <div class="row mb-3">
                                <div class="col-12">
                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6;">
                                        <asp:UpdatePanel ID="UpdatePanel18" runat="server">
                                            <ContentTemplate>
                                                <asp:GridView ID="gvItemDetail" runat="server" Width="150%" ShowFooter="true"
                                                    AutoGenerateColumns="false" EmptyDataText="No Item Data Found!"
                                                    CssClass="hashoo-table table table-bordered table-hover mb-0"
                                                    HeaderStyle-BackColor="#495057" HeaderStyle-ForeColor="White" HeaderStyle-Wrap="false"
                                                    ItemStyle-Wrap="false">
                                        <Columns>
                                            <%--                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnDelItem" runat="server" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="S.No.">
                                                <ItemTemplate>
                                                    <%#Container.DataItemIndex+1 %>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblSNo" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Item ID">
                                                <FooterTemplate>
                                                    <asp:Label ID="lblItemID" runat="server"></asp:Label>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemID" runat="server" Text='<%#Container.DataItem("Item_ID")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Item / Article Name">
                                                <FooterTemplate>
                                                    <asp:Label ID="lblItemName" runat="server"></asp:Label>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemName" runat="server" Text='<%#Container.DataItem("Item_Name")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Description">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDescription" runat="server" Text='<%#Container.DataItem("Description")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblDescription" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Request Quantity">
                                                <ItemTemplate>
                                                    <%--<asp:TextBox ID="txtItemQuantityEdit" runat="server" Text='<%# String.Format("{0:0.##}",Container.DataItem("Quantity")) %>' SkinID="text-small"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvItemQuantityEdit" runat="server" Enabled="False"
                                                    EnableViewState="False" ControlToValidate="txtItemQuantityEdit" CssClass="error"
                                                    ErrorMessage="Item Quantity is required!">*</asp:RequiredFieldValidator>
                                                <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtItemQuantityEdit"
                                                    FilterType="Custom" ValidChars=".0123456789" />--%>
                                                    <asp:TextBox ID="txtItemQuantityEdit" runat="server" Text='<%# String.Format("{0:0.##}", Container.DataItem("Quantity"))%>' onchange="add(this)" SkinID="text-small"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="False"
                                                        ControlToValidate="txtItemQuantityEdit"
                                                        ErrorMessage="Item Quantity is required!" Display="None"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revItemQuantityEdit" runat="server" ValidationGroup="gvItemDetail" ErrorMessage="Quantity can't have more than 2 decimal places"
                                                        ControlToValidate="txtItemQuantityEdit" ValidationExpression="^\d+([\.\d].{1,2})?$" Display="None"></asp:RegularExpressionValidator>
                                                    <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtItemQuantityEdit"
                                                        FilterType="Custom" ValidChars=".0123456789" />

                                                    <%-- <asp:Label ID="lblItemQuantityEdit" runat="server" Text='<%# String.Format("{0:0.##}",Container.DataItem("Requested_Quantity")) %>'></asp:Label>--%>
                                                </ItemTemplate>
                                                <FooterTemplate>

                                                    <%--<ajaxToolkit:MaskedEditExtender ID="ftetxtItemQuantityEdit" runat="server" Mask="9.99"
                                                    ClearTextOnInvalid="true" ClearMaskOnLostFocus="true" MessageValidatorTip="true"
                                                    MaskType="Number" InputDirection="LeftToRight" TargetControlID="txtItemQuantityEdit" ErrorTooltipEnabled="True" />--%>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="UoM">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMeasurementType" runat="server" Text='<%#Container.DataItem("Measurement_Type")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblMeasurementType" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Stock/Direct">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStockNonStock" runat="server" Text='<%#Container.DataItem("StockNonStock")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Serialized">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSerialized" runat="server" Text='<%#Container.DataItem("Serialized")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Perishable">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPerishable" runat="server" Text='<%#Container.DataItem("Perishable")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Unit Price">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="lblUnitPrice" Width="100" Enabled="false" runat="server" Text='<%#String.Format("{0:0.##}", Container.DataItem("Unit_Price"))%>'></asp:TextBox>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Total Price">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="lblTotalPrice" Width="100" Enabled="false" runat="server" Text='<%#String.Format("{0:0.##}", Container.DataItem("Total_Price"))%>'></asp:TextBox>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Stock in Hand">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStock" runat="server" Text='<%#Container.DataItem("StockQty")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblStock" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>

                                    <!-- Totals Row -->
                                    <div class="row mt-3">
                                        <div class="col-md-12">
                                            <div class="d-flex justify-content-end gap-5 me-5">
                                                <div><strong>Total Quantity:</strong> <asp:Label ID="llblToal" runat="server" Visible="true"></asp:Label></div>
                                                <div><strong>Total Price:</strong> <asp:Label ID="bltotalprice" runat="server" Visible="true"></asp:Label></div>
                                            </div>
                                        </div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>

            <!-- Approval Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <!-- Card Header (Non-collapsible) -->
                        <div class="hashoo-card-header">
                            <h5 class="mb-0">Approval</h5>
                        </div>

                        <div class="hashoo-card-body">
                            <div class="hashoo-form-section">
                                <!-- Row: Prepared By -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <div class="hashoo-form-group">
                                            <label class="hashoo-form-label">Prepared By <span class="error">*</span></label>
                                            <asp:DropDownList ID="ddlPreparedBy" runat="server" EnableTheming="false" CssClass="hashoo-form-control">
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvPreparedBy" runat="server" ErrorMessage="Prepared By is required."
                                                ControlToValidate="ddlPreparedBy" EnableClientScript="False" Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="hashoo-form-group">
                                            <label class="hashoo-form-label">Prepared Date <span class="error">*</span></label>
                                            <div class="hashoo-input-icon-wrapper">
                                                <asp:TextBox ID="txtPreparedDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                <asp:Image ID="imgPreparedDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" CssClass="hashoo-input-icon" />
                                                <asp:CalendarExtender ID="cePreparedDate" CssClass="MyCalendar" runat="server"
                                                    TargetControlID="txtPreparedDate" Format="dd/MM/yyyy" PopupButtonID="imgPreparedDate">
                                                </asp:CalendarExtender>
                                                <asp:RegularExpressionValidator ID="revPreparedDate" runat="server" ErrorMessage="Date is required as dd/mm/yyyy"
                                                    ControlToValidate="txtPreparedDate" EnableClientScript="False" Display="None" ValidationGroup="Save" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$"></asp:RegularExpressionValidator>
                                                <asp:RequiredFieldValidator ID="rfvPreparedDate" runat="server" ErrorMessage="Prepared Date is required."
                                                    ControlToValidate="txtPreparedDate" EnableClientScript="False" Display="None" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Approval Levels -->
                                <div id="dvApprovals" runat="server">
                                    <!-- Approval Level 1 -->
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <label class="hashoo-form-label">
                                                    <asp:Label ID="lblApprovedBy1" runat="server" Visible="False"></asp:Label>
                                                </label>
                                                <asp:DropDownList ID="ddlCheckedBy" Visible="false" runat="server" SkinID="WithOutJquery" EnableTheming="false" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                                <asp:Label ID="ApprovalSequence_1" Text="1" runat="server" Visible="False"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:TextBox ID="txtCheckedDate" runat="server" Visible="false" MaxLength="10" ReadOnly="True" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:Label ID="lblStatusApproved1" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Approval Level 2 -->
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <label class="hashoo-form-label">
                                                    <asp:Label ID="lblApprovedBy2" runat="server" Visible="False"></asp:Label>
                                                </label>
                                                <asp:DropDownList ID="ddlApprovedBy" runat="server" Visible="false" SkinID="WithOutJquery" EnableTheming="false" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:TextBox ID="txtApprovedDate" runat="server" MaxLength="10" Visible="false" ReadOnly="True" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:Label ID="lblStatusApproved2" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Approval Level 3 -->
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <label class="hashoo-form-label">
                                                    <asp:Label ID="lblApprovedBy3" runat="server" Visible="False"></asp:Label>
                                                </label>
                                                <asp:DropDownList ID="ddlApprovedBy3" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:TextBox ID="txtApprovedDate3" runat="server" MaxLength="10" Visible="false" ReadOnly="True" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:Label ID="lblStatusApproved3" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Received By (Hidden) -->
                                    <div class="row mb-3" style="display: none;">
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <label class="hashoo-form-label">Received By Inventory</label>
                                                <asp:DropDownList ID="ddlReceivedBy" Visible="false" runat="server" SkinID="WithOutJquery" EnableTheming="false" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="hashoo-form-group">
                                                <asp:TextBox ID="txtReceivedDate" Visible="false" runat="server" MaxLength="10" CssClass="hashoo-form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Comments / Justification -->
                                <div class="row mb-3">
                                    <div class="col-md-12">
                                        <div class="hashoo-form-group">
                                            <label class="hashoo-form-label">Comments / Justification</label>
                                            <asp:UpdatePanel ID="UpdatePanel20" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtSendingReasonEdit" runat="server" Width="100%" TextMode="MultiLine"
                                                        Rows="3" CssClass="hashoo-form-control"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>

                                <!-- Validation Summary -->
                                <div class="row mb-3">
                                    <div class="col-md-12">
                                        <asp:UpdatePanel ID="UpdatePanel21" runat="server">
                                            <ContentTemplate>
                                                <asp:ValidationSummary ID="vsMRR" runat="server" CssClass="error" ShowSummary="false"
                                                    ShowMessageBox="True" ValidationGroup="Save"></asp:ValidationSummary>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Action Buttons -->
                                <div class="row mb-3">
                                    <div class="col-md-12 text-center">
                                        <asp:UpdatePanel ID="UpdatePanel22" runat="server">
                                            <ContentTemplate>
                                                <asp:Button ID="btnSave" AccessKey="S" runat="server" ValidationGroup="Save" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="Save"></asp:Button>
                                                <asp:Button ID="btnApproved" runat="server" CssClass="hashoo-btn hashoo-btn-success me-2" CausesValidation="true" Visible="false" Text="Approve" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <asp:Button ID="btnDisApproved" runat="server" CssClass="hashoo-btn hashoo-btn-danger me-2" CausesValidation="true" Visible="false" Text="Disapprove" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <asp:Button ID="btnSentBack" runat="server" CssClass="hashoo-btn hashoo-btn-warning me-2" CausesValidation="true" Visible="false" Text="Send Back To Initiator" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <br />
                                                <br />
                                                <asp:Button ID="btnGenerateIssueNote" runat="server" Visible="false" CssClass="hashoo-btn hashoo-btn-info" Text="Generate Issue Note" OnClick="btnGenerateIssueNote_Click"></asp:Button>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Routing Section -->
            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <!-- Card Header (Non-collapsible) -->
                        <div class="hashoo-card-header">
                            <h5 class="mb-0">Routing</h5>
                        </div>
                        
                        <div class="hashoo-card-body">
                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                <asp:UpdatePanel ID="UpdatePanel23" runat="server">
                                    <ContentTemplate>
                                        <asp:GridView ID="gvForwardSummary" Width="100%" runat="server" AutoGenerateSelectButton="false"
                                            AutoGenerateColumns="false" ShowFooter="false"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0"
                                            HeaderStyle-BackColor="#495057" HeaderStyle-ForeColor="White">
                                            <Columns>
                                                <asp:BoundField DataField="User_ID" HeaderText="Sent By" />
                                                <asp:BoundField DataField="Sent_To" HeaderText="Sent To" />
                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm:ss}" DataField="Sent_Date"
                                                    HeaderText="Sent Date" />
                                                <asp:BoundField DataField="Sent_Comments" HeaderText="Comment" ControlStyle-CssClass="Charactor" />
                                            </Columns>
                                        </asp:GridView>
                                    </ContentTemplate>
                                </asp:UpdatePanel>

                                <div class="mt-3">
                                    <asp:DataGrid ID="dgMRRDetail2" runat="server" Width="100%" DataKeyField="Transaction_ID"
                                        AutoGenerateColumns="False" ShowFooter="True" PageSize="25" AllowSorting="True"
                                        CssClass="hashoo-table table table-bordered table-hover mb-0"
                                        HeaderStyle-BackColor="#495057" HeaderStyle-ForeColor="White">
                                        <Columns>
                                            <asp:TemplateColumn HeaderText="Issue ID">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnIssueRef" Text='<%#Container.DataItem("Transaction_ID")%>'
                                                        runat="server" CommandName="Click">
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateColumn>
                                            <asp:TemplateColumn HeaderText="Transaction">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnDocument" Text='<%#Container.DataItem("Document_Name")%>'
                                                        runat="server" CommandName="Click">
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateColumn>
                                        </Columns>
                                    </asp:DataGrid>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script type="text/javascript">
        function NavigatePage() {
            window.location.href = 'javascript:history.go(-1)';
        }
        function IAmSelected(source, eventArgs) {
            document.getElementById('ctl00_BodyContentPlaceHolder_gvItemDetail_ctl03_hdnItemCode').value = eventArgs.get_value();
        }
        function ServiceSelected(source, eventArgs) {
            document.getElementById('ctl00_BodyContentPlaceHolder_hdnServiceCode').value = eventArgs.get_value();
        }
    </script>

    <%--        </ContentTemplate>
    </asp:UpdatePanel>--%>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="head">

    <style type="text/css">
        .style1 {
            width: 50%;
        }
    </style>

    <script type="text/javascript">

        function SelectedValue(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnRequired.ClientID%>');
            DepCode.value = evalue;
            var name = source._element.value.split(' | ');
            DepCode.value = name[0].trim();
            source._element.value = name[1].trim();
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

        function SelectedItemID(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnItemID.ClientID%>');
            DepCode.value = evalue;

            var name = source._element.value.split(' | ');
            $("#hdnItemID").val(name[0].trim());
            DepCode.value = name[0].trim();
            console.log(DepCode);
            source._element.value = name[1].trim();
        }

        function cancelClick() {
            $find('modalbehaviorIR').hide();
        }

        function PRcancelClick() {
            $find('PRCloneBehavior').hide();
        }

        function OnselectedValueDisplayintextbox(s, e) {

            var GetHideValue = $("#<%=txtItemsID.ClientID%>").val();

            if (s.checked == true) {
                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                if (GetHideValue != "") {

                    $("#<%=txtItemsID.ClientID%>").val(GetHideValue + "," + GetSelectedValue);
                }
                else {
                    $("#<%=txtItemsID.ClientID%>").val(GetSelectedValue);

                }
            }
            else if (s.checked == false) {

                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;

                var RemoveValue = GetHideValue.replace(GetSelectedValue, '');
                $("#<%=txtItemsID.ClientID%>").val(RemoveValue);

            }
    }

    function SelectedPRID(AMRID) {
        $("#<%=txthdnIRID.ClientID%>").val(AMRID);
    }


    function OnClick(e) {

        var GetHideValue = $("#<%=ClientTxt.ClientID%>").val();

        var GetSelectedValue = e.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
        $("#<%=ClientTxt.ClientID%>").val(GetSelectedValue);
    }




    //$(function add(ctrl) {
    //    $("[id*=txtItemQuantityEdit]").val("0");
    //    //Check whether Quantity value is valid Float number.
    //    var quantity = parseFloat($.trim($(this).val()));
    //    if (isNaN(quantity)) {
    //        quantity = 0;
    //    }

    //    //Update the Quantity TextBox.
    //    $(this).val(quantity);

    //    //Calculate and update Row Total.
    //    var row = $(this).closest("tr");
    //    $("[id*=lblTotalPrice]", row).html(parseFloat($(".lblUnitPrice", row).html()) * parseFloat($(this).val()));

    //    //Calculate and update Grand Total.
    //    var grandTotal = 0;
    //    $("[id*=lblTotalPrice]").each(function () {
    //        grandTotal = grandTotal + parseFloat($(this).html());
    //    });
    //    alert(grandTotal.toString());
    //    //$("[id*=lblGrandTotal]").html(grandTotal.toString());
    //});


    //function add(ctrl) {
    //    var table = $("#MainContent_GridView1");
    //    table.find('tr').each(function () {
    //        var Qty = $('input[title="Qty"]').val();
    //        var unit = $('input[title="Unit"]').val();
    //        var tot = Qty * unit;
    //        $('input[title="Total"]').val(tot);
    //    });
    function add(ctrl) {
        var qty = 0;
        var TotalPrice = 0;
        var unitprice = 0;
        var grid = document.getElementById("<%= gvItemDetail.ClientID%>");
        for (var i = 0; i < grid.rows.length - 2; i++) {
            var txtqty = $("input[id*=txtItemQuantityEdit]")
            var lblUnitPrice = $("input[id*=lblUnitPrice]")
            var witoutcommaunitprice = lblUnitPrice[i].value.replace(/,/g, '');

            if (txtqty[i].value != "0") {
                var gQty = txtqty[i].value
                qty = qty + parseFloat(gQty)
                unitprice = unitprice + parseFloat(witoutcommaunitprice)
                $("input[id*=lblTotalPrice]")[i].value = (parseFloat(gQty) * parseFloat(witoutcommaunitprice)).toFixed(2)
                TotalPrice = TotalPrice + parseFloat((parseFloat(gQty) * parseFloat(witoutcommaunitprice)).toFixed(2))

            }
            else {
                $("input[id*=lblTotalPrice]")[i].value = 0;
            }
        }
        $('#<%=llblToal.ClientID%>').html(qty);
        $('#<%=bltotalprice.ClientID%>').html(parseFloat(TotalPrice.toFixed(2)));
    }


    //if (GridView1.SelectedIndex == i)
    //{
    //    LinkButton lb = (LinkButton) GridView1.Rows[i].Cells[0].Controls[0];



    //}

        <%--var Qty = $('#<%=llblToal.ClientID%>').html();
            var TotalValue = $('#<%=bltotalprice.ClientID%>').html();
        var requestqty = ctrl.value; //for request qty
        var row = ctrl.parentNode.parentNode //for gridview row
        var uprice = row.cells[6].children[0]; // for unit price
        var totprice = row.cells[7].children[0]; // for total price
        totprice.innerText = Number(Math.round(requestqty * uprice.innerText + 'e2') + 'e-2'); // for setting the total value
            if (Qty != "") {

                Qty = parseFloat(Qty) + parseFloat(requestqty)
                TotalValue = parseFloat(TotalValue) + parseFloat(totprice.innerText)
            }
            else {
                Qty = requestqty
                TotalValue = totprice.innerText
            }
            $('#<%=llblToal.ClientID%>').html(Qty);
        $('#<%=bltotalprice.ClientID%>').html(TotalValue);--%>
        //}
    </script>

</asp:Content>