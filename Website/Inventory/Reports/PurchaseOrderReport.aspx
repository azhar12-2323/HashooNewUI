<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="PurchaseOrderReport.aspx.cs" Inherits="PurchaseOrderReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .col-md-12 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label { display: block !important; margin: 0 0 6px 0 !important; font-size: 13px !important; font-weight: 600 !important; color: #212529 !important; }
        .prr-page .form-control { display: block !important; width: 100% !important; max-width: 100% !important; height: 32px !important; padding: 4px 10px !important; font-size: 12px !important; border: 1px solid #ced4da !important; border-radius: 3px !important; box-sizing: border-box !important; background: #fff !important; }
        html body form .prr-page table.prr-date-table, .prr-page table.prr-date-table { width: 100% !important; max-width: 100% !important; border-collapse: collapse !important; border: 0 !important; table-layout: fixed !important; display: table !important; margin: 0 !important; }
        html body form .prr-page table.prr-date-table tr, .prr-page table.prr-date-table tr { display: table-row !important; }
        html body form .prr-page table.prr-date-table td, .prr-page table.prr-date-table td { display: table-cell !important; vertical-align: middle !important; border: 0 !important; padding: 0 !important; background: transparent !important; }
        .prr-page table.prr-date-table td.prr-date-input { width: auto !important; }
        .prr-page table.prr-date-table td.prr-date-icon { width: 28px !important; padding-left: 6px !important; white-space: nowrap !important; }
        html body form .prr-page table.prr-date-table input { width: 100% !important; max-width: 100% !important; min-width: 0 !important; display: block !important; margin: 0 !important; box-sizing: border-box !important; }
        html body form .prr-page table.prr-date-table img, .prr-page table.prr-date-table img { width: 22px !important; height: 22px !important; cursor: pointer !important; display: inline-block !important; vertical-align: middle !important; margin: 0 !important; float: none !important; position: static !important; }
        .prr-page .prr-show-articles { display: flex !important; align-items: center !important; gap: 10px !important; min-height: 32px !important; margin: 0 !important; }
        .prr-page .prr-show-articles input[type="checkbox"] {
            width: 50px !important; height: 25px !important; appearance: none !important; -webkit-appearance: none !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='-4 -4 8 8'%3e%3ccircle r='3' fill='%23fff'/%3e%3c/svg%3e") !important;
            background-position: left center !important; background-size: contain !important; background-repeat: no-repeat !important;
            border-radius: 25px !important; border: 2px solid #dee2e6 !important; background-color: #e9ecef !important;
            cursor: pointer !important; margin: 0 !important; flex: 0 0 50px !important; transition: all 0.3s ease !important;
        }
        .prr-page .prr-show-articles input[type="checkbox"]:checked { background-color: #28a745 !important; border-color: #28a745 !important; background-position: right center !important; }
        .prr-page .prr-show-articles span > label { display: none !important; }
        .prr-page .prr-show-articles .hashoo-switch-label { margin: 0 !important; font-size: 14px !important; font-weight: 600 !important; color: #2c3e50 !important; cursor: pointer !important; }
        .prr-page .PnlDesignBranches { background: #fff; border: 1px solid #ced4da; max-height: 200px; overflow-y: auto; padding: 8px; z-index: 1000; }
        .prr-actions { display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap; }
        .prr-page .prr-actions input[type="image"] { display: inline-block !important; vertical-align: middle !important; margin: 0 !important; }
        .prr-pager { display: flex; justify-content: center; align-items: center; flex-wrap: wrap; gap: 8px; margin-top: 16px; margin-bottom: 40px; }
        .prr-page .text-center { text-align: center !important; }
        .prr-page .hashoo-table-wrapper { width: 100%; overflow-x: auto; }
        .prr-page .hashoo-table-wrapper .table th, .prr-page .hashoo-table-wrapper .table td { white-space: nowrap; font-size: 12px; vertical-align: middle; }
        .prr-page .error { color: #dc3545; font-size: 12px; }
        @media (max-width: 992px) { .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; } }
        @media (max-width: 576px) { .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; } }

        .hashoo-main-content.prr-page,
        .prr-page .hashoo-container,
        .prr-page .card,
        .prr-page .card-body,
        .prr-page .form-group,
        .prr-page .row,
        .prr-page .col-md-4 { overflow: visible !important; position: relative; }
        .prr-page .form-group { position: relative !important; }
        .MyCalendar,
        .prr-page .MyCalendar { z-index: 200000 !important; }
        .MyCalendar .ajax__calendar_container { z-index: 200001 !important; }
        .MyCalendar .ajax__calendar_months[style*="visibility: hidden"],
        .MyCalendar .ajax__calendar_months[style*="visibility:hidden"],
        .MyCalendar .ajax__calendar_years[style*="visibility: hidden"],
        .MyCalendar .ajax__calendar_years[style*="visibility:hidden"] { visibility: hidden !important; }
        .MyCalendar .ajax__calendar_days,
        .MyCalendar .ajax__calendar_day,
        .MyCalendar .ajax__calendar_dayname { visibility: visible !important; color: #53539E !important; }
        .MyCalendar .ajax__calendar_title { visibility: visible !important; color: #fff !important; }
        .Background_AZ { background-color: rgba(0, 0, 0, 0.45) !important; position: fixed !important; top: 0 !important; left: 0 !important; width: 100% !important; height: 100% !important; z-index: 100000 !important; }
        .Popup_AZ {
            display: none !important; width: 910px !important; max-width: 95vw !important; height: auto !important; max-height: 90vh !important;
            overflow-x: hidden !important; overflow-y: auto !important; position: fixed !important; top: 50% !important; left: 50% !important;
            transform: translate(-50%, -50%) !important; z-index: 100002 !important; background: #ffffff !important; border: 3px solid #0d6efd !important;
            padding: 14px !important; box-shadow: 0 8px 30px rgba(0,0,0,0.25) !important; box-sizing: border-box !important;
            opacity: 1 !important; filter: none !important;
        }
        .Popup_AZ.is-open,
        .Popup_AZ[style*="display:block"],
        .Popup_AZ[style*="display: block"],
        .Popup_AZ[style*="display:flex"],
        .Popup_AZ[style*="display: flex"],
        .Popup_AZ[style*="visibility: visible"],
        .Popup_AZ[style*="visibility:visible"] {
            display: flex !important; flex-direction: column !important; visibility: visible !important; opacity: 1 !important;
        }
        .Popup_AZ .Item-Dailog-content-header {
            display: flex !important; align-items: center !important; justify-content: space-between !important; gap: 10px !important;
            flex-wrap: wrap !important; margin: 0 0 12px 0 !important; padding: 10px 12px !important; background: #e9ecef !important;
            border-radius: 4px !important; width: 100% !important; box-sizing: border-box !important; position: static !important; top: auto !important;
        }
        .Popup_AZ .Item-Dailog-content-header > div { width: auto !important; margin: 0 !important; position: static !important; top: auto !important; }
        .Popup_AZ .Item-Dailog-content-header p {
            margin: 0 !important; padding: 0 !important; color: #0d6efd !important; font-weight: 600 !important; font-size: 15px !important;
            white-space: nowrap !important; position: static !important; top: auto !important;
        }
        .Popup_AZ .AHSearchWrapper {
            margin: 0 !important; width: auto !important; max-width: none !important; display: flex !important; gap: 8px !important;
            align-items: center !important; flex: 1 1 280px !important; float: none !important; position: static !important;
        }
        .Popup_AZ .AHSearchWrapper input[type="text"] {
            height: 34px !important; width: 100% !important; min-width: 180px !important; max-width: 360px !important;
            padding: 4px 10px !important; box-sizing: border-box !important; float: none !important; display: inline-block !important;
        }
        .Popup_AZ .AHSearchWrapper input[type="submit"],
        .Popup_AZ .AHSearchWrapper input[type="button"],
        .Popup_AZ .AHSearchWrapper .hashoo-btn {
            flex: 0 0 auto !important; height: 34px !important; margin: 0 !important; float: none !important; white-space: nowrap !important;
        }
        .Popup_AZ .popup-error { display: block !important; margin: 4px 0 0 0 !important; float: none !important; font-size: 12px !important; }
        #ahDropDownClose, .Popup_AZ #ahDropDownClose {
            float: none !important; margin: 0 !important; cursor: pointer !important; color: #0d6efd !important;
            flex: 0 0 auto !important; position: static !important;
        }
        .Popup_AZ #ahDropDownClose i { float: none !important; margin: 0 !important; font-size: 24px !important; }
        .Popup_AZ .ButtongSettings,
        .Popup_AZ div.ButtongSettings,
        .Popup_AZ .popup-actions {
            margin: 0 0 12px 0 !important; margin-left: 0 !important; padding: 0 !important; float: none !important;
            position: static !important; width: 100% !important; text-align: left !important; display: block !important; clear: both !important;
        }
        .Popup_AZ .ButtongSettings input,
        .Popup_AZ .popup-actions input,
        .Popup_AZ input.ButtongSettings {
            margin: 0 !important; margin-left: 0 !important; float: none !important; position: static !important;
            display: inline-block !important; width: auto !important; max-width: 100% !important; white-space: nowrap !important;
        }
        .Popup_AZ .popup-grid-wrap {
            width: 100% !important; max-width: 100% !important; margin: 0 !important; padding: 0 !important;
            position: relative !important; overflow-x: auto !important; clear: both !important; min-height: 120px !important;
            border-radius: 4px !important; box-shadow: 0 1px 3px rgba(0,0,0,0.1) !important; border: 1px solid #dee2e6 !important;
        }
        .Popup_AZ .popup-grid-wrap table.hashoo-grid,
        .Popup_AZ table.hashoo-grid {
            width: 100% !important; max-width: 100% !important; display: table !important; margin: 0 !important;
            border-collapse: separate !important; border-spacing: 0 !important; background: #fff !important;
        }
        .Popup_AZ .hashoo-grid .hashoo-grid-header,
        .Popup_AZ .hashoo-grid .hashoo-grid-header th,
        .Popup_AZ .hashoo-grid th {
            background: #495057 !important; color: #fff !important; font-weight: 700 !important; font-size: 13px !important;
            text-align: center !important; padding: 12px 8px !important; border: none !important;
            white-space: nowrap !important; vertical-align: middle !important;
        }
        .Popup_AZ .hashoo-grid .hashoo-grid-row td,
        .Popup_AZ .hashoo-grid .hashoo-grid-alt-row td,
        .Popup_AZ .hashoo-grid td {
            padding: 10px 8px !important; font-size: 13px !important; color: #212529 !important; vertical-align: middle !important;
            border-bottom: 1px solid #dee2e6 !important; border-right: 1px solid #dee2e6 !important; background: #ffffff !important;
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
            padding: 28px 16px !important; text-align: center !important; color: #6c757d !important; font-style: italic !important; font-size: 14px !important;
        }
        .Popup_AZ .hashoo-grid input[type="checkbox"] {
            width: 16px !important; height: 16px !important; margin: 0 auto !important; display: block !important; cursor: pointer !important;
        }
        .Popup_AZ .popup-sep {
            display: block !important; height: 1px !important; border: 0 !important; border-top: 1px solid #ccc !important;
            margin: 0 0 12px 0 !important; padding: 0 !important; width: 100% !important;
        }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-main-content prr-page">
                <div class="hashoo-container">

                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Purchase Order Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Purchase Order Report</p>
                    </div>

                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>
                    <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                    <asp:HiddenField ID="hdnItems" runat="server" />
                    <asp:HiddenField ID="hdnSentTo" runat="server" />
                    <asp:HiddenField ID="hdnSupplier" runat="server" />
                    <asp:HiddenField ID="hdnMajorGroup" runat="server" />
                    <asp:HiddenField ID="hdnOverGroup" runat="server" />
                    <asp:HiddenField ID="hdnItemGroup" runat="server" />
                    <asp:HiddenField ID="hdnItemPopupSearch" runat="server" />

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                                <i class="fa fa-filter"></i> Filter Criteria
                            </h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" EnableTheming="false" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Prepared By</label>
                                        <asp:TextBox ID="txtPreparedBy" ReadOnly="true" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:Panel ID="PnlPrepared" runat="server" CssClass="PnlDesignBranches">
                                            <asp:CheckBoxList ID="cblPrepared" runat="server" DataTextField="Employee_Name" DataValueField="User_ID" AutoPostBack="true" OnTextChanged="cblPrepared_TextChanged">
                                            </asp:CheckBoxList>
                                        </asp:Panel>
                                        <asp:PopupControlExtender ID="PcePrepared" runat="server" TargetControlID="txtPreparedBy" PopupControlID="PnlPrepared" Position="Bottom">
                                        </asp:PopupControlExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Budget Status</label>
                                        <asp:DropDownList ID="ddlBudgeted" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Budgeted" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Non-Budgeted" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Catalogue</label>
                                        <asp:DropDownList ID="ddlCatalogue" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Catalogue" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Non-Catalogue" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Expenditure Type</label>
                                        <asp:DropDownList ID="ddlExpenditure" runat="server" CssClass="form-control" EnableTheming="false" AutoPostBack="true" OnSelectedIndexChanged="ddlPRType_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>PO Type</label>
                                        <asp:DropDownList ID="ddlPRType" runat="server" CssClass="form-control" EnableTheming="false" AutoPostBack="true" OnSelectedIndexChanged="ddlPRType_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" EnableTheming="false" ReadOnly="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="ValidityDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ValidityDateCalender" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="ValidityDateImage" PopupPosition="BottomRight">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" EnableTheming="false" ReadOnly="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="ValidityToImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ValidityToCalender" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ValidityToImage" PopupPosition="BottomRight">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label><asp:Label ID="lblCERType" runat="server"> CER Type </asp:Label></label>
                                        <asp:DropDownList ID="ddlCERType" runat="server" CssClass="form-control" EnableTheming="false" Enabled="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Article</label>
                                        <asp:TextBox ID="txtItem" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceItems" runat="server" ServiceMethod="GetItemList"
                                            TargetControlID="txtItem" CompletionListElementID="Div2" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div2"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Last Sent To</label>
                                        <asp:TextBox ID="txtSentTo" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                                            TargetControlID="txtSentTo" CompletionListElementID="Div3" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div3"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>&nbsp;</label>
                                        <asp:Button ID="btnPopup" runat="server" Text="Search by Multiple Item / Article"
                                            CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false"
                                            OnClick="btnPopup_Click" UseSubmitBehavior="false" CausesValidation="false" />
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Supplier</label>
                                        <asp:TextBox ID="txtSupplier" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSupplier" runat="server" ServiceMethod="GetSupplierList"
                                            TargetControlID="txtSupplier" CompletionListElementID="Div5" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSupplierID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div5"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>PO ID</label>
                                        <asp:TextBox ID="txtPOID" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Status</label>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" EnableTheming="false">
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
                                        <label>Final Approval</label>
                                        <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Over Group</label>
                                        <asp:TextBox ID="txtOverGroup" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceOverGroup" runat="server" ServiceMethod="GetOverGroupCategoryList"
                                            TargetControlID="txtOverGroup" CompletionListElementID="Div4" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOverGroupCategoryID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div4"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Major Group</label>
                                        <asp:TextBox ID="txtGroupCategory" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceGroupCategory" runat="server" ServiceMethod="GetMajorGroupCategoryList"
                                            TargetControlID="txtGroupCategory" CompletionListElementID="Div6" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedMajorGroupCategoryID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div6"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Item Group</label>
                                        <asp:TextBox ID="txtItemGroup" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceItemGroup" runat="server" ServiceMethod="GetItemGroupCategoryList"
                                            TargetControlID="txtItemGroup" CompletionListElementID="Div7" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemGroupCategoryID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div7"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Close</label>
                                        <asp:DropDownList ID="ddlClosed" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Closed" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Not Closed" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Pending Action</label>
                                        <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>RFQ No</label>
                                        <asp:TextBox ID="txtImportRefNo" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>RFQ Type</label>
                                        <asp:DropDownList ID="ddlRFQType" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Delivery Terms</label>
                                        <asp:DropDownList ID="ddlDeliveryTerms" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Bidding Type</label>
                                        <asp:DropDownList ID="ddlCompetitiveBidding" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Payment Terms</label>
                                        <asp:DropDownList ID="ddlPaymentTerms" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Delivery Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtDeliveryDate" runat="server" CssClass="form-control no-hashoo-style" EnableTheming="false" placeholder="dd/MM/yyyy" />
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgtxtDeliveryDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <asp:CalendarExtender ID="txtDeliveryDate_CalendarExtender" Format="dd/MM/yyyy" CssClass="MyCalendar" runat="server" Enabled="True" TargetControlID="txtDeliveryDate" PopupButtonID="imgtxtDeliveryDate" PopupPosition="BottomRight">
                                        </asp:CalendarExtender>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>RFQ Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtRFQDate" runat="server" CssClass="form-control no-hashoo-style" EnableTheming="false" placeholder="dd/MM/yyyy" />
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgRFQDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <asp:CalendarExtender ID="txtRFQDate_CalendarExtender1" Format="dd/MM/yyyy" CssClass="MyCalendar" runat="server" Enabled="True" TargetControlID="txtRFQDate" PopupButtonID="imgRFQDate" PopupPosition="BottomRight">
                                        </asp:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <asp:Label ID="lblPOPreparedFor" runat="server" Visible="false" Text="PO Prepared For"></asp:Label>
                                        <asp:DropDownList ID="ddlPOPreparedFor" Visible="false" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>MC PO</label>
                                        <asp:DropDownList ID="ddlMCPO" runat="server" CssClass="form-control" EnableTheming="false">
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
                                        <label>&nbsp;</label>
                                        <div class="prr-show-articles">
                                            <asp:CheckBox ID="ChkShowArticles" runat="server" Text="" />
                                            <label class="hashoo-switch-label" for="<%= ChkShowArticles.ClientID %>">Show Articles</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-12 text-center">
                                    <div class="prr-actions">
                                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" OnClick="btnSearch_Click" />
                                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" Style="display: inline-block; vertical-align: middle;" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <asp:UpdatePanel ID="UpdatePanel3509" runat="server">
                        <ContentTemplate>
                            <asp:Button ID="btnLoadItems" runat="server" Visible="false" CssClass="button" Text="Add Item"></asp:Button>
                        </ContentTemplate>
                    </asp:UpdatePanel>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                                <i class="fa fa-list"></i> Purchase Order List
                            </h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="hashoo-table-wrapper table-responsive">
                                <asp:GridView ID="gvReport" runat="server" Width="140%" EmptyDataText="No Data Found!" ShowFooter="False" AutoGenerateColumns="False" GridLines="None" EnableTheming="false" CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PO ID">
                                            <ItemTemplate>
                                                <a href='<%# "/Procurement/Transaction/PurchaseOrder.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"POSentTo") +"&POID="+ DataBinder.Eval(Container.DataItem,"Purchase_Order_ID") %>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Purchase_Order_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Subject" HeaderText="Subject"></asp:BoundField>
                                        <asp:BoundField DataField="PR_Transaction_ID" HeaderText="PR ID" ItemStyle-Wrap="true"></asp:BoundField>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                        <asp:BoundField DataField="POPreparedFor" HeaderText="PO Prepared For"></asp:BoundField>
                                        <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Exp Type"></asp:BoundField>
                                        <asp:BoundField DataField="AMR_Type_Name" HeaderText="PO Type"></asp:BoundField>
                                        <asp:BoundField DataField="Cer_Type_Name" HeaderText="CER Type"></asp:BoundField>
                                        <asp:BoundField DataField="Import_Ref_No" HeaderText="RFQ No."></asp:BoundField>
                                        <asp:BoundField DataField="RFQ_Date" HeaderText="RFQ Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="RFQType_Name" HeaderText="RFQ Type"></asp:BoundField>
                                        <asp:BoundField DataField="Delivery_Terms" HeaderText="Delivery Terms"></asp:BoundField>
                                        <asp:BoundField DataField="Delivery_Date" HeaderText="Delivery Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Bidding_Process" HeaderText="Bidding Type"></asp:BoundField>
                                        <asp:BoundField DataField="Payment_Terms" HeaderText="Payment Terms"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                        <asp:BoundField DataField="OverGroup" HeaderText="Over Group"></asp:BoundField>
                                        <asp:BoundField DataField="MajorGroup" HeaderText="Major Group"></asp:BoundField>
                                        <asp:BoundField DataField="ItemGroup" HeaderText="Item Group"></asp:BoundField>
                                        <asp:BoundField DataField="Article_ID" HeaderText="Article ID"></asp:BoundField>
                                        <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Quantity" DataFormatString="{0:N2}" HeaderText="Quantity"></asp:BoundField>
                                        <asp:BoundField DataField="Measurement_Type" HeaderText="UoM"></asp:BoundField>
                                        <asp:BoundField DataField="Unit_Price" DataFormatString="{0:N2}" HeaderText="Unit Price"></asp:BoundField>
                                        <asp:BoundField DataField="GSTPercentage" HeaderText="GST %"></asp:BoundField>
                                        <asp:BoundField DataField="GSTAmount" HeaderText="GST Amount"></asp:BoundField>
                                        <asp:BoundField DataField="Total_Price" HeaderText="Total Price" DataFormatString="{0:##,##0.##}"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Budgeted" HeaderText="Budget Status"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Catalogue" HeaderText="Catalogue"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To_Date" HeaderText="Sent To Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                                        <asp:BoundField DataField="Is_last_Approval" HeaderText="Final Approval"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Closed" HeaderText="Closed"></asp:BoundField>
                                        <asp:BoundField DataField="Status" HeaderText="Status"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" />
                                </asp:GridView>
                            </div>
                            <div class="prr-pager">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                <asp:Label ID="lblPageText1" runat="server" Visible="False"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False"></asp:Label>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

    <%-- Modal inside UpdatePanel: async open/search refreshes grid with no full page refresh --%>
    <div style="display: none">
        <asp:Button ID="btnPopupTarget" runat="server" Text="" CausesValidation="false" UseSubmitBehavior="false" />
        <asp:Button ID="Cancel" runat="server" Text="Cancel" />
    </div>
    <ajaxToolkit:ModalPopupExtender ID="mp1" runat="server" PopupControlID="Panl1" BehaviorID="modalbehavior"
        TargetControlID="btnPopupTarget" CancelControlID="Cancel" BackgroundCssClass="Background_AZ" OnCancelScript="cancelClick();">
    </ajaxToolkit:ModalPopupExtender>
    <asp:Panel ID="Panl1" runat="server" CssClass="Popup_AZ">
        <div class="Item-Dailog-content-header">
            <div>
                <p>Item / Article Search</p>
                <asp:Label ID="lblerror2" runat="server" CssClass="error popup-error"></asp:Label>
            </div>
            <div class="AHSearchWrapper">
                <asp:TextBox ID="txtSearchGlobally" runat="server" SkinID="ah-textbox-dashboard" placeholder="Search by Item / Article Name" MaxLength="100" EnableTheming="false"></asp:TextBox>
                <asp:AutoCompleteExtender ID="aceSearchByItem" runat="server" ServiceMethod="GetTransactionByItemName"
                    TargetControlID="txtSearchGlobally" CompletionListElementID="DivPopupSearch" CompletionInterval="0"
                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                    CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemIDPopup">
                </asp:AutoCompleteExtender>
                <asp:Button ID="btnPopupSearch" runat="server" Text="Search" OnClick="btnPopupSearch_Click" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" />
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

        function SelectedSupplierID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSupplier.ClientID%>").val(name[1].trim())
            $("#<%=hdnSupplier.ClientID%>").val(name[0].trim())
        }

        function SelectedMajorGroupCategoryID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtGroupCategory.ClientID%>").val(name[1].trim())
            $("#<%=hdnMajorGroup.ClientID%>").val(name[0].trim())
        }

        function SelectedItemIDPopup(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSearchGlobally.ClientID%>").val(name[1].trim())
            $("#<%=hdnItemPopupSearch.ClientID%>").val(name[0].trim())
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
            var nodes = document.querySelectorAll('[id="' + id + '"]');
            var p = null;
            for (var i = 0; i < nodes.length; i++) {
                if (nodes[i].getAttribute('data-prr-popup') === 'closed') continue;
                if (nodes[i].querySelector('table.hashoo-grid, table')) { p = nodes[i]; break; }
            }
            if (!p) p = document.getElementById(id);
            if (!p || p.getAttribute('data-prr-popup') === 'closed') return;
            for (var j = 0; j < nodes.length; j++) {
                if (nodes[j] !== p && nodes[j].parentNode) nodes[j].parentNode.removeChild(nodes[j]);
            }
            if (p.parentNode !== document.body) document.body.appendChild(p);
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
            if (wrap) { wrap.style.setProperty('background', '#ffffff', 'important'); wrap.style.setProperty('opacity', '1', 'important'); }
            var grid = p.querySelector('table.hashoo-grid');
            if (grid) { grid.style.setProperty('background', '#ffffff', 'important'); grid.style.setProperty('opacity', '1', 'important'); }
        }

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
