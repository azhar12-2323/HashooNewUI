<%@ Page Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true"
    EnableEventValidation="true" CodeFile="AdministrativeMaterialRequest.aspx.vb" MaintainScrollPositionOnPostback="true"
    Inherits="AdministrativeMaterialRequest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Self-contained styling: no external CSS / Bootstrap needed. Everything is scoped under .pr-ui -->
    <style>
        .pr-ui, .pr-ui * { box-sizing: border-box; }
        .pr-ui { font-family: "Segoe UI", Roboto, Arial, sans-serif !important; font-size: 14px; color: #212529; padding: 16px 20px; }

        /* ---- grid ---- */
        .pr-ui .row { display: flex; flex-wrap: wrap; margin-left: -12px; margin-right: -12px; }
        .pr-ui .row > [class*="col-"] { flex: 0 0 100%; max-width: 100%; padding-left: 12px; padding-right: 12px; }
        .pr-ui .row > .col-12 { flex: 0 0 100%; max-width: 100%; }
        @media (min-width: 768px) {
            .pr-ui .row > .col-md-1 { flex: 0 0 8.3333%; max-width: 8.3333%; }
            .pr-ui .row > .col-md-2 { flex: 0 0 16.6667%; max-width: 16.6667%; }
            .pr-ui .row > .col-md-3 { flex: 0 0 25%; max-width: 25%; }
            .pr-ui .row > .col-md-4 { flex: 0 0 33.3333%; max-width: 33.3333%; }
            .pr-ui .row > .col-md-5 { flex: 0 0 41.6667%; max-width: 41.6667%; }
            .pr-ui .row > .col-md-6 { flex: 0 0 50%; max-width: 50%; }
            .pr-ui .row > .col-md-9 { flex: 0 0 75%; max-width: 75%; }
            .pr-ui .row > .col-md-12 { flex: 0 0 100%; max-width: 100%; }
        }
        @media (min-width: 992px) { .pr-ui .row > .col-lg-11 { flex: 0 0 91.6667%; max-width: 91.6667%; } }
        @media (min-width: 1200px) { .pr-ui .row > .col-xl-10 { flex: 0 0 83.3333%; max-width: 83.3333%; } }
        .pr-ui .mx-auto { margin-left: auto; margin-right: auto; }

        /* ---- utilities ---- */
        .pr-ui .mb-0 { margin-bottom: 0 !important; }
        .pr-ui .mb-1 { margin-bottom: 4px !important; }
        .pr-ui .mb-3 { margin-bottom: 16px !important; }
        .pr-ui .mb-4 { margin-bottom: 24px !important; }
        .pr-ui .mt-4 { margin-top: 24px !important; }
        .pr-ui .me-2 { margin-right: 8px !important; }
        .pr-ui .d-flex { display: flex; }
        .pr-ui .gap-2 { gap: 8px; }
        .pr-ui .text-center { text-align: center; }
        .pr-ui .text-danger { color: #dc3545 !important; }
        .pr-ui .text-muted { color: #6c757d !important; }
        .pr-ui .small { font-size: 80%; }
        .pr-ui .fw-bold { font-weight: 600; }
        .pr-ui .p-4 { padding: 24px; }
        .pr-ui .form-label { font-weight: 600; }
        .pr-ui .form-control-plaintext { display: block; padding: 6px 0; color: #0d4f9e; font-size: 13px; }
        .pr-ui .error { color: #dc3545; font-size: 12px; }

        /* ---- page header ---- */
        .pr-ui .hashoo-page-header { position: relative; text-align: center; margin: 0 0 16px 0; }
        .pr-ui .hashoo-page-header > div:last-child { position: absolute; right: 8px; top: 4px; }
        .pr-ui .hashoo-page-title { font-size: 20px !important; font-weight: 700 !important; color: #333 !important; margin: 0 0 4px 0 !important; line-height: 1.3 !important; font-family: inherit !important; }
        .pr-ui .hashoo-page-subtitle { font-size: 11px !important; color: #6c757d !important; margin: 0 !important; }

        /* ---- cards ---- */
        .pr-ui .hashoo-card { background: #fff; border: 1px solid #e6e9ee; border-radius: 8px; box-shadow: 0 1px 3px rgba(0, 0, 0, 0.06); margin-bottom: 16px; }
        .pr-ui .hashoo-card-body { padding: 20px; }
        .pr-ui .pr-label { margin-bottom: 8px; font-size: 14px; color: #212529 !important; font-weight: 600 !important; display: block; }

        /* ---- inputs ---- */
        .pr-ui .hashoo-form-control {
            display: block; width: 100%; height: 34px !important; padding: 6px 12px !important;
            border: 1px solid #ced4da !important; border-radius: 4px !important; background-color: #fff;
            color: #212529 !important; font-size: 13px !important; font-family: inherit; line-height: 1.4; box-shadow: none !important;
        }
        .pr-ui textarea.hashoo-form-control { height: auto !important; resize: vertical; }
        .pr-ui select.hashoo-form-control {
            -webkit-appearance: none; -moz-appearance: none; appearance: none; padding-right: 32px !important;
            background-image: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' fill='none' stroke='%23333' stroke-width='2'/%3E%3C/svg%3E");
            background-repeat: no-repeat; background-position: right 10px center;
        }
        .pr-ui .hashoo-form-control:focus { border-color: #0b6fd6 !important; outline: 0; box-shadow: 0 0 0 2px rgba(11, 111, 214, 0.15) !important; }
        .pr-ui .hashoo-form-control:disabled, .pr-ui .hashoo-form-control[readonly] { background-color: #e9ecef !important; }
        .pr-ui .calendar-input-group { display: flex; align-items: center; width: 70%; }
        .pr-ui .calendar-input-group .hashoo-form-control { flex: 1; border-top-right-radius: 0 !important; border-bottom-right-radius: 0 !important; }
        .pr-ui .calendar-icon-btn { display: flex; align-items: center; justify-content: center; height: 34px; padding: 0 8px; border: 1px solid #ced4da; border-left: 0; border-radius: 0 4px 4px 0; background: #f8f9fa; }
        .pr-ui .calendar-icon-btn img { width: 16px; height: 16px; cursor: pointer; }
        .pr-ui input[type="radio"], .pr-ui input[type="checkbox"] { margin-right: 4px; }

        /* ---- all action buttons: consistent blue gradient like Approvals / Routing ---- */
        .pr-ui .hashoo-btn,
        .pr-ui input[type="submit"],
        .pr-ui input[type="button"],
        .pr-ui button:not(.nav-link),
        .pr-ui .hashoo-tabs .nav-link,
        .pr-ui a[id*="btnItemAdd"],
        .pr-ui a[id*="btnItemDel"],
        .pr-ui a[id*="btnAttachmentAdd"],
        .pr-ui a[id*="btnAttachmentDel"] {
            display: inline-block;
            border: 0 !important;
            border-radius: 20px !important;
            padding: 7px 18px !important;
            font-family: inherit !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            line-height: 1.4 !important;
            color: #ffffff !important;
            text-decoration: none !important;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.15) !important;
            cursor: pointer !important;
            height: auto !important;
            width: auto !important;
            opacity: 1 !important;
            background: linear-gradient(180deg, #1e90ff 0%, #0a6fdc 55%, #0058c2 100%) !important;
            background-color: #0a6fdc !important;
            box-shadow: 0 2px 4px rgba(0, 88, 194, 0.25) !important;
            transition: background 0.15s ease, box-shadow 0.15s ease;
        }

        .pr-ui .hashoo-btn:hover,
        .pr-ui input[type="submit"]:hover,
        .pr-ui input[type="button"]:hover,
        .pr-ui button:not(.nav-link):hover,
        .pr-ui .hashoo-tabs .nav-link:hover,
        .pr-ui a[id*="btnItemAdd"]:hover,
        .pr-ui a[id*="btnItemDel"]:hover,
        .pr-ui a[id*="btnAttachmentAdd"]:hover,
        .pr-ui a[id*="btnAttachmentDel"]:hover {
            filter: none !important;
            color: #ffffff !important;
            background: linear-gradient(180deg, #1580ee 0%, #0860c4 55%, #004aa6 100%) !important;
            box-shadow: 0 3px 6px rgba(0, 88, 194, 0.35) !important;
        }

        .pr-ui input[type="submit"]:disabled,
        .pr-ui input[type="button"]:disabled,
        .pr-ui button:disabled {
            opacity: 0.55 !important;
            cursor: not-allowed !important;
        }

        /* ---- tabs ---- */
        .pr-ui .hashoo-tabs { display: flex; flex-wrap: wrap; gap: 8px; list-style: none; margin: 0 0 16px 0; padding: 0 0 10px 0; border-bottom: 1px solid #d9dde3; }
        .pr-ui .hashoo-tabs .nav-item { margin: 0; padding: 0; list-style: none; }
        .pr-ui .hashoo-tabs .nav-link { padding: 6px 16px !important; }
        .pr-ui .hashoo-tabs .nav-link.active {
            background: linear-gradient(180deg, #0a6fdc 0%, #0058c2 55%, #00449a 100%) !important;
            box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.25) !important;
        }
        .pr-ui .tab-content > .tab-pane { display: none; }
        .pr-ui .tab-content > .tab-pane.active { display: block; }

        /* ---- tables ---- */
        .pr-ui .table { width: 100%; border-collapse: collapse; margin: 0; }
        .pr-ui .table th, .pr-ui .table td { border: 1px solid #dee2e6; padding: 8px 10px; text-align: left; vertical-align: middle; font-size: 13px; }
        .pr-ui .table th { text-align: center; font-weight: 600; }
        .pr-ui .table-hover tbody tr:hover td { background: #f5f8fc; }
        .pr-ui .hashoo-table-wrapper { background: #fff; }

        /* ---- modal popups (class / attribute selectors because ASP.NET prefixes IDs) ---- */
        .Popup_AZ {
            display: none !important; width: 95% !important; max-width: 1600px !important; min-width: 1200px !important;
            height: auto !important; max-height: 90vh !important; overflow-x: auto !important; overflow-y: auto !important;
            position: fixed !important; top: 50% !important; left: 50% !important; transform: translate(-50%, -50%) !important;
            z-index: 100001 !important; background: white !important;
        }
        .Popup_AZ[style*="display: block"], .Popup_AZ[style*="visibility: visible"] { display: block !important; }
        .Background_AZ { background-color: rgba(0, 0, 0, 0.5) !important; position: fixed !important; top: 0 !important; left: 0 !important; width: 100% !important; height: 100% !important; z-index: 100000 !important; }
        .Popup_AZ .Item-Dailog-content-header { display: flex !important; justify-content: space-between !important; align-items: center !important; padding: 15px 20px !important; border-bottom: 1px solid #ddd !important; flex-wrap: wrap !important; width: 100% !important; background: #f8f9fa !important; }
        .Popup_AZ .Item-Dailog-content-header > div { width: auto !important; margin: 0 !important; position: relative !important; }
        .Popup_AZ .AHSearchWrapper { margin: 0 !important; width: auto !important; display: flex !important; gap: 10px !important; align-items: center !important; position: relative !important; }
        .pr-modal-body { display: flex; gap: 20px; padding: 0 20px 20px 20px; }
        .pr-modal-categories { width: 250px; min-width: 250px; height: 500px; overflow: auto; border-right: 1px solid #e0e0e0; }
        .pr-modal-items { flex: 1; overflow: auto; max-height: 500px; }
        .pr-modal-items table { width: 100%; }

        /* ---- approvals ---- */
        #dvApprovalSignatures .row.mb-3 { padding: 12px 0; border-bottom: 1px solid #e9ecef; margin-left: 0; margin-right: 0; align-items: center; }
        #dvApprovalSignatures .hashoo-form-control { width: 100% !important; max-width: 100% !important; }
        #dvApprovalSignatures .d-flex.gap-2 > * { flex: 1; }
    </style>

    <style>
        .pr-label {
            margin-bottom: 10px;
            font-size: 16px;
            color: #212529 !important;
            font-weight: 600 !important;
            display: block;
        }

        /* ---- Modal popups (class / attribute selectors because ASP.NET prefixes IDs) ---- */
        .Popup_AZ {
            display: none !important;
            width: 95% !important;
            max-width: 1600px !important;
            min-width: 1200px !important;
            height: auto !important;
            max-height: 90vh !important;
            overflow-x: auto !important;
            overflow-y: auto !important;
            position: fixed !important;
            top: 50% !important;
            left: 50% !important;
            transform: translate(-50%, -50%) !important;
            z-index: 100001 !important;
            background: white !important;
        }

            .Popup_AZ[style*="display: block"],
            .Popup_AZ[style*="visibility: visible"] {
                display: block !important;
            }

        .Background_AZ {
            background-color: rgba(0, 0, 0, 0.5) !important;
            position: fixed !important;
            top: 0 !important;
            left: 0 !important;
            width: 100% !important;
            height: 100% !important;
            z-index: 100000 !important;
        }

        .Popup_AZ .Item-Dailog-content-header {
            display: flex !important;
            justify-content: space-between !important;
            align-items: center !important;
            padding: 15px 20px !important;
            border-bottom: 1px solid #ddd !important;
            flex-wrap: wrap !important;
            width: 100% !important;
            background: #f8f9fa !important;
        }

            .Popup_AZ .Item-Dailog-content-header > div {
                width: auto !important;
                margin: 0 !important;
                position: relative !important;
            }

        .Popup_AZ .AHSearchWrapper {
            margin: 0 !important;
            width: auto !important;
            display: flex !important;
            gap: 10px !important;
            align-items: center !important;
            position: relative !important;
        }

        .pr-modal-body {
            display: flex;
            gap: 20px;
            padding: 0 20px 20px 20px;
        }

        .pr-modal-categories {
            width: 250px;
            min-width: 250px;
            height: 500px;
            overflow: auto;
            border-right: 1px solid #e0e0e0;
        }

        .pr-modal-items {
            flex: 1;
            overflow: auto;
            max-height: 500px;
        }

            .pr-modal-items table {
                width: 100%;
            }

        /* ---- Approval section ---- */
        #dvApprovalSignatures .row.mb-3 {
            padding: 12px 0;
            border-bottom: 1px solid #e9ecef;
            margin-left: 0;
            margin-right: 0;
            align-items: center;
        }

        #dvApprovalSignatures .hashoo-form-control {
            width: 100% !important;
            max-width: 100% !important;
        }

        #dvApprovalSignatures .d-flex.gap-2 > * {
            flex: 1;
        }

        .hashoo-tab-content .tab-pane.active > .hashoo-card {
            margin-bottom: 0 !important;
        }

        #prTabsContent {
            margin-bottom: 0 !important;
        }
    </style>

    <style type="text/css">
        /* Purchase Order visual alignment — scoped to Purchase Request only */
        .pr-ui { padding: 0; }
        .pr-ui .hashoo-page-header { text-align: left; display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .pr-ui .hashoo-page-header > div:last-child { position: static; }
        .pr-ui .row > .col-lg-11.col-xl-10 { flex: 0 0 100%; max-width: 100%; }
        .pr-ui .row { margin-left: -15px; margin-right: -15px; }
        .pr-ui .row > [class*="col-"] { padding-left: 15px; padding-right: 15px; min-width: 0; }
        .pr-ui .row.mb-4 { margin-bottom: 16px !important; }
        .pr-ui .pr-label { font-size: 14px !important; color: #333 !important; margin-bottom: 8px; }
        .pr-ui .hashoo-form-control { width: 100% !important; max-width: 100% !important; height: auto !important; min-height: 34px; padding: 8px 12px !important; font-size: 14px !important; line-height: 1.5; color: #495057 !important; }
        .pr-ui .calendar-input-group { width: 100%; }
        .pr-ui .calendar-icon-btn { height: 39px; }
        .pr-ui .hashoo-btn, .pr-ui input[type="submit"], .pr-ui input[type="button"], .pr-ui button:not(.nav-link), .pr-ui .hashoo-tabs .nav-link,
        .pr-ui a[id*="btnItemAdd"], .pr-ui a[id*="btnItemDel"], .pr-ui a[id*="btnAttachmentAdd"], .pr-ui a[id*="btnAttachmentDel"] {
            padding: 6px 16px !important; font-size: 12px !important; font-weight: 700 !important; line-height: 1.4 !important;
            border-radius: 20px !important; width: auto !important; height: auto !important; min-height: 0 !important; min-width: 0 !important;
        }
        html body .pr-ui ul#prTabs.nav-tabs { gap: 8px !important; margin-bottom: 14px !important; padding-bottom: 10px !important; border-bottom: 1px solid #d9dde3 !important; background: transparent !important; }
        html body .pr-ui ul#prTabs li.nav-item { margin: 0 !important; border: none !important; }
        html body .pr-ui ul#prTabs li.nav-item .nav-link { margin: 0 !important; }
        .pr-ui #prTabsContent { margin-top: 0 !important; }
    </style>


    <div class="hashoo-main-content pr-ui">
        <div class="hashoo-container">

            <asp:UpdatePanel ID="upMain" runat="server">
                <ContentTemplate>

                    <!-- Page Header -->
                    <div class="hashoo-page-header">
                        <div>
                            <h4 class="hashoo-page-title mb-1">Purchase Request</h4>
                            <p class="hashoo-page-subtitle mb-0">Fields marked with <span class="text-danger">*</span> are mandatory</p>
                        </div>
                        <div>
                            <div style="display: none">
                                <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
                            </div>
                            <asp:Button ID="btnPRTemplateClone" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Clone PR"
                                UseSubmitBehavior="false" CausesValidation="false" OnClick="btnPRTemplateClone_Click" />
                        </div>
                    </div>

                    <!-- Clone PR modal -->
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
                                            TargetControlID="txtPRItemSearch" CompletionListElementID="Div4" CompletionInterval="0"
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
                                    <div id="Div4" style="width: 290px !important;">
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
                                <asp:GridView ID="gvPrClone" EmptyDataText="No PR is available." DataKeyNames="Administrative_Material_Requisition_ID" AutoGenerateColumns="false" runat="server" SkinID="WithOutPaging">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:RadioButton ID="rbdPRIds" ClientIDMode="Static" AutoPostBack="true" GroupName="Fruits" runat="server" OnCheckedChanged="rbdPRIds_CheckedChanged" Checked='<%# Container.DataItem("Status_ID") %>' onchange='<%# "SelectedPRID(" + Container.DataItem("Administrative_Material_Requisition_ID").ToString() + ")"%>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField HeaderText="PR ID" DataField="Transaction_ID" />
                                        <asp:BoundField HeaderText="Major Group Category" DataField="SecondLevelCategoryName" />
                                        <asp:BoundField HeaderText="PR Date" DataFormatString="{0:dd/MM/yyyy}" DataField="Prepared_Date" />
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

                    <!-- ===================== Main Form Card ===================== -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <div style="margin-bottom: 12px;">
                                        <asp:Label ID="lblerror" runat="server" CssClass="error"></asp:Label>
                                    </div>

                                    <!-- Hidden fields -->
                                    <div style="display: none">
                                        <asp:TextBox ID="txthdnApprovalSequence" runat="server" Style="display: none;"></asp:TextBox>
                                        <asp:TextBox ID="txtApprovals" runat="server" Style="display: none;"></asp:TextBox>
                                        <asp:TextBox ID="txthdnPRID" runat="server" Style="display: none;"></asp:TextBox>

                                        <asp:HiddenField ID="hdnDepartmentCode" runat="server" />
                                        <asp:HiddenField ID="hdnItemID" runat="server" />
                                        <asp:HiddenField ID="hdnItemSearch" runat="server" />

                                        <asp:Label ID="isCheckedValueOpexnCapex" runat="server"> </asp:Label>
                                        <asp:Label ID="isCheckedbudgetnnonBudgeted" runat="server"></asp:Label>
                                        <asp:TextBox ID="txtTotalValue" runat="server"></asp:TextBox>
                                        <asp:RadioButton ID="IsthislastApproval" runat="server"></asp:RadioButton>
                                        <asp:TextBox ID="Prepare_By_Employee_ID" runat="server"></asp:TextBox>
                                    </div>
                                    <asp:Label ID="IsBudgtedornonBudgeted" runat="server" Visible="false"></asp:Label>

                                    <!-- Row 1: PR ID / Version -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <asp:Label ID="lblRequestReferenceID" CssClass="form-label pr-label" Visible="False" runat="server"> PR ID <span class="text-danger">*</span> </asp:Label>
                                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" Visible="false" ReadOnly="True" Style="width: 70%; display: block;"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvTransactionID" runat="server" CssClass="text-danger small"
                                                        ControlToValidate="txtTransactionID" ErrorMessage="Transaction ID is required!"
                                                        Display="Dynamic" Enabled="False">*</asp:RequiredFieldValidator>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="col-md-6">
                                            <asp:Label ID="lblVersion" Text="Version" runat="server" CssClass="form-label pr-label"></asp:Label>
                                            <asp:Label ID="txtVersion" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                        </div>
                                    </div>

                                    <!-- Row 2: Property, PR Date -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">Property</label>
                                            <asp:Label ID="lblProperty" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                            <div style="display: none">
                                                <asp:Label ID="lblPropertyID" runat="server"> </asp:Label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">PR Date <span class="text-danger">*</span></label>
                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtTransactionDate" runat="server" CssClass="hashoo-form-control" ReadOnly="True"
                                                        MaxLength="10" Style="width: 70%; display: block;"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Row 3: Request by Department, Required Date -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">Request by Department</label>
                                            <asp:Label ID="lblDepartment" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                            <div style="display: none">
                                                <asp:Label ID="lblDepartmentID" runat="server"> </asp:Label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">Required Date <span class="text-danger">*</span></label>
                                            <asp:UpdatePanel ID="upRequriedDate" runat="server">
                                                <ContentTemplate>
                                                    <div class="calendar-input-group">
                                                        <asp:TextBox ID="txtMaterialRequiredDate" Enabled="false" runat="server" CssClass="hashoo-form-control" AutoPostBack="true" OnTextChanged="txtMaterialRequiredDate_TextChanged"></asp:TextBox>
                                                        <asp:CalendarExtender ID="txtMaterialRequiredDate_CalendarExtender" CssClass="MyCalendar" Format="dd/MM/yyyy" OnClientDateSelectionChanged="checkDate"
                                                            runat="server" Enabled="True" TargetControlID="txtMaterialRequiredDate" PopupButtonID="imgMaterialRequiredDate">
                                                        </asp:CalendarExtender>
                                                        <span class="calendar-icon-btn">
                                                            <asp:Image ID="imgMaterialRequiredDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                        </span>
                                                    </div>
                                                    <asp:RegularExpressionValidator ID="revMaterialRequiredDate" runat="server" ControlToValidate="txtMaterialRequiredDate" CssClass="text-danger small" Display="Dynamic"
                                                        ErrorMessage="Please Enter a valid date in the format (dd/mm/yyyy)" ValidationGroup="Save" ValidationExpression="(((0|1)[0-9]|2[0-9]|3[0-1])\/(0[1-9]|1[0-2])\/((19|20)\d\d))$"></asp:RegularExpressionValidator>
                                                    <asp:RequiredFieldValidator ID="rfvMaterialRequiredDate" runat="server" ControlToValidate="txtMaterialRequiredDate"
                                                        ErrorMessage="Required Date is required." CssClass="text-danger small" Display="Dynamic" EnableClientScript="true" ValidationGroup="AddItem"></asp:RequiredFieldValidator>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Row 4: Request for Department -->
                                    <div class="row mb-4">
                                        <div class="col-md-4">
                                            <label class="form-label pr-label">Request for Department <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="txtDepartment" runat="server" CssClass="hashoo-form-control" AutoPostBack="true" OnTextChanged="txtDepartment_TextChanged" MaxLength="50" TabIndex="10" Style="width: 70%; display: block;" placeholder="Enter or search department"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvDepartment" runat="server" ControlToValidate="txtDepartment"
                                                ErrorMessage="Request for Department is required." CssClass="text-danger small" Display="Dynamic" EnableClientScript="true" ValidationGroup="AddItem"></asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="acedepartment" runat="server" ServiceMethod="GetDepartmentList"
                                                TargetControlID="txtDepartment" CompletionListElementID="Div3" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedDeptCode">
                                            </asp:AutoCompleteExtender>
                                            <div id="Div3"></div>
                                        </div>
                                    </div>

                                    <!-- Row 5: Catalogue, Expenditure Type -->
                                    <div class="row mb-4">
                                        <div class="col-md-2">
                                            <label class="form-label pr-label">
                                                <asp:Label ID="lblIscatalogue" Text="Catalogue" runat="server"></asp:Label>
                                            </label>
                                        </div>
                                        <div class="col-md-1">
                                            <asp:RadioButton ID="rdbListedItems" Text="Yes" runat="server" GroupName="A"
                                                AutoPostBack="True" Visible="True" OnCheckedChanged="rdbListedItems_CheckedChanged1" />
                                        </div>
                                        <div class="col-md-1">
                                            <asp:RadioButton ID="rdbUnListedItems" Text="No" runat="server" GroupName="A"
                                                AutoPostBack="True" Visible="True" OnCheckedChanged="rdbUnListedItems_CheckedChanged1" />
                                        </div>
                                        <div class="col-md-2"></div>
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">Expenditure Type <span class="text-danger">*</span></label>
                                            <asp:UpdatePanel ID="Ajaxpanel9" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlExpenseType" OnSelectedIndexChanged="ddlExpenseType_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="hashoo-form-control" Style="width: 80%; display: block;">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                    <!-- Row 6: PR Type, Contract PR, Budgeted -->
                                    <div class="row mb-4">
                                        <div class="col-md-4">
                                            <label class="form-label pr-label">PR Type <span class="text-danger">*</span></label>
                                            <asp:DropDownList ID="ddlPRType" AutoPostBack="True" runat="server" CssClass="hashoo-form-control" Enabled="false" OnSelectedIndexChanged="ddlPRType_SelectedIndexChanged" Style="width: 80%; display: block;">
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvddlPRType" runat="server" ControlToValidate="ddlPRType"
                                                ErrorMessage="PR Type is required." CssClass="text-danger small" Display="Dynamic" EnableClientScript="true" ValidationGroup="AddItem"></asp:RequiredFieldValidator>

                                            <asp:DropDownList ID="ddlCERType" AutoPostBack="True" runat="server" CssClass="hashoo-form-control" Visible="false" Style="width: 80%; display: block;">
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvddlCERType" runat="server" ControlToValidate="ddlCERType"
                                                ErrorMessage="CER Type is required." CssClass="text-danger small" Display="Dynamic" EnableClientScript="true" ValidationGroup="AddItem"></asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-md-2">
                                            <asp:CheckBox ID="chkContractPR" runat="server" Text="Contract PR" OnCheckedChanged="chkContractPR_CheckedChanged" AutoPostBack="true"></asp:CheckBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">
                                                <asp:Label ID="lblBudgeted" runat="server" Text="Budgeted" Visible="false"></asp:Label>
                                            </label>
                                            <asp:CheckBox ID="rbdisbudgted" runat="server" Enabled="false" Visible="false"></asp:CheckBox>
                                        </div>
                                    </div>

                                    <!-- Row 7: Status, Closed -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">
                                                <asp:Label ID="lblStatus" runat="server"> Status <span class="text-danger">*</span> </asp:Label>
                                            </label>
                                            <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" Enabled="false" Style="width: 80%; display: block;">
                                                    </asp:DropDownList>
                                                    <asp:RequiredFieldValidator ID="rfvStatus" runat="server" ControlToValidate="ddlStatus" CssClass="text-danger small" Display="Dynamic" EnableViewState="False" ErrorMessage="Status is required!">*</asp:RequiredFieldValidator>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label pr-label">
                                                <asp:Label ID="isClosed" runat="server" Text="Closed" Visible="false"> </asp:Label>
                                            </label>
                                            <asp:UpdatePanel ID="UpdatePanel35" runat="server">
                                                <ContentTemplate>
                                                    <asp:CheckBox ID="chkIsClosed" runat="server" Enabled="false" Visible="false" AutoPostBack="true" OnCheckedChanged="chkIsClosed_CheckedChanged"></asp:CheckBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- ===================== Subject Card ===================== -->
                    <div class="row mb-3">
                        <div class="col-12" style="max-width: 100% !important;">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <div class="row mb-4">
                                        <div class="col-md-12">
                                            <label class="form-label pr-label">Subject</label>
                                            <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtComment" runat="server" CssClass="hashoo-form-control" Enabled="True" TextMode="MultiLine" Rows="3" Style="width: 100% !important; max-width: 100% !important;" placeholder="Enter subject"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- ===================== Tabs ===================== -->
                    <div class="row mb-0">
                        <div class="col-12">

                            <ul class="nav nav-tabs hashoo-tabs" id="prTabs" role="tablist">
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link active" id="items-tab" data-pr-target="#items" type="button" role="tab" aria-controls="items" aria-selected="true">
                                        Item / Article Detail
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="approvals-tab" data-pr-target="#approvals" type="button" role="tab" aria-controls="approvals" aria-selected="false">
                                        Approvals
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="routing-tab" data-pr-target="#routing" type="button" role="tab" aria-controls="routing" aria-selected="false">
                                        Routing
                                    </button>
                                </li>
                            </ul>

                            <div class="tab-content hashoo-tab-content" id="prTabsContent">

                                <!-- ============ Items tab ============ -->
                                <div class="tab-pane fade show active" id="items" role="tabpanel" aria-labelledby="items-tab">
                                    <div class="hashoo-card" style="margin-bottom: 0 !important;">
                                        <div class="hashoo-card-body" style="padding-bottom: 20px !important;">

                                            <asp:Panel ID="pnlCollapsible_ISDetails" runat="server"></asp:Panel>
                                            <asp:Panel ID="pnlItemServiceDetails" runat="server">

                                                <!-- Perishable (hidden by default) -->
                                                <div class="row mb-3">
                                                    <div class="col-md-12">
                                                        <asp:UpdatePanel ID="UpdatePanel41" runat="server">
                                                            <ContentTemplate>
                                                                <asp:Label ID="lblPerishable" runat="server" Text="Show Perishable Article" Visible="false" CssClass="form-label"></asp:Label>
                                                                <asp:CheckBox ID="chkbx_IsPerishable" Visible="false" AutoPostBack="true" OnCheckedChanged="chkbx_IsPerishable_CheckedChanged" runat="server" />
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>

                                                <!-- Search item -->
                                                <div class="row mb-4">
                                                    <div class="col-md-12">
                                                        <asp:Label ID="lblAddItem" runat="server" Text="Search Item / Article" CssClass="form-label fw-bold text-dark" Style="margin-bottom: 10px; font-size: 16px; display: block;"></asp:Label>
                                                        <div class="d-flex gap-2">
                                                            <asp:TextBox ID="txtItemSearch" placeholder="Search by Item / Article Name" runat="server" CssClass="hashoo-form-control" Style="flex: 1;"></asp:TextBox>
                                                            <asp:Button ID="btnSearchItem" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item" OnClick="btnSearchItem_Click" Style="white-space: nowrap;" />
                                                        </div>
                                                        <asp:AutoCompleteExtender ID="aceItemSearch" runat="server" ServiceMethod="GetItemName"
                                                            TargetControlID="txtItemSearch" CompletionListElementID="DivItemSearch" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="500" UseContextKey="false" OnClientItemSelected="SelectedItemCode">
                                                        </asp:AutoCompleteExtender>
                                                        <div id="DivItemSearch"></div>
                                                    </div>
                                                </div>

                                                <!-- Major group category -->
                                                <div class="row mb-4">
                                                    <div class="col-md-12">
                                                        <label class="form-label pr-label">Major Group Category</label>
                                                        <div class="d-flex gap-2">
                                                            <asp:DropDownList ID="SecondLevelCategory" AutoPostBack="True" runat="server" OnSelectedIndexChanged="SecondLevelCategory_SelectedIndexChanged" CssClass="hashoo-form-control" Style="flex: 1;">
                                                            </asp:DropDownList>
                                                            <asp:Button ID="AddItems" runat="server" Text="Pick Items by Major Group" UseSubmitBehavior="false" CausesValidation="true" ValidationGroup="AddItem" OnClick="AddItems_Click" CssClass="hashoo-btn hashoo-btn-primary" Style="white-space: nowrap;" />
                                                        </div>
                                                        <asp:RequiredFieldValidator ID="rfvsecondlevel" runat="server" ControlToValidate="SecondLevelCategory"
                                                            ErrorMessage="Major Group Category is required." CssClass="text-danger small" Display="Dynamic" EnableClientScript="true" ValidationGroup="AddItem">*</asp:RequiredFieldValidator>
                                                    </div>
                                                </div>

                                                <!-- Categories & Items modal -->
                                                <div style="display: none">
                                                    <asp:Button ID="Cancel" runat="server" Text="Cancel" />
                                                </div>

                                                <div style="height: 10px;">

                                                    <ajaxToolkit:ModalPopupExtender ID="mp1" runat="server" PopupControlID="Panl1" BehaviorID="modalbehavior" TargetControlID="AddItems"
                                                        CancelControlID="Cancel" BackgroundCssClass="Background_AZ" OkControlID="AddItems" OnCancelScript="cancelClick();">
                                                    </ajaxToolkit:ModalPopupExtender>

                                                    <asp:Panel ID="Panl1" runat="server" CssClass="Popup_AZ">

                                                        <div class="Item-Dailog-content-header" style="display: flex; justify-content: space-between; align-items: center; padding: 15px 20px; border-bottom: 2px solid #ddd; margin-bottom: 15px;">
                                                            <div style="width: auto !important;">
                                                                <p style="margin: 0; font-size: 18px; font-weight: 600; color: #0d6efd;">
                                                                    Categories & Items  
                                                                </p>
                                                            </div>
                                                            <div style="display: flex; align-items: center; gap: 10px; flex: 1; justify-content: center; margin: 0 !important;">
                                                                <div class="AHSearchWrapper">

                                                                    <asp:TextBox
                                                                        ID="txtSearchGlobally"
                                                                        runat="server"
                                                                        SkinID="ah-textbox-dashboard"
                                                                        placeholder="Search by Item / Article Name"
                                                                        MaxLength="100"
                                                                        Style="width: 400px;"></asp:TextBox>
                                                                    <asp:AutoCompleteExtender ID="aceSearchByItem" runat="server" ServiceMethod="GetTransactionByItemName"
                                                                        TargetControlID="txtSearchGlobally" CompletionListElementID="Div2" CompletionInterval="0"
                                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                                                    </asp:AutoCompleteExtender>
                                                                    <asp:Button
                                                                        ID="BtnSearch"
                                                                        runat="server"
                                                                        SkinID="ah-btn-dashboard"
                                                                        Text="Search" OnClick="BtnSearch_Click" />
                                                                </div>
                                                                <div id="Div2" style="width: 290px !important; position: absolute; z-index: 9999;">
                                                                </div>
                                                            </div>

                                                            <div style="display: flex; align-items: center; gap: 15px;">
                                                                <asp:Label ID="lblerror2" runat="server" CssClass="error" Style="margin: 0;"></asp:Label>
                                                                <i class="fa fa-times-circle" style="font-size: 24px; cursor: pointer; color: #dc3545;" onclick="cancelClick();return false;" aria-hidden="true"></i>
                                                            </div>
                                                        </div>

                                                        <div style="display: none">
                                                            <asp:TextBox ID="txtItemsID" runat="server"></asp:TextBox>
                                                            <asp:TextBox ID="ClientTxt" runat="server"></asp:TextBox>
                                                            <asp:TextBox ID="txtSupplierIDs" runat="server"></asp:TextBox>
                                                            <asp:TextBox ID="txtCatalogIDs" runat="server"></asp:TextBox>
                                                            <asp:TextBox ID="txtCatalogItemDetailIDs" runat="server"></asp:TextBox>
                                                        </div>

                                                        <div style="padding: 10px 20px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e0e0e0; margin-bottom: 15px;">
                                                            <div>
                                                                <asp:CheckBox ID="chkbx_MostFrequent" CssClass="MostFrequentCheckBox" runat="server" Text="Most frequently used items" AutoPostBack="true" OnCheckedChanged="chkbx_MostFrequent_CheckedChanged" />
                                                                <asp:Label ID="lblmdynamicChanges" runat="server" CssClass="dynamicname" Style="margin-left: 15px;"></asp:Label>
                                                            </div>
                                                            <div>
                                                                <asp:Label ID="lblcdynamicChanges" runat="server" CssClass="dynamicname"></asp:Label>
                                                            </div>
                                                        </div>

                                                        <div id="DivhidenShow" runat="server" style="display: block; height: 1px; border: 0; border-top: 1px solid #ccc; margin: 0 20px 8px 20px; padding: 0;"></div>
                                                        <div style="padding: 0 20px;">
                                                            <asp:Label ID="lblsecondlevel_A" runat="server" CssClass="AddBoldSpecificfont"></asp:Label>
                                                        </div>

                                                        <div class="pr-modal-body">
                                                            <!-- Category list -->
                                                            <div class="pr-modal-categories">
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

                                                            <!-- Items grid -->
                                                            <div class="pr-modal-items">
                                                                <asp:GridView ID="CatalogID" AllowPaging="False" EmptyDataText="No item is available." DataKeyNames="Item_ID" AutoGenerateColumns="false" SkinID="WithOutPaging" runat="server">
                                                                    <Columns>
                                                                        <asp:TemplateField>
                                                                            <ItemTemplate>
                                                                                <asp:CheckBox ID="chkItemID" Checked='<%# Container.DataItem("StatusID") %>' runat="server" onclick="OnselectedValueDisplayintextbox(this)" />
                                                                                <div style="display: none">
                                                                                    <table>
                                                                                        <asp:Label ID="ItemID" Text='<%# Eval("Item_ID")%>' runat="server"></asp:Label>
                                                                                        <asp:Label ID="SupplierID" Text='<%# Eval("Supplier_ID")%>' runat="server"></asp:Label>
                                                                                        <asp:Label ID="Catalog_ID" Text='<%# Eval("Catalog_ID")%>' runat="server"></asp:Label>
                                                                                        <asp:Label ID="Catalog_Item_Detail_ID" Text='<%# Eval("Catalog_Item_Detail_ID")%>' runat="server"></asp:Label>
                                                                                    </table>
                                                                                </div>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:BoundField HeaderText="Item ID" DataField="Item_ID" />
                                                                        <asp:BoundField HeaderText="Item / Article Name" DataField="Item_Name" />
                                                                        <asp:BoundField HeaderText="Description" DataField="Description" />
                                                                        <asp:BoundField HeaderText="Unit Price" DataField="Unit_Price" DataFormatString="{0:##,##0.##}" />
                                                                        <asp:BoundField HeaderText="Supplier" DataField="Supplier_Name" />
                                                                        <asp:BoundField HeaderText="Expenditure Type" DataField="ExpenseType" />
                                                                        <asp:BoundField HeaderText="Expense Budget ID" DataField="Expense_Budget_ID" Visible="false" />
                                                                    </Columns>
                                                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                                                    <HeaderStyle CssClass="headerstyle2" />
                                                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                                                </asp:GridView>
                                                            </div>
                                                        </div>

                                                        <div style="margin-top: 10px; margin-bottom: 10px; text-align: center; padding: 0 20px;">
                                                            <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                                            <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                                            <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                                            <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage" Visible="False" />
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

                                                        <div style="padding: 20px; text-align: right; border-top: 2px solid #e0e0e0;">
                                                            <asp:Button ID="AddnClose" runat="server" Text="Add selected item & Close" UseSubmitBehavior="false" OnClick="AddnClose_Click" CssClass="hashoo-btn hashoo-btn-primary" Style="padding: 10px 30px; font-size: 16px;" />
                                                        </div>

                                                    </asp:Panel>
                                                </div>

                                                <asp:UpdatePanel ID="UpdatePanel3509" runat="server">
                                                    <ContentTemplate>
                                                        <asp:Button ID="btnLoadItems" runat="server" Visible="false" CssClass="button" Text="Add Item"></asp:Button>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>

                                                <!-- Item detail grid -->
                                                <div style="width: 100%; margin-top: 20px;">
                                                    <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                                        <ContentTemplate>

                                                            <asp:Label ID="lblDep" runat="server"></asp:Label>

                                                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto;">
                                                                <asp:GridView ID="gvItemDetail" runat="server" AutoGenerateColumns="False"
                                                                    DataKeyNames="AMR_Item_Detail_ID" OnRowDeleting="gvItemDetail_RowDeleting" OnRowDataBound="gvItemDetail_RowDataBound"
                                                                    CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                                    <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                                    <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                                    <Columns>
                                                                        <asp:CommandField ShowEditButton="false"></asp:CommandField>
                                                                        <asp:TemplateField HeaderText="S.No." Visible="false">
                                                                            <ItemTemplate>
                                                                                <%#Container.DataItem("SNO")%>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="ExpenTypeID" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblExpenTypeID" runat="server" Text='<%#Container.DataItem("ItemType")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblCategoryID" runat="server" Text='<%#Container.DataItem("Category_ID")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Item Group Category">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblCategory" runat="server" Text='<%#Container.DataItem("Category_Name")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Item ID">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblItemId" runat="server" Text='<%#Container.DataItem("Item_ID")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Item / Article Name">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblItemName" runat="server" Text='<%#Container.DataItem("Item_Name")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Description / Specification">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtItemDescription" runat="server" Text='<%#Container.DataItem("Item_Description")%>' TextMode="MultiLine"></asp:TextBox>
                                                                                <asp:RequiredFieldValidator ID="rfvItemDescriptionAdd" runat="server" ControlToValidate="txtItemDescription"
                                                                                    ErrorMessage="Description / Specification is required" CssClass="error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Fixed Asset Code">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtfixassetcode" runat="server" Text='<%#Container.DataItem("Fix_Asset_Code")%>'></asp:TextBox>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Quantity">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtItemQuantityAdd" Width="100px" runat="server" Text='<%# String.Format("{0:#,##0.##}",Container.DataItem("Quantity"))%>' SkinID="small-textboxNumeric"></asp:TextBox>
                                                                                <asp:RequiredFieldValidator ID="rfvItemQuantityAdd" runat="server" ControlToValidate="txtItemQuantityAdd"
                                                                                    ErrorMessage="Quantity is required" CssClass="error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                                                                                <asp:FilteredTextBoxExtender ID="fteItemQuantityAdd" runat="server" TargetControlID="txtItemQuantityAdd"
                                                                                    FilterType="Numbers">
                                                                                </asp:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="UOM">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblMeasurementType" runat="server" Text='<%#Container.DataItem("Measurement_Type")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Unit Price">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox Enabled="false" ID="txtUnitPrice" Width="100px" SkinID="small-textboxNumeric" runat="server" Text='<%#String.Format("{0:#,##0.##}",Container.DataItem("Unit_Price"))%>'></asp:TextBox>
                                                                                <asp:RequiredFieldValidator ID="rfvUnitPrice" runat="server" ControlToValidate="txtUnitPrice"
                                                                                    ErrorMessage="Quantity is required" CssClass="error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                                                                                <asp:FilteredTextBoxExtender ID="fteUnitPrice" runat="server" TargetControlID="txtUnitPrice"
                                                                                    FilterType="Custom, Numbers" ValidChars="123456789.,">
                                                                                </asp:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="UnitPrice" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblunitPrice" runat="server" Text='<%# Container.DataItem("Unit_Price")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Total Price">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblItemTotalPrice" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("ItemTotalPrice"))%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Purpose" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:DropDownList SkinID="WithOutJquery" ValidationGroup="items"
                                                                                    runat="server" ID="ddlPurposeAdd" Width="100px" DataValueField="Purpose_ID" DataTextField="Purpose_Name"
                                                                                    DataSource='<%#fillddlPurpose()%>' />
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Expenditure Type" Visible="true">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblExpenTypeName" Width="100px" runat="server" Text='<%#Container.DataItem("Expenditure_Type_Name")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Supplier Name" Visible="true">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblSupplierName" Width="100px" runat="server" Text='<%#Container.DataItem("Supplier_Name")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Effective Date" Visible="true">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblEffectiveDate" Width="100px" runat="server" Text='<%#Container.DataItem("Effective_Date")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Validity Date" Visible="true">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblValidityDate" Width="100px" runat="server" Text='<%#Container.DataItem("Validity_Date")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Expense_Budget_ID" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblExpenseBudgetID" Width="100px" runat="server" Text='<%#Container.DataItem("Expense_Budget_ID")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Supplier_ID" Visible="false">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblSupplierID" Width="100px" runat="server" Text='<%#Container.DataItem("Supplier_ID")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Budget Head" ControlStyle-CssClass="">
                                                                            <ItemTemplate>
                                                                                <%#Container.DataItem("BudgetHead")%>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Budget Status" ControlStyle-CssClass="">
                                                                            <ItemTemplate>
                                                                                <%#Container.DataItem("BudgetedStatus")%>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Available Budget Before">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblAvailableBudgetBefore" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("budgetedValueBefore"))%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="Available Budget After">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblbudgetedValueAfter" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("budgetedValueAfter"))%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField Visible="false">
                                                                            <FooterTemplate>
                                                                                <asp:ValidationSummary ID="vsgrid1" CssClass="error" runat="server" ShowMessageBox="True"
                                                                                    ValidationGroup="items" ShowSummary="false" />
                                                                                <asp:LinkButton ID="btnItemAdd" ValidationGroup="items" Text="Add" runat="server"
                                                                                    CommandName="Add" Visible="false"></asp:LinkButton>
                                                                            </FooterTemplate>
                                                                            <ItemTemplate>
                                                                                <asp:LinkButton ID="btnItemDel" Text="Delete" runat="server" CommandName="Delete"
                                                                                    CausesValidation="false"></asp:LinkButton>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField>
                                                                            <ItemTemplate>
                                                                                <div style="display: none">
                                                                                    <table>
                                                                                        <asp:Label ID="Catalog_ID" Text='<%# Eval("Catalog_ID")%>' runat="server"></asp:Label>
                                                                                        <asp:Label ID="Catalog_Item_Detail_ID" Text='<%# Eval("Catalog_Item_Detail_ID")%>' runat="server"></asp:Label>
                                                                                    </table>
                                                                                </div>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>

                                                                    </Columns>
                                                                </asp:GridView>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>

                                                <asp:UpdatePanel ID="UpdatePanel33" runat="server">
                                                    <ContentTemplate>
                                                        <div class="row mt-4">
                                                            <div class="col-12 text-center">
                                                                <asp:UpdatePanel ID="UpdatePanel3171" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:Button ID="btnCalculateTotalPrice" runat="server" CssClass="hashoo-btn hashoo-btn-primary" OnClick="btnCalculateTotalPrice_Click"
                                                                            Text="Calculate Value" />
                                                                        <asp:HiddenField ID="hdnBudgeted_Value" runat="server" />
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </asp:Panel>

                                        </div>
                                    </div>
                                </div>
                                <!-- End Items tab -->

                                <!-- ============ Approvals tab ============ -->
                                <div class="tab-pane fade" id="approvals" role="tabpanel" aria-labelledby="approvals-tab">
                                    <div class="hashoo-card">
                                        <div class="hashoo-card-body">
                                            <div id="dvCpeSignatories" runat="server">
                                                <asp:Panel ID="pnlCollapsible_signatories" runat="server"></asp:Panel>
                                                <asp:Panel ID="pnlSignatories" runat="server">

                                                    <!-- Prepared By -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-6">
                                                            <label class="form-label pr-label">Prepared By</label>
                                                            <asp:UpdatePanel ID="UpdatePanel11" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlPreparedBy" runat="server" SkinID="WithOutJquery" EnableTheming="false" CssClass="hashoo-form-control">
                                                                    </asp:DropDownList>
                                                                    <asp:RequiredFieldValidator ID="rfvPreparedBy" runat="server" EnableViewState="False"
                                                                        CssClass="text-danger small" Display="Dynamic" ErrorMessage="Prepared By is required!" ControlToValidate="ddlPreparedBy">*</asp:RequiredFieldValidator>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="form-label pr-label">Prepared Date</label>
                                                            <asp:UpdatePanel ID="UpdatePanel12" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtPreparedDate" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                                    <asp:RequiredFieldValidator ID="rfvPreparedDate" runat="server" CssClass="text-danger small"
                                                                        ErrorMessage="Prepared date is required as dd/mm/yyyy!" Display="Dynamic" ControlToValidate="txtPreparedDate"
                                                                        EnableViewState="False">*</asp:RequiredFieldValidator>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <div id="dvApprovalSignatures" runat="server">
                                                        <div id="dvOtherSignatories" runat="server">

                                                            <!-- Modified By (hidden, as before) -->
                                                            <div class="row mb-3" style="display: none;">
                                                                <div class="col-md-3"><label class="form-label fw-bold">Modified By</label></div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel14" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlModifiedBy" SkinID="WithOutJquery" runat="server" EnableTheming="false" CssClass="hashoo-form-control">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel15" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:TextBox ID="txtModifiedDate" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Status Changed By (hidden, as before) -->
                                                            <div class="row mb-3" style="display: none;">
                                                                <div class="col-md-3"><label class="form-label fw-bold">Status Changed By</label></div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel16" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlStatusChangedBy" runat="server" EnableTheming="false" CssClass="hashoo-form-control">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel17" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:TextBox ID="txtStatusChangedDate" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 1 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApprovedBy1" runat="server" Text="Approval 1 HOD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel18" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved1By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel19" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved1Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:Label ID="ApprovalSequence_1" Text="1" runat="server" Visible="False" Style="display: none;"></asp:Label>
                                                                                <asp:DropDownList ID="ddlIsApproved1" runat="server" onchange="SelectedApprovalSequence('Approval1')" AutoPostBack="false" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 2 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproval2Df" runat="server" Text="Approval 2 DF" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved2By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved2Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval2" runat="server" onchange="SelectedApprovalSequence('Approval2')" AutoPostBack="false" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 3 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproval3GM" runat="server" Text="Approval 3 GM" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved3By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved3Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval3" runat="server" onchange="SelectedApprovalSequence('Approval3')" AutoPostBack="false" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 4 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproval4DFOPS" runat="server" Text="Approval 4 DF OPS" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel24" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved4By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel25" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved4Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval4" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval4')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 5 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproval5CorpHOD" runat="server" Text="Approval 5 Corp HOD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel13" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved5By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel10" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved5Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval5" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval5')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 6 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproval6VPOPS" runat="server" Text="Approval 6 VP OPS" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel20" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved6By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel21" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved6Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval6" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval6')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 7 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved7CFO" runat="server" Text="Approval 7 CFO " Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel22" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved7By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel23" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved7Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval7" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval7')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 8 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved8CFOHD" runat="server" Text="Approval 8 CFO HD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel26" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved8By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel27" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved8Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval8" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval8')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 9 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved9CFOHD" runat="server" Text="Approval 9 CFO HD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel37" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved9By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel38" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved9Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval9" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval9')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 10 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved10FA" runat="server" Text="Approval 9 CFO HD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel39" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved10By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel40" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved10Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval10" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval10')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 11 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved11FA" runat="server" Text="Approval 11 CFO HD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel43" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved11By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel44" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved11Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval11" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval11')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                            <!-- Approval 12 -->
                                                            <div class="row mb-3">
                                                                <div class="col-md-3">
                                                                    <asp:Label ID="lblApproved12FA" runat="server" Text="Approval 12 CFO HD" Visible="False" CssClass="form-label fw-bold"></asp:Label>
                                                                </div>
                                                                <div class="col-md-4">
                                                                    <asp:UpdatePanel ID="UpdatePanel45" runat="server">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="ddlApproved12By" runat="server" CssClass="hashoo-form-control" EnableTheming="false" Visible="False">
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                                <div class="col-md-5">
                                                                    <asp:UpdatePanel ID="UpdatePanel46" runat="server">
                                                                        <ContentTemplate>
                                                                            <div class="d-flex gap-2">
                                                                                <asp:TextBox ID="txtApproved12Date" runat="server" Visible="False" CssClass="hashoo-form-control"></asp:TextBox>
                                                                                <asp:DropDownList ID="ddlIsddlApproval12" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval12')" Visible="False" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                                                    <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                                                    <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                                                    <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                                                    <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                                                </asp:DropDownList>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>

                                                        </div>

                                                        <!-- Send back to initiator -->
                                                        <div class="row mb-3">
                                                            <div class="col-md-3">
                                                                <asp:Label ID="lblSentBackToInitiator" runat="server" Text="Send Back To Initiator" Visible="false" CssClass="form-label fw-bold"></asp:Label>
                                                            </div>
                                                            <div class="col-md-9">
                                                                <asp:UpdatePanel ID="UpdatePanel28" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:CheckBox ID="chkbx_SentBackToInitiator" OnCheckedChanged="chkbx_SentBackToInitiator_CheckedChanged" AutoPostBack="true" runat="server" Visible="false" />
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Comment / Justification -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-12">
                                                            <label class="form-label pr-label">
                                                                <asp:Label ID="lblComment" runat="server" Text="Comment / Justification"></asp:Label>
                                                                <asp:Label ID="lblCommentValidatorSign" runat="server" CssClass="text-danger"></asp:Label>
                                                            </label>
                                                            <asp:UpdatePanel ID="UpdatePanel30" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtSendingReason" runat="server" MaxLength="1000" TextMode="MultiLine"
                                                                        Rows="4" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                                    <asp:RequiredFieldValidator ID="rfvSendingReason" runat="server" ControlToValidate="txtSendingReason"
                                                                        SetFocusOnError="true" ValidationGroup="Save" Enabled="false"> </asp:RequiredFieldValidator>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <!-- Action buttons -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-12 text-center">
                                                            <asp:UpdatePanel ID="UpdatePanel36" runat="server">
                                                                <ContentTemplate>
                                                                    <div id="Display" runat="server" style="display: inline-block">
                                                                        <asp:Button ID="btnSubmit" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2" CausesValidation="true" EnableViewState="false" Text="Save" ValidationGroup="Save" OnClientClick="SelectedValuesDisabale()" OnClick="btnSubmit_Click"></asp:Button>
                                                                        <asp:Button ID="btnSaveasDraft" runat="server" CssClass="hashoo-btn hashoo-btn-primary" CausesValidation="true" EnableViewState="false" Text="Save as Draft" ValidationGroup="Save" OnClientClick="SelectedValuesDisabale()" OnClick="btnSaveasDraft_Click"></asp:Button>
                                                                    </div>
                                                                    <div id="DisplayApprovalButtons" runat="server" style="display: inline-block">
                                                                        <asp:Button ID="btnApproved" runat="server" CssClass="hashoo-btn hashoo-btn-success me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Approve" OnClientClick="SelectedApprovalSequence('Approve')" ValidationGroup="Save" OnClick="btnSubmit_Click"></asp:Button>
                                                                        <asp:Button ID="btnDisApproved" runat="server" CssClass="hashoo-btn hashoo-btn-danger me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Disapprove" OnClientClick="SelectedApprovalSequence('Disapprove')" ValidationGroup="Save" OnClick="btnSubmit_Click"></asp:Button>
                                                                        <asp:Button ID="btnSentBack" runat="server" CssClass="hashoo-btn hashoo-btn-warning" CausesValidation="true" Visible="false" EnableViewState="false" Text="Send Back To Initiator" OnClientClick="SelectedApprovalSequence('Send Back To Initiator')" ValidationGroup="Save" OnClick="btnSubmit_Click"></asp:Button>
                                                                    </div>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <div class="row mb-4">
                                                        <div class="col-md-12 text-center">
                                                            <asp:UpdatePanel ID="UpdatePanel34" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:Button ID="btnSentBackToIntitaor" runat="server" CssClass="hashoo-btn hashoo-btn-secondary" Text=" Send Back To Initiator " Visible="false" ValidationGroup="Sent Back"
                                                                        OnClick="btnSentBackToIntitaor_Click"></asp:Button>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <div class="row mb-4">
                                                        <div class="col-md-12 text-center">
                                                            <asp:UpdatePanel ID="UpdatePanel55" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:Button ID="btnGeneratePO" runat="server" CssClass="hashoo-btn hashoo-btn-success" CausesValidation="false" Visible="false" Text="Generate Purchase Order"
                                                                        OnClick="btnGeneratePO_Click"></asp:Button>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <div class="row mb-3">
                                                        <div class="col-md-12 text-center">
                                                            <asp:UpdatePanel ID="UpdatePanel94" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:ValidationSummary ID="vsError" CssClass="text-danger" runat="server" ShowMessageBox="True" />
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <div style="display: none;">
                                                        <asp:UpdatePanel ID="UpdatePanel29" runat="server">
                                                            <ContentTemplate>
                                                                <asp:TextBox ID="txtSendTo" runat="server" AutoPostBack="true" Visible="false"></asp:TextBox>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>

                                                </asp:Panel>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- End Approvals tab -->

                                <!-- ============ Routing tab ============ -->
                                <div class="tab-pane fade" id="routing" role="tabpanel" aria-labelledby="routing-tab">
                                    <div class="hashoo-card">
                                        <div class="hashoo-card-body">
                                            <div id="dvcpeApprovals" runat="server">
                                                <asp:Panel ID="pnlCollapsible_Approvals" runat="server"></asp:Panel>
                                                <asp:Panel ID="pnlApprovals" runat="server">

                                                    <asp:UpdatePanel ID="UpdatePanel32" runat="server">
                                                        <ContentTemplate>

                                                            <h5 class="mb-3" style="font-size: 16px; font-weight: 600; color: #333;">Forward Summary</h5>
                                                            <div class="hashoo-table-wrapper mb-4" style="width: 100%; overflow-x: auto; max-height: 500px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                                                <asp:GridView ID="gvForwardSummary" runat="server" AutoGenerateSelectButton="false"
                                                                    AutoGenerateColumns="false" ShowFooter="false"
                                                                    CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                                    <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                                    <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                                    <Columns>
                                                                        <asp:BoundField DataField="User_ID" HeaderText="Sent By"></asp:BoundField>
                                                                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                                                        <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm:ss}" DataField="Sent_Date"
                                                                            HeaderText="Sent Date"></asp:BoundField>
                                                                        <asp:BoundField DataField="Sent_Comments" HeaderText="Comment" ControlStyle-CssClass="Charactor"></asp:BoundField>
                                                                    </Columns>
                                                                </asp:GridView>
                                                            </div>

                                                            <h5 class="mb-3 mt-4" style="font-size: 16px; font-weight: 600; color: #333;">PO Detail</h5>
                                                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 500px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                                                <asp:GridView ID="gvPODetail" runat="server" AutoGenerateSelectButton="false"
                                                                    AutoGenerateColumns="false" ShowFooter="false"
                                                                    CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                                    <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                                    <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                                    <Columns>
                                                                        <asp:TemplateField HeaderText="PO ID" HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                                            <ItemTemplate>
                                                                                <a style="font-size: 11px" href='<%# "../../Procurement/Transaction/PurchaseOrder.aspx?OperationMode=Edit&POTransactionID=" + Eval("Transaction_ID")%>'
                                                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>);"
                                                                                    target="_blank"><%#Eval("Transaction_ID")%>  </a>
                                                                            </ItemTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:BoundField DataField="Transaction_Date" DataFormatString="{0:dd/MM/yyyy}" HeaderText="PO Date"></asp:BoundField>
                                                                        <asp:BoundField DataField="Status" HeaderText="Status"></asp:BoundField>
                                                                    </Columns>
                                                                </asp:GridView>
                                                            </div>

                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </asp:Panel>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- End Routing tab -->

                            </div>
                            <!-- End Tab Content -->
                        </div>
                    </div>

                    <!-- ===================== Cost Valuation (shown by code-behind when needed) ===================== -->
                    <div id="dvCpeCost" runat="server" visible="false">
                        <div class="row" style="margin-top: 1.5rem;">
                            <div class="col-12" style="max-width: 100% !important;">
                                <div class="hashoo-card">
                                    <div style="padding: 12px 20px; background-color: #f8f9fa; border-bottom: 2px solid #dee2e6; border-radius: 8px 8px 0 0; font-size: 15px; font-weight: 600; color: #343a40;">
                                        Cost Valuation
                                    </div>
                                    <div class="hashoo-card-body" style="padding: 20px !important;">
                                        <asp:Panel ID="pnlCollapsible_Cost" runat="server"></asp:Panel>
                                        <asp:Panel ID="pnlCostEstimations" runat="server">
                                            <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                <ContentTemplate>
                                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 500px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                                        <asp:GridView ID="gvItemCostEstimation" runat="server" AutoGenerateSelectButton="false"
                                                            AutoGenerateColumns="false" DataKeyNames="Item_ID" ShowFooter="True"
                                                            CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="Item ID" Visible="false">
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("Item_ID")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Budget Head" ControlStyle-CssClass="">
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("BudgetHead")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Item / Article Name" Visible="true">
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("Item_Name")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Budget Status" ControlStyle-CssClass="">
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("BudgetedStatus")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Available Budget Before">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblAvailableBudgetBefore" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("budgetedValueBefore"))%>'></asp:Label>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Total Price">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblItemTotalPrice" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("ItemTotalPrice"))%>'></asp:Label>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Available Budget After">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblbudgetedValueAfter" runat="server" Text='<%#String.Format("{0:#,##0.##}", Container.DataItem("budgetedValueAfter"))%>'></asp:Label>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                            </Columns>
                                                        </asp:GridView>
                                                    </div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </asp:Panel>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Grand total -->
                    <table>
                        <tr>
                            <td style="font-weight: bold">
                                <asp:Label ID="lblGrandtotal" runat="server" Text="Total Value" Visible="False"></asp:Label>
                            </td>
                            <td style="font-weight: bold">
                                <asp:Label ID="txtgrandtotal" runat="server" Visible="False"></asp:Label>
                                <asp:Label ID="ShowGrandTotal" runat="server" Visible="False"></asp:Label>
                            </td>
                        </tr>
                    </table>

                    <!-- ===================== Closure Attachment (shown by code-behind when needed) ===================== -->
                    <div id="Div5" runat="server">
                        <asp:Panel ID="pnlCollapsible_AttachmentClosureHeader" runat="server" Visible="false">
                            <div style="padding: 12px 20px; background-color: #f8f9fa; border: 1px solid #dee2e6; border-radius: 8px 8px 0 0; font-size: 15px; font-weight: 600; color: #343a40; margin-top: 1.5rem;">
                                Closure Attachment
                            </div>
                        </asp:Panel>
                        <asp:Panel ID="pnlCollapsible_AttachmentClosure" runat="server" Visible="false">
                            <asp:UpdatePanel ID="UpdatePanel42" runat="server">
                                <ContentTemplate>
                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 500px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                        <asp:GridView ID="gvClosureAttachment" runat="server" ShowFooter="True"
                                            DataKeyNames="AMR_Attachment_Detail_ID" AutoGenerateColumns="False"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                            <Columns>
                                                <asp:TemplateField>
                                                    <FooterTemplate>
                                                        <asp:LinkButton ID="btnAttachmentAdd" Text="Add" runat="server" CommandName="Add" ValidationGroup="gvClosureAttachment"></asp:LinkButton>
                                                    </FooterTemplate>
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="btnAttachmentDel" runat="server" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="ID">
                                                    <ItemTemplate>
                                                        <%#Container.DataItem("AMR_Attachment_Detail_ID")%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Attachment Type">
                                                    <FooterTemplate>
                                                        <asp:DropDownList ID="ddlAMRAttachmentTypeAdd" SkinID="WithOutJquery" runat="server" DataValueField="AMR_Attachment_Type_ID"
                                                            DataTextField="AMR_Attachment_Type_Name" DataSource='<%#fillddlAMRAttachmentType()%>' />
                                                        <asp:RequiredFieldValidator ID="rfvAMRAttachmentTypeAdd" runat="server" EnableViewState="False"
                                                            CssClass="error" EnableClientScript="False" ControlToValidate="ddlAMRAttachmentTypeAdd"
                                                            Display="Dynamic" ErrorMessage="Attachment Type is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                                    </FooterTemplate>
                                                    <ItemTemplate>
                                                        <%#Container.DataItem("AMR_Attachment_Type_Name")%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Attachment">
                                                    <FooterTemplate>
                                                        <asp:FileUpload ID="fuClosureAttachmentAdd" runat="server" Width="250px" />
                                                        <asp:RequiredFieldValidator ID="rfvClosureAttachmentAdd" runat="server" EnableViewState="False"
                                                            CssClass="error" EnableClientScript="False" ControlToValidate="fuClosureAttachmentAdd"
                                                            Display="Dynamic" ErrorMessage="Attachment is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                                    </FooterTemplate>
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="hlClosureAttachmentView" runat="server" CommandArgument='<%# IIf(UserProfileInfo.GetProfile.CompanyID.ToString() = "1", System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "PSL\AMRAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString(), System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "HHL\AMRAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString())%>' OnClick="hlAttachmentView_Click">View</asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Attachment" HeaderText="File"></asp:BoundField>
                                                <asp:TemplateField HeaderText="Attachment Ref No.">
                                                    <EditItemTemplate>
                                                        <asp:TextBox ID="txtAttachmentRefNoEdit" runat="server" Text='<%# Container.DataItem("Attachment_Ref_No") %>'></asp:TextBox>
                                                    </EditItemTemplate>
                                                    <FooterTemplate>
                                                        <asp:TextBox ID="txtAttachmentRefNoAdd" runat="server"></asp:TextBox>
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
                                    <asp:PostBackTrigger ControlID="gvClosureAttachment" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </asp:Panel>
                    </div>

                    <!-- ===================== Attachments ===================== -->
                    <div class="row" style="margin-top: 1.5rem;">
                        <div class="col-12" style="max-width: 100% !important;">
                            <div class="hashoo-card">
                                <div style="padding: 12px 20px; background-color: #f8f9fa; border-bottom: 2px solid #dee2e6; border-radius: 8px 8px 0 0; font-size: 15px; font-weight: 600; color: #343a40;">
                                    <i class="fa fa-paperclip me-2" style="color: #6c757d;"></i>Attachments
                                </div>
                                <div class="hashoo-card-body" style="padding: 20px !important;">
                                    <div id="Div1" runat="server">
                                        <asp:Panel ID="pnlCollapsible_AttachmentDetailsHeader" runat="server"></asp:Panel>
                                        <asp:Panel ID="pnlCollapsible_AttachmentDetails" runat="server">
                                            <asp:UpdatePanel ID="asdf" runat="server">
                                                <ContentTemplate>
                                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 500px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                                        <asp:GridView ID="gvAttachmentDetail" runat="server" ShowFooter="True"
                                                            DataKeyNames="AMR_Attachment_Detail_ID" AutoGenerateColumns="False"
                                                            CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                            <Columns>
                                                                <asp:TemplateField>
                                                                    <FooterTemplate>
                                                                        <asp:LinkButton ID="btnAttachmentAdd" Text="Add" runat="server" CommandName="Add" ValidationGroup="gvAttachmentDetail"></asp:LinkButton>
                                                                    </FooterTemplate>
                                                                    <ItemTemplate>
                                                                        <asp:LinkButton ID="btnAttachmentDel" runat="server" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="ID">
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("AMR_Attachment_Detail_ID")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Attachment Type">
                                                                    <FooterTemplate>
                                                                        <asp:DropDownList ID="ddlAMRAttachmentTypeAdd" SkinID="WithOutJquery" runat="server" DataValueField="AMR_Attachment_Type_ID"
                                                                            DataTextField="AMR_Attachment_Type_Name" DataSource='<%#fillddlAMRAttachmentType()%>' />
                                                                        <asp:RequiredFieldValidator ID="rfvAMRAttachmentTypeAdd" runat="server" EnableViewState="False"
                                                                            CssClass="error" EnableClientScript="False" ControlToValidate="ddlAMRAttachmentTypeAdd"
                                                                            Display="Dynamic" ErrorMessage="Attachment Type is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                                                    </FooterTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Container.DataItem("AMR_Attachment_Type_Name")%>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Attachment">
                                                                    <FooterTemplate>
                                                                        <asp:FileUpload ID="fuAttachmentAdd" runat="server" Width="250px" />
                                                                        <asp:RequiredFieldValidator ID="rfvAttachmentAdd" runat="server" EnableViewState="False"
                                                                            CssClass="error" EnableClientScript="False" ControlToValidate="fuAttachmentAdd"
                                                                            Display="Dynamic" ErrorMessage="Attachment is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                                                    </FooterTemplate>
                                                                    <ItemTemplate>
                                                                        <asp:LinkButton ID="hlAttachmentView" runat="server" CommandArgument='<%# IIf(UserProfileInfo.GetProfile.CompanyID.ToString() = "1", System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "PSL\AMRAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString(), System.Configuration.ConfigurationManager.AppSettings("ProcurementAttachPath") & "HHL\AMRAttachment/" & DataBinder.Eval(Container.DataItem, "Attachment").ToString())%>' OnClick="hlAttachmentView_Click">View</asp:LinkButton>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:BoundField DataField="Attachment" HeaderText="File"></asp:BoundField>
                                                                <asp:TemplateField HeaderText="Attachment Ref No.">
                                                                    <EditItemTemplate>
                                                                        <asp:TextBox ID="txtAttachmentRefNoEdit" runat="server" Text='<%# Container.DataItem("Attachment_Ref_No") %>'></asp:TextBox>
                                                                    </EditItemTemplate>
                                                                    <FooterTemplate>
                                                                        <asp:TextBox ID="txtAttachmentRefNoAdd" runat="server"></asp:TextBox>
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
                    </div>

                    <!-- Old collapsible extenders kept (disabled) so code-behind references to them still compile -->
                    <div style="display: none">
                        <asp:CollapsiblePanelExtender ID="cepISDetails" runat="server" Enabled="false" Collapsed="false" TargetControlID="pnlItemServiceDetails"></asp:CollapsiblePanelExtender>
                        <asp:CollapsiblePanelExtender ID="cpeCost" runat="server" Enabled="false" Collapsed="true" TargetControlID="pnlCostEstimations"></asp:CollapsiblePanelExtender>
                        <asp:CollapsiblePanelExtender ID="pnl_ClosureAttachment" runat="server" Enabled="false" Collapsed="false" TargetControlID="pnlCollapsible_AttachmentClosure"></asp:CollapsiblePanelExtender>
                        <asp:CollapsiblePanelExtender ID="cepAttachmentDetail" runat="server" Enabled="false" Collapsed="true" TargetControlID="pnlCollapsible_AttachmentDetails"></asp:CollapsiblePanelExtender>
                        <asp:CollapsiblePanelExtender ID="cpeSignatories" runat="server" Enabled="false" Collapsed="false" TargetControlID="pnlSignatories"></asp:CollapsiblePanelExtender>
                        <asp:CollapsiblePanelExtender ID="cpeApprovals" runat="server" Enabled="false" Collapsed="true" TargetControlID="pnlApprovals"></asp:CollapsiblePanelExtender>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

        </div>
    </div>

</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="head">

    <script type="text/javascript">

        // Simple tab switching (no Bootstrap needed). Also keeps the selected tab after UpdatePanel postbacks.
        var activePrTab = 'items-tab';

        function showPrTab(id) {
            var btn = document.getElementById(id);
            if (!btn) { return; }
            var target = document.querySelector(btn.getAttribute('data-pr-target'));
            if (!target) { return; }
            var tabs = document.querySelectorAll('#prTabs .nav-link');
            for (var i = 0; i < tabs.length; i++) { tabs[i].classList.remove('active'); }
            var panes = document.querySelectorAll('#prTabsContent > .tab-pane');
            for (var j = 0; j < panes.length; j++) { panes[j].classList.remove('active'); panes[j].classList.remove('show'); }
            btn.classList.add('active');
            target.classList.add('active');
            target.classList.add('show');
            activePrTab = id;
        }

        document.addEventListener('click', function (e) {
            var btn = e.target && e.target.closest ? e.target.closest('[data-pr-target]') : null;
            if (btn) {
                e.preventDefault();
                showPrTab(btn.id);
            }
        });

        window.addEventListener('load', function () {
            if (window.Sys && Sys.WebForms && !window._prTabHooked) {
                window._prTabHooked = true;
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    showPrTab(activePrTab);
                });
            }
        });

        function IAmSelected(source, eventArgs) {
            document.getElementById("hdnItemCode").value = eventArgs.get_value();
        }

        function SelectedApprovalSequence(selected) {
            $("#<%=txtApprovals.ClientID%>").val(selected);
        }

        function checkDate(sender, args) {

            var CheckInDateCalendarExtender = $find("CheckIndateExtender");
            if (sender._selectedDate < CheckInDateCalendarExtender.get_selectedDate()) {
                alert("You cannot select a Required Date earlier than Date.");
                sender._selectedDate = CheckInDateCalendarExtender.get_selectedDate();
                sender._textbox.set_Value(sender._selectedDate.format(sender._format))
            }
        }

        function OnselectedValueDisplayintextbox(s, e) {

            var GetHideValue = $("#<%=txtItemsID.ClientID%>").val();
            var GetSupplierIDValue = $("#<%=txtSupplierIDs.ClientID%>").val();
            var GetCatalogIDValue = $("#<%=txtCatalogIDs.ClientID%>").val();
            var GetCatalogItemDetailIDValue = $("#<%=txtCatalogItemDetailIDs.ClientID%>").val();

            if (s.checked == true) {
                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                var GetSupplierValue = s.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
                var GetCatalogValue = s.parentNode.parentNode.getElementsByTagName("span")[2].innerHTML;
                var GetCatalogItemDetailValue = s.parentNode.parentNode.getElementsByTagName("span")[3].innerHTML;
                if (GetHideValue != "") {

                    $("#<%=txtItemsID.ClientID%>").val(GetHideValue + "," + GetSelectedValue);
                    $("#<%=txtSupplierIDs.ClientID%>").val(GetSupplierIDValue + "," + GetSupplierValue);
                    $("#<%=txtCatalogIDs.ClientID%>").val(GetCatalogIDValue + "," + GetCatalogValue);
                    $("#<%=txtCatalogItemDetailIDs.ClientID%>").val(GetCatalogItemDetailIDValue + "," + GetCatalogItemDetailValue);
                }
                else {
                    $("#<%=txtItemsID.ClientID%>").val(GetSelectedValue);
                    $("#<%=txtSupplierIDs.ClientID%>").val(GetSupplierValue);
                    $("#<%=txtCatalogIDs.ClientID%>").val(GetCatalogValue);
                    $("#<%=txtCatalogItemDetailIDs.ClientID%>").val(GetCatalogItemDetailValue);

                }
            }
            else if (s.checked == false) {

                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                var GetSupplierValue = s.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
                var GetCatalogValue = s.parentNode.parentNode.getElementsByTagName("span")[2].innerHTML;
                var GetCatalogItemDetailValue = s.parentNode.parentNode.getElementsByTagName("span")[3].innerHTML;

                var RemoveValue = GetHideValue.replace(GetSelectedValue, '');
                $("#<%=txtItemsID.ClientID%>").val(RemoveValue);

                var RemoveSupplierValue = GetSupplierValue.replace(GetSupplierValue, '');
                $("#<%=txtSupplierIDs.ClientID%>").val(RemoveSupplierValue);

                var RemoveCatalogValue = GetCatalogValue.replace(GetCatalogValue, '');
                $("#<%=txtCatalogIDs.ClientID%>").val(RemoveCatalogValue);

                var RemoveCatalogItemDetailValue = GetCatalogItemDetailValue.replace(GetCatalogValue, '');
                $("#<%=txtCatalogItemDetailIDs.ClientID%>").val(RemoveCatalogItemDetailValue);

            }
    }

    function SelectedPRID(AMRID) {
        $("#<%=txthdnPRID.ClientID%>").val(AMRID);
        }

        function OnClick(e) {
            var GetHideValue = $("#<%=ClientTxt.ClientID%>").val();

            var GetSelectedValue = e.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
            $("#<%=ClientTxt.ClientID%>").val(GetSelectedValue);
        }

        function cancelClick() {
            $find('modalbehavior').hide();
            var CapexOpexItems = document.getElementById('<% = isCheckedValueOpexnCapex.ClientID%>');
            CapexOpexItems.value = 0;
        }

        function PRcancelClick() {
            $find('PRCloneBehavior').hide();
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

        function SelectedDeptCode(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnDepartmentCode.ClientID%>');
            DepCode.value = evalue;

            var name = source._element.value.split(' | ');
            $("#hdnDepartmentCode").val(name[0].trim());
            DepCode.value = name[0].trim();
            console.log(DepCode);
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

        function SelectedValuesDisabale() {
            $("#Display").hide();
        }

    </script>
</asp:Content>