<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="true" MaintainScrollPositionOnPostback="true" CodeFile="PurchaseRequestReport.aspx.cs" Inherits="PurchaseRequestReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
        /* Page-scoped layout (same approach as other Bootstrap reports) */
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label {
            display: block !important;
            margin: 0 0 6px 0 !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            color: #212529 !important;
        }
        .prr-page .form-control {
            display: block !important;
            width: 100% !important;
            max-width: 100% !important;
            height: 32px !important;
            padding: 4px 10px !important;
            font-size: 12px !important;
            border: 1px solid #ced4da !important;
            border-radius: 3px !important;
            box-sizing: border-box !important;
            background: #fff !important;
        }

        /* Date textbox + calendar icon on ONE line (table layout — immune to hashoo width:100%) */
        html body form .prr-page table.prr-date-table,
        .prr-page table.prr-date-table {
            width: 100% !important;
            max-width: 100% !important;
            border-collapse: collapse !important;
            border: 0 !important;
            table-layout: fixed !important;
            display: table !important;
            margin: 0 !important;
        }
        html body form .prr-page table.prr-date-table tr,
        .prr-page table.prr-date-table tr {
            display: table-row !important;
        }
        html body form .prr-page table.prr-date-table td,
        .prr-page table.prr-date-table td {
            display: table-cell !important;
            vertical-align: middle !important;
            border: 0 !important;
            padding: 0 !important;
            background: transparent !important;
        }
        .prr-page table.prr-date-table td.prr-date-input {
            width: auto !important;
        }
        .prr-page table.prr-date-table td.prr-date-icon {
            width: 28px !important;
            padding-left: 6px !important;
            white-space: nowrap !important;
        }
        html body form .prr-page table.prr-date-table input.form-control,
        html body form .prr-page table.prr-date-table input.hashoo-form-control,
        html body form .prr-page table.prr-date-table input[type="text"],
        .prr-page table.prr-date-table input {
            width: 100% !important;
            max-width: 100% !important;
            min-width: 0 !important;
            display: block !important;
            margin: 0 !important;
            box-sizing: border-box !important;
        }
        html body form .prr-page table.prr-date-table img,
        .prr-page table.prr-date-table img {
            width: 22px !important;
            height: 22px !important;
            cursor: pointer !important;
            display: inline-block !important;
            vertical-align: middle !important;
            margin: 0 !important;
            float: none !important;
            position: static !important;
        }

        /* Calendar popup: keep above filters and show day grid next to the icon */
        .prr-page .form-group { position: relative !important; overflow: visible !important; }
        .prr-page .card,
        .prr-page .card-body,
        .prr-page .row,
        .prr-page .col-md-4 { overflow: visible !important; }
        .MyCalendar,
        .prr-page .MyCalendar {
            z-index: 200000 !important;
        }
        .MyCalendar .ajax__calendar_container {
            z-index: 200001 !important;
        }
        .MyCalendar .ajax__calendar_months[style*="visibility: hidden"],
        .MyCalendar .ajax__calendar_months[style*="visibility:hidden"],
        .MyCalendar .ajax__calendar_years[style*="visibility: hidden"],
        .MyCalendar .ajax__calendar_years[style*="visibility:hidden"] {
            visibility: hidden !important;
        }
        .MyCalendar .ajax__calendar_days,
        .MyCalendar .ajax__calendar_day,
        .MyCalendar .ajax__calendar_title,
        .MyCalendar .ajax__calendar_dayname {
            visibility: visible !important;
            color: #53539E !important;
        }
        .MyCalendar .ajax__calendar_title { color: #fff !important; }

        /* Show Articles — green toggle like reference */
        .prr-page .prr-show-articles {
            display: flex !important;
            align-items: center !important;
            gap: 10px !important;
            min-height: 32px !important;
            padding-left: 0 !important;
            margin: 0 !important;
        }
        .prr-page .prr-show-articles input[type="checkbox"] {
            width: 50px !important;
            height: 25px !important;
            appearance: none !important;
            -webkit-appearance: none !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='-4 -4 8 8'%3e%3ccircle r='3' fill='%23fff'/%3e%3c/svg%3e") !important;
            background-position: left center !important;
            background-size: contain !important;
            background-repeat: no-repeat !important;
            border-radius: 25px !important;
            border: 2px solid #dee2e6 !important;
            background-color: #e9ecef !important;
            cursor: pointer !important;
            margin: 0 !important;
            flex: 0 0 50px !important;
            transition: all 0.3s ease !important;
        }
        .prr-page .prr-show-articles input[type="checkbox"]:checked {
            background-color: #28a745 !important;
            border-color: #28a745 !important;
            background-position: right center !important;
        }
        .prr-page .prr-show-articles span > label {
            display: none !important;
        }
        .prr-page .prr-show-articles .hashoo-switch-label {
            margin: 0 !important;
            font-size: 14px !important;
            font-weight: 600 !important;
            color: #2c3e50 !important;
            cursor: pointer !important;
        }

        @media (max-width: 992px) {
            .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; }
        }
        @media (max-width: 576px) {
            .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; }
        }

        /* Multi-item popup — escape overflow clipping; show when toolkit sets display */
        .hashoo-main-content.prr-page,
        .prr-page .hashoo-container,
        .prr-page .card,
        .prr-page .card-body {
            overflow: visible !important;
        }
        .Background_AZ {
            background-color: rgba(0, 0, 0, 0.45) !important;
            position: fixed !important;
            top: 0 !important;
            left: 0 !important;
            width: 100% !important;
            height: 100% !important;
            z-index: 100000 !important;
        }
        .Popup_AZ {
            display: none !important;
            width: 910px !important;
            max-width: 95vw !important;
            height: auto !important;
            max-height: 90vh !important;
            overflow-x: hidden !important;
            overflow-y: auto !important;
            position: fixed !important;
            top: 50% !important;
            left: 50% !important;
            transform: translate(-50%, -50%) !important;
            z-index: 100002 !important;
            background: #ffffff !important;
            border: 3px solid #0d6efd !important;
            padding: 14px !important;
            box-shadow: 0 8px 30px rgba(0,0,0,0.25) !important;
            box-sizing: border-box !important;
            opacity: 1 !important;
            filter: none !important;
        }
        .Popup_AZ.is-open,
        .Popup_AZ[style*="display:block"],
        .Popup_AZ[style*="display: block"],
        .Popup_AZ[style*="display:flex"],
        .Popup_AZ[style*="display: flex"],
        .Popup_AZ[style*="visibility: visible"],
        .Popup_AZ[style*="visibility:visible"] {
            display: flex !important;
            flex-direction: column !important;
            visibility: visible !important;
            opacity: 1 !important;
        }
        .Popup_AZ .Item-Dailog-content-header {
            display: flex !important;
            align-items: center !important;
            justify-content: space-between !important;
            gap: 10px !important;
            flex-wrap: wrap !important;
            margin: 0 0 12px 0 !important;
            padding: 10px 12px !important;
            background: #e9ecef !important;
            border-radius: 4px !important;
            width: 100% !important;
            box-sizing: border-box !important;
            position: static !important;
            top: auto !important;
        }
        .Popup_AZ .Item-Dailog-content-header > div {
            width: auto !important;
            margin: 0 !important;
            position: static !important;
            top: auto !important;
        }
        .Popup_AZ .Item-Dailog-content-header p {
            margin: 0 !important;
            padding: 0 !important;
            color: #0d6efd !important;
            font-weight: 600 !important;
            font-size: 15px !important;
            white-space: nowrap !important;
            position: static !important;
            top: auto !important;
        }
        .Popup_AZ .AHSearchWrapper {
            margin: 0 !important;
            width: auto !important;
            max-width: none !important;
            display: flex !important;
            gap: 8px !important;
            align-items: center !important;
            flex: 1 1 280px !important;
            float: none !important;
            position: static !important;
        }
        .Popup_AZ .AHSearchWrapper input[type="text"] {
            height: 34px !important;
            width: 100% !important;
            min-width: 180px !important;
            max-width: 360px !important;
            padding: 4px 10px !important;
            box-sizing: border-box !important;
            float: none !important;
            display: inline-block !important;
        }
        .Popup_AZ .AHSearchWrapper input[type="submit"],
        .Popup_AZ .AHSearchWrapper input[type="button"],
        .Popup_AZ .AHSearchWrapper .hashoo-btn {
            flex: 0 0 auto !important;
            height: 34px !important;
            margin: 0 !important;
            float: none !important;
            white-space: nowrap !important;
        }
        .Popup_AZ .popup-error {
            display: block !important;
            margin: 4px 0 0 0 !important;
            float: none !important;
            font-size: 12px !important;
        }
        #ahDropDownClose,
        .Popup_AZ #ahDropDownClose {
            float: none !important;
            margin: 0 !important;
            cursor: pointer !important;
            color: #0d6efd !important;
            flex: 0 0 auto !important;
            position: static !important;
        }
        .Popup_AZ #ahDropDownClose i {
            float: none !important;
            margin: 0 !important;
            font-size: 24px !important;
        }
        /* Kill legacy theme hack: margin-left:711px that shoves Add button off-panel */
        .Popup_AZ .ButtongSettings,
        .Popup_AZ div.ButtongSettings,
        .Popup_AZ .popup-actions {
            margin: 0 0 12px 0 !important;
            margin-left: 0 !important;
            padding: 0 !important;
            float: none !important;
            position: static !important;
            width: 100% !important;
            text-align: left !important;
            display: block !important;
            clear: both !important;
        }
        .Popup_AZ .ButtongSettings input,
        .Popup_AZ .popup-actions input,
        .Popup_AZ input.ButtongSettings {
            margin: 0 !important;
            margin-left: 0 !important;
            float: none !important;
            position: static !important;
            display: inline-block !important;
            width: auto !important;
            max-width: 100% !important;
            white-space: nowrap !important;
        }
        .Popup_AZ .popup-grid-wrap {
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
            position: relative !important;
            overflow-x: auto !important;
            clear: both !important;
            min-height: 120px !important;
            border-radius: 4px !important;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1) !important;
            border: 1px solid #dee2e6 !important;
        }
        /* Match project hashoo-grid theme inside Item/Article Search popup */
        .Popup_AZ .popup-grid-wrap table.hashoo-grid,
        .Popup_AZ table.hashoo-grid {
            width: 100% !important;
            max-width: 100% !important;
            display: table !important;
            margin: 0 !important;
            border-collapse: separate !important;
            border-spacing: 0 !important;
            background: #fff !important;
        }
        .Popup_AZ .hashoo-grid .hashoo-grid-header,
        .Popup_AZ .hashoo-grid .hashoo-grid-header th,
        .Popup_AZ .hashoo-grid th {
            background: #495057 !important;
            color: #fff !important;
            font-weight: 700 !important;
            font-size: 13px !important;
            text-align: center !important;
            padding: 12px 8px !important;
            border: none !important;
            white-space: nowrap !important;
            vertical-align: middle !important;
        }
        .Popup_AZ .hashoo-grid .hashoo-grid-row td,
        .Popup_AZ .hashoo-grid .hashoo-grid-alt-row td,
        .Popup_AZ .hashoo-grid td {
            padding: 10px 8px !important;
            font-size: 13px !important;
            color: #212529 !important;
            vertical-align: middle !important;
            border-bottom: 1px solid #dee2e6 !important;
            border-right: 1px solid #dee2e6 !important;
            background: #ffffff !important;
        }
        .Popup_AZ .hashoo-grid .hashoo-grid-row td:last-child,
        .Popup_AZ .hashoo-grid .hashoo-grid-alt-row td:last-child,
        .Popup_AZ .hashoo-grid td:last-child { border-right: none !important; }
        .Popup_AZ .hashoo-grid .hashoo-grid-row,
        .Popup_AZ .hashoo-grid .hashoo-grid-row td,
        .Popup_AZ .hashoo-grid .hashoo-grid-alt-row,
        .Popup_AZ .hashoo-grid .hashoo-grid-alt-row td { background-color: #ffffff !important; }
        .Popup_AZ .hashoo-grid tr.hashoo-grid-row:hover,
        .Popup_AZ .hashoo-grid tr.hashoo-grid-row:hover td,
        .Popup_AZ .hashoo-grid tr.hashoo-grid-alt-row:hover,
        .Popup_AZ .hashoo-grid tr.hashoo-grid-alt-row:hover td { background-color: #f8f9fa !important; }
        .Popup_AZ .hashoo-grid .emptyrow,
        .Popup_AZ .hashoo-grid td[colspan] {
            padding: 28px 16px !important;
            text-align: center !important;
            color: #6c757d !important;
            font-style: italic !important;
            font-size: 14px !important;
        }
        .Popup_AZ .hashoo-grid input[type="checkbox"] {
            width: 16px !important;
            height: 16px !important;
            margin: 0 auto !important;
            display: block !important;
            cursor: pointer !important;
        }
        .Popup_AZ .popup-sep {
            display: block !important;
            height: 1px !important;
            border: 0 !important;
            border-top: 1px solid #ccc !important;
            margin: 0 0 12px 0 !important;
            padding: 0 !important;
            width: 100% !important;
        }
    </style>

    <asp:UpdatePanel ID="upMain" runat="server">
        <ContentTemplate>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content prr-page">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Purchase Request Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Purchase Request Report</p>
            </div>

                <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                <asp:HiddenField ID="hdnItems" runat="server" />
                <asp:HiddenField ID="hdnSentTo" runat="server" />
                <asp:HiddenField ID="hdnCategory" runat="server" />
                <asp:HiddenField ID="hdnOverGroup" runat="server" />
                <asp:HiddenField ID="hdnItemGroup" runat="server" />
                <asp:HiddenField ID="hdnItemPopupSearch" runat="server" />

                <!-- Error text only — no-hashoo-style prevents empty blue alert box -->
                <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>

                <!-- Filter Card -->
                <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                    <div class="card-header bg-primary" style="padding: 10px 15px;">
                        <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                            <i class="fa fa-filter"></i>Filter Criteria
                        </h2>
                    </div>
                    <div class="card-body" style="padding: 20px;">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Property</label>
                                    <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Prepared By</label>
                                    <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetEmployeeList"
                                        TargetControlID="txtPreparedBy" CompletionListElementID="Div1" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedEmployeeID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div1">
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Department</label>
                                    <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Budget Status</label>
                                    <asp:DropDownList ID="ddlBudgeted" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Budgeted" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Non-Budgeted" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Catalogue</label>
                                    <asp:DropDownList ID="ddlCatalogue" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Catalogue" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Non-Catalogue" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Expenditure Type</label>
                                    <asp:DropDownList ID="ddlExpenditure" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPRType_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>PR Type</label>
                                    <asp:DropDownList ID="ddlPRType" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPRType_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label><asp:Label ID="lblCERType" runat="server">CER Type</asp:Label></label>
                                    <asp:DropDownList ID="ddlCERType" runat="server" CssClass="form-control" Enabled="false">
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Article</label>
                                    <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceItems" runat="server" ServiceMethod="GetItemList"
                                        TargetControlID="txtItem" CompletionListElementID="Div2" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div2">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Last Sent To</label>
                                    <asp:TextBox ID="txtSentTo" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                                        TargetControlID="txtSentTo" CompletionListElementID="Div3" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div3">
                                    </div>
                                </div>
                            </div>
                             <div class="col-md-4">
                                <div class="form-group">
                                    <label>From Date</label>
                                    <table class="prr-date-table" cellpadding="0" cellspacing="0" border="0">
                                        <tr>
                                            <td class="prr-date-input">
                                                <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" placeholder="dd/MM/yyyy"
                                                    ReadOnly="false" EnableTheming="false"></asp:TextBox>
                                            </td>
                                            <td class="prr-date-icon">
                                                <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                            </td>
                                        </tr>
                                    </table>
                                    <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage" PopupPosition="BottomRight">
                                    </ajaxToolkit:CalendarExtender>
                                </div>
                            </div>

                            <div class="col-md-4">
                                
                                
                                <div class="form-group">
                                    <label>To Date</label>
                                    <table class="prr-date-table" cellpadding="0" cellspacing="0" border="0">
                                        <tr>
                                            <td class="prr-date-input">
                                                <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" placeholder="dd/MM/yyyy"
                                                    ReadOnly="false" EnableTheming="false"></asp:TextBox>
                                            </td>
                                            <td class="prr-date-icon">
                                                <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                            </td>
                                        </tr>
                                    </table>
                                    <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage" PopupPosition="BottomRight">
                                    </ajaxToolkit:CalendarExtender>
                                </div>







                            </div>

                           
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>&nbsp;</label>
                                    <asp:Button ID="btnPopup" runat="server" Text="Search by Multiple Item / Article"
                                        CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false"
                                        OnClick="btnPopup_Click" UseSubmitBehavior="false" CausesValidation="false" />
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>PR ID</label>
                                    <asp:TextBox ID="txtPRID" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Status</label>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Cancelled" Value="3"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">

                                <div class="form-group">
                                    <label>Close</label>
                                    <asp:DropDownList ID="ddlClosed" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Closed" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Not Closed" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>


                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Pending Action</label>
                                    <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Over Group</label>
                                    <asp:TextBox ID="txtOverGroup" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceOverGroup" runat="server" ServiceMethod="GetOverGroupCategoryList"
                                        TargetControlID="txtOverGroup" CompletionListElementID="Div4" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOverGroupCategoryID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div4">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Major Group</label>
                                    <asp:TextBox ID="txtGroupCategory" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceGroupCategory" runat="server" ServiceMethod="GetMajorGroupCategoryList"
                                        TargetControlID="txtGroupCategory" CompletionListElementID="Div5" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedMajorGroupCategoryID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div5">
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Item Group</label>
                                    <asp:TextBox ID="txtItemGroup" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceItemGroup" runat="server" ServiceMethod="GetItemGroupCategoryList"
                                        TargetControlID="txtItemGroup" CompletionListElementID="Div6" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemGroupCategoryID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div6">
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>PO Created</label>
                                    <asp:DropDownList ID="ddlPOGenerated" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="No" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <div class="form-check form-switch prr-show-articles">
                                        <asp:CheckBox ID="ChkShowArticles" runat="server" Text="" />
                                        <label class="form-check-label hashoo-switch-label" for="<%= ChkShowArticles.ClientID %>">Show Articles</label>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Final Approval</label>
                                    <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12 text-center">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" CssClass="btn-image" />
                            </div>
                        </div>
                    </div>
                </div>

                <asp:UpdatePanel ID="UpdatePanel3509" runat="server">
                    <ContentTemplate>
                        <asp:Button ID="btnLoadItems" runat="server" Visible="false" CssClass="button" Text="Add Item"></asp:Button>
                    </ContentTemplate>
                </asp:UpdatePanel>

                <!-- Grid Card -->
                <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                    <div class="card-header bg-info" style="padding: 10px 15px;">
                        <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                            <i class="fa fa-list"></i> Purchase Request List
                        </h2>
                    </div>
                    <div class="card-body" style="padding: 20px;">
                        <div class="table-responsive">
                            <asp:GridView ID="gvReport" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                CssClass="table table-striped table-bordered table-hover">
                                <Columns>

                                    <asp:TemplateField HeaderText="PR ID">
                                        <ItemTemplate>
                                            <a href='<%# ResolveUrl("~/Procurement/Transaction/AdministrativeMaterialRequest.aspx") + "?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") +"&AMRID="+ DataBinder.Eval(Container.DataItem,"Administrative_Material_Requisition_ID") %>'
                                                target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Subject" HeaderText="Subject"></asp:BoundField>
                                    <asp:BoundField DataField="AMR_Type_Name" HeaderText="PR Type"></asp:BoundField>
                                    <asp:BoundField DataField="CER_Type_Name" HeaderText="CER Type"></asp:BoundField>
                                    <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                    <asp:BoundField DataField="Department_Name" HeaderText="Department"></asp:BoundField>
                                    <asp:BoundField DataField="Is_Catalogue" HeaderText="Catalogue"></asp:BoundField>
                                    <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                                    <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                    <asp:BoundField DataField="OverGroup" HeaderText="Over Group"></asp:BoundField>
                                    <asp:BoundField DataField="MajorGroup" HeaderText="Major Group"></asp:BoundField>
                                    <asp:BoundField DataField="ItemGroup" HeaderText="Item Group"></asp:BoundField>
                                    <asp:BoundField DataField="Article_ID" HeaderText="Article ID"></asp:BoundField>
                                    <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>
                                    <asp:BoundField DataField="Quantity" DataFormatString="{0:N2}" HeaderText="Quantity"></asp:BoundField>
                                    <asp:BoundField DataField="Measurement_Type" HeaderText="UoM"></asp:BoundField>
                                    <asp:BoundField DataField="Unit_Price" DataFormatString="{0:N2}" HeaderText="Unit Price"></asp:BoundField>
                                    <asp:BoundField DataField="Total_Price" DataFormatString="{0:N2}" HeaderText="Total Price"></asp:BoundField>
                                    <asp:BoundField DataField="Is_Budgeted" HeaderText="Budget Status"></asp:BoundField>
                                    <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Expenditure Type"></asp:BoundField>
                                    <asp:BoundField DataField="Sent_To" HeaderText="Last Sent To"></asp:BoundField>
                                    <asp:BoundField DataField="Sent_To_Date" HeaderText="Sent To Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                    <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                                    <asp:BoundField DataField="Is_last_Approval" HeaderText="Final Approval"></asp:BoundField>
                                    <asp:BoundField DataField="PO_ID" HeaderText="PO ID"></asp:BoundField>
                                    <asp:BoundField DataField="Is_Closed" HeaderText="Closed"></asp:BoundField>
                                    <asp:BoundField DataField="Is_Closed_By" HeaderText="Closed By"></asp:BoundField>
                                    <asp:BoundField DataField="Is_Closed_Date" HeaderText="Closed Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                                    <asp:BoundField DataField="Status_ID" HeaderText="Status"></asp:BoundField>
                                </Columns>
                                <EmptyDataRowStyle CssClass="emptyrow" />
                                <HeaderStyle CssClass="thead-dark" />
                            </asp:GridView>
                        </div>
                        <div style="margin-top:20px;text-align:center;">
                            <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="button" CommandName="First" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="button" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="button" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="button" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                            <br />
                            <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                            <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                            <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                            <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                        </div>
                    </div>
                </div>

          

    </div><!-- End hashoo-container -->
    </div><!-- End hashoo-main-content -->

    <%-- Keep modal INSIDE UpdatePanel so btnPopup/btnPopupSearch async postbacks refresh the grid (no full page refresh).
         JS moves Panl1 to document.body when shown so it sits above the dimmer. --%>
    <div style="display: none">
        <asp:Button ID="btnPopupTarget" runat="server" Text="" CausesValidation="false" UseSubmitBehavior="false" />
        <asp:Button ID="Cancel" runat="server" Text="Cancel" />
    </div>
    <ajaxToolkit:ModalPopupExtender ID="mp1" runat="server" PopupControlID="Panl1" BehaviorID="modalbehavior"
        TargetControlID="btnPopupTarget" CancelControlID="Cancel" BackgroundCssClass="Background_AZ"
        OnCancelScript="cancelClick();">
    </ajaxToolkit:ModalPopupExtender>
    <asp:Panel ID="Panl1" runat="server" CssClass="Popup_AZ">
        <div class="Item-Dailog-content-header">
            <div>
                <p>Item / Article Search</p>
                <asp:Label ID="lblerror2" runat="server" CssClass="error popup-error"></asp:Label>
            </div>
            <div class="AHSearchWrapper">
                <asp:TextBox ID="txtSearchGlobally" runat="server" SkinID="ah-textbox-dashboard"
                    placeholder="Search by Item / Article Name" MaxLength="100" EnableTheming="false">
                </asp:TextBox>
                <asp:AutoCompleteExtender ID="aceSearchByItem" runat="server" ServiceMethod="GetTransactionByItemName"
                    TargetControlID="txtSearchGlobally" CompletionListElementID="DivPopupSearch" CompletionInterval="0"
                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                    CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemIDPopup">
                </asp:AutoCompleteExtender>
                <asp:Button ID="btnPopupSearch" runat="server" Text="Search" OnClick="btnPopupSearch_Click"
                    CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" />
                <div id="DivPopupSearch" style="width: 290px !important;"></div>
            </div>
            <span id="ahDropDownClose">
                <i class="fa fa-times-circle" onclick="cancelClick();return false;" aria-hidden="true"></i>
            </span>
        </div>
        <div style="display: none">
            <asp:TextBox ID="txtItemsID" runat="server"></asp:TextBox>
        </div>
        <div class="popup-actions ButtongSettings">
            <asp:Button ID="AddnClose" runat="server" Text="Add selected item & Close" UseSubmitBehavior="false"
                OnClick="AddnClose_Click" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" />
        </div>
        <div id="DivhidenShow" runat="server" class="popup-sep"></div>
        <div class="popup-grid-wrap">
            <asp:GridView ID="MultiItemsPopup" AllowPaging="False" EmptyDataText="No item is available."
                ShowHeaderWhenEmpty="true" DataKeyNames="Item_ID" AutoGenerateColumns="false" runat="server"
                EnableTheming="false" CssClass="hashoo-grid" GridLines="None" Width="100%">
                <Columns>
                    <asp:TemplateField HeaderStyle-Width="44px" ItemStyle-Width="44px" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:CheckBox ID="chkItemID" Checked='<%# Convert.ToBoolean(DataBinder.Eval(Container.DataItem,"StatusID")) %>' runat="server" onclick="OnselectedValueDisplayintextbox(this)" />
                            <div style="display: none;">
                                <table>
                                    <asp:Label ID="ItemID" Text='<%# Eval("Item_ID")%>' runat="server"></asp:Label>
                                </table>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField HeaderText="Article ID" DataField="Item_ID" ItemStyle-Width="120px" />
                    <asp:BoundField HeaderText="Item / Article Name" DataField="Name" />
                    <asp:BoundField HeaderText="Description" DataField="Description" />
                </Columns>
                <HeaderStyle CssClass="hashoo-grid-header" />
                <RowStyle CssClass="hashoo-grid-row" />
                <AlternatingRowStyle CssClass="hashoo-grid-alt-row" />
                <EmptyDataRowStyle CssClass="emptyrow" />
            </asp:GridView>
        </div>
    </asp:Panel>

    </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>

    <script type="text/javascript">

        function SelectedEmployeeID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtPreparedBy.ClientID%>").val(name[1].trim())
            $("#<%=hdnPreparedBy.ClientID%>").val(name[2].trim())
        }

        function SelectedSentToID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSentTo.ClientID%>").val(name[1].trim())
            $("#<%=hdnSentTo.ClientID%>").val(name[0].trim())
        }

        function SelectedItemID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItem.ClientID%>").val(name[1].trim())
            $("#<%=hdnItems.ClientID%>").val(name[0].trim())
        }

        function SelectedItemIDPopup(source, eventArgs) {
            debugger;
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSearchGlobally.ClientID%>").val(name[1].trim())
            $("#<%=hdnItemPopupSearch.ClientID%>").val(name[0].trim())
        }

        function SelectedMajorGroupCategoryID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtGroupCategory.ClientID%>").val(name[1].trim())
            $("#<%=hdnCategory.ClientID%>").val(name[0].trim())
        }

        function SelectedOverGroupCategoryID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtOverGroup.ClientID%>").val(name[1].trim())
            $("#<%=hdnOverGroup.ClientID%>").val(name[0].trim())
        }

        function SelectedItemGroupCategoryID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItemGroup.ClientID%>").val(name[1].trim())
            $("#<%=hdnItemGroup.ClientID%>").val(name[0].trim())
        }

        function OnselectedValueDisplayintextbox(s, e) {
            debugger;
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


    function cancelClick() {
        var m = $find('modalbehavior');
        if (m) { m.hide(); }
        var p = document.getElementById('<%= Panl1.ClientID %>');
        if (p) {
            p.classList.remove('is-open');
            p.style.setProperty('display', 'none', 'important');
            p.setAttribute('data-prr-popup', 'closed');
        }
        window._prrForcePopup = false;
    }

    function isItemPopupShowing() {
        if (window._prrForcePopup) return true;
        try {
            var m = $find('modalbehavior');
            if (m) {
                if (typeof m.get_Visible === 'function' && m.get_Visible()) return true;
                if (m._visible === true) return true;
                if (m._backgroundElement) {
                    var bd = m._backgroundElement;
                    if (bd && bd.style && bd.style.display !== 'none' && bd.offsetParent !== null) return true;
                    if (bd && window.getComputedStyle(bd).display !== 'none' && window.getComputedStyle(bd).visibility !== 'hidden') return true;
                }
            }
        } catch (e) { }
        var bgs = document.querySelectorAll('.Background_AZ');
        for (var i = 0; i < bgs.length; i++) {
            var cs = window.getComputedStyle(bgs[i]);
            if (cs.display !== 'none' && cs.visibility !== 'hidden' && parseFloat(cs.opacity || '1') > 0) return true;
        }
        return false;
    }

    function ensureItemPopupVisible() {
        var id = '<%= Panl1.ClientID %>';
        if (!isItemPopupShowing()) return;

        // After async UpdatePanel refresh, prefer the newest panel (has grid rows) and drop orphans on body
        var nodes = document.querySelectorAll('[id="' + id + '"]');
        var p = null;
        for (var i = 0; i < nodes.length; i++) {
            if (nodes[i].getAttribute('data-prr-popup') === 'closed') continue;
            if (nodes[i].querySelector('table.hashoo-grid, table')) { p = nodes[i]; break; }
        }
        if (!p) p = document.getElementById(id);
        if (!p) return;
        if (p.getAttribute('data-prr-popup') === 'closed') return;

        for (var j = 0; j < nodes.length; j++) {
            if (nodes[j] !== p && nodes[j].parentNode) {
                nodes[j].parentNode.removeChild(nodes[j]);
            }
        }

        // Must be on body — form overflow / card stacking leaves popup under the dimmer (looks grey)
        if (p.parentNode !== document.body) {
            document.body.appendChild(p);
        }
        p.removeAttribute('data-prr-popup');
        p.classList.add('is-open');
        p.style.setProperty('display', 'flex', 'important');
        p.style.setProperty('flex-direction', 'column', 'important');
        p.style.setProperty('visibility', 'visible', 'important');
        p.style.setProperty('opacity', '1', 'important');
        p.style.setProperty('filter', 'none', 'important');
        p.style.setProperty('background', '#ffffff', 'important');
        p.style.setProperty('z-index', '100002', 'important');
        p.style.setProperty('position', 'fixed', 'important');
        p.style.setProperty('top', '50%', 'important');
        p.style.setProperty('left', '50%', 'important');
        p.style.setProperty('transform', 'translate(-50%, -50%)', 'important');
        var wrap = p.querySelector('.popup-grid-wrap');
        if (wrap) {
            wrap.style.setProperty('background', '#ffffff', 'important');
            wrap.style.setProperty('opacity', '1', 'important');
        }
        var grid = p.querySelector('table.hashoo-grid');
        if (grid) {
            grid.style.setProperty('background', '#ffffff', 'important');
            grid.style.setProperty('opacity', '1', 'important');
        }
    }

    // Keep calendar icons beside date textboxes (hashoo JS forces width:100% / display:block)
    function fixPrrDateLayout() {
        var tables = document.querySelectorAll('.prr-date-table');
        for (var i = 0; i < tables.length; i++) {
            var t = tables[i];
            t.style.setProperty('display', 'table', 'important');
            t.style.setProperty('width', '100%', 'important');
            t.style.setProperty('border-collapse', 'collapse', 'important');
            t.style.setProperty('table-layout', 'fixed', 'important');
            var cells = t.getElementsByTagName('td');
            for (var c = 0; c < cells.length; c++) {
                cells[c].style.setProperty('display', 'table-cell', 'important');
                cells[c].style.setProperty('vertical-align', 'middle', 'important');
            }
            if (cells.length > 1) {
                cells[1].style.setProperty('width', '28px', 'important');
                cells[1].style.setProperty('padding-left', '6px', 'important');
            }
            var inputs = t.getElementsByTagName('input');
            for (var n = 0; n < inputs.length; n++) {
                inputs[n].classList.add('no-hashoo-style');
                inputs[n].classList.remove('hashoo-form-control');
                inputs[n].style.setProperty('width', '100%', 'important');
                inputs[n].style.setProperty('display', 'block', 'important');
                inputs[n].style.setProperty('box-sizing', 'border-box', 'important');
            }
            var imgs = t.getElementsByTagName('img');
            for (var m = 0; m < imgs.length; m++) {
                imgs[m].style.setProperty('display', 'inline-block', 'important');
                imgs[m].style.setProperty('width', '22px', 'important');
                imgs[m].style.setProperty('height', '22px', 'important');
                imgs[m].style.setProperty('cursor', 'pointer', 'important');
                imgs[m].style.setProperty('vertical-align', 'middle', 'important');
            }
        }
    }
    if (window.addEventListener) {
        window.addEventListener('load', fixPrrDateLayout);
        document.addEventListener('DOMContentLoaded', fixPrrDateLayout);
    }
    if (typeof (Sys) !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            fixPrrDateLayout();
            ensureItemPopupVisible();
        });
    }
    setTimeout(fixPrrDateLayout, 0);
    setTimeout(fixPrrDateLayout, 300);
    setInterval(ensureItemPopupVisible, 300);
    </script>

</asp:Content>
