<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="MasterCatalogueReport.aspx.cs" Inherits="MasterCatalogueReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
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
        html body form .prr-page table.prr-date-table,
        .prr-page table.prr-date-table {
            width: 100% !important; max-width: 100% !important; border-collapse: collapse !important;
            border: 0 !important; table-layout: fixed !important; display: table !important; margin: 0 !important;
        }
        html body form .prr-page table.prr-date-table tr, .prr-page table.prr-date-table tr { display: table-row !important; }
        html body form .prr-page table.prr-date-table td, .prr-page table.prr-date-table td {
            display: table-cell !important; vertical-align: middle !important; border: 0 !important; padding: 0 !important; background: transparent !important;
        }
        .prr-page table.prr-date-table td.prr-date-input { width: auto !important; }
        .prr-page table.prr-date-table td.prr-date-icon { width: 28px !important; padding-left: 6px !important; white-space: nowrap !important; }
        html body form .prr-page table.prr-date-table input {
            width: 100% !important; max-width: 100% !important; min-width: 0 !important; display: block !important; margin: 0 !important; box-sizing: border-box !important;
        }
        html body form .prr-page table.prr-date-table img, .prr-page table.prr-date-table img {
            width: 22px !important; height: 22px !important; cursor: pointer !important; display: inline-block !important; vertical-align: middle !important; margin: 0 !important;
        }
        .prr-page .prr-show-articles {
            display: flex !important; align-items: center !important; gap: 10px !important; min-height: 32px !important; margin: 0 !important;
        }
        .prr-page .prr-show-articles input[type="checkbox"] {
            width: 50px !important; height: 25px !important; appearance: none !important; -webkit-appearance: none !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='-4 -4 8 8'%3e%3ccircle r='3' fill='%23fff'/%3e%3c/svg%3e") !important;
            background-position: left center !important; background-size: contain !important; background-repeat: no-repeat !important;
            border-radius: 25px !important; border: 2px solid #dee2e6 !important; background-color: #e9ecef !important;
            cursor: pointer !important; margin: 0 !important; flex: 0 0 50px !important; transition: all 0.3s ease !important;
        }
        .prr-page .prr-show-articles input[type="checkbox"]:checked {
            background-color: #28a745 !important; border-color: #28a745 !important; background-position: right center !important;
        }
        .prr-page .prr-show-articles span > label { display: none !important; }
        .prr-page .prr-show-articles .hashoo-switch-label {
            margin: 0 !important; font-size: 14px !important; font-weight: 600 !important; color: #2c3e50 !important; cursor: pointer !important;
        }
        .prr-page .PnlDesignBranches {
            background: #fff; border: 1px solid #ced4da; max-height: 200px; overflow-y: auto; padding: 8px; z-index: 1000;
        }
        .prr-actions {
            display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap;
        }
        .prr-pager {
            display: flex; justify-content: center; align-items: center; flex-wrap: wrap; gap: 8px;
            margin-top: 16px; margin-bottom: 40px;
        }
        @media (max-width: 992px) {
            .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; }
        }
        @media (max-width: 576px) {
            .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; }
        }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>

            <div class="hashoo-main-content prr-page">
                <div class="hashoo-container">

                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Master Catalogue Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Master Catalogue Report</p>
                    </div>

                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>
                    <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                    <asp:HiddenField ID="hdnItems" runat="server" />
                    <asp:HiddenField ID="hdnSentTo" runat="server" />
                    <asp:HiddenField ID="hdnCategory" runat="server" />
                    <asp:HiddenField ID="hdnAMRAttachment" runat="server"></asp:HiddenField>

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
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" EnableTheming="false"
                                            AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Master Catalogue ID</label>
                                        <asp:TextBox ID="txtBPOID" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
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
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Supplier</label>
                                        <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                         <label>Prepared For</label>
                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control" EnableTheming="false"
                                                    placeholder="Select properties"></asp:TextBox>
                                                <asp:Panel ID="PnlCust" runat="server" CssClass="PnlDesignBranches">
                                                    <asp:CheckBoxList ID="cblBranch" runat="server" DataTextField="Branch_Name" DataValueField="Branch_ID"
                                                        AutoPostBack="true" OnTextChanged="cblBranch_TextChanged">
                                                    </asp:CheckBoxList>
                                                </asp:Panel>
                                                <asp:PopupControlExtender ID="PceSelectCustomer" runat="server" TargetControlID="txtBranch"
                                                    PopupControlID="PnlCust" Position="Bottom">
                                                </asp:PopupControlExtender>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Last Sent To</label>
                                        <asp:TextBox ID="txtSentTo" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                                            TargetControlID="txtSentTo" CompletionListElementID="Div3" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div3"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Over Group</label>
                                        <asp:TextBox ID="txtGroupCategory" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceGroupCategory" runat="server" ServiceMethod="GetCategoryList"
                                            TargetControlID="txtGroupCategory" CompletionListElementID="Div4" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedCategoryID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div4"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Item / Article</label>
                                        <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceItems" runat="server" ServiceMethod="GetItemList"
                                            TargetControlID="txtItem" CompletionListElementID="Div2" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div2"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Status</label>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                            <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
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
                                        <label>Effective Date From</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtEffectiveFrom" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgEffecctiveFrom" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceEffecctiveFrom" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtEffectiveFrom" Format="dd/MM/yyyy" PopupButtonID="imgEffecctiveFrom">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Expiry Date From</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtValidityFrom" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgValidityFrom" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceValidityFrom" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtValidityFrom" Format="dd/MM/yyyy" PopupButtonID="imgValidityFrom">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Prepared By</label>
                                        <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetEmployeeList"
                                            TargetControlID="txtPreparedBy" CompletionListElementID="Div1" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedEmployeeID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div1"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Effective Date To</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtEffectiveTo" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgEffecctiveTo" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="CalEffecctiveTo" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtEffectiveTo" Format="dd/MM/yyyy" PopupButtonID="imgEffecctiveTo">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Expiry Date To</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtValidityTo" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10"
                                                        EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgValidityTo" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceValidityTo" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtValidityTo" Format="dd/MM/yyyy" PopupButtonID="imgValidityTo">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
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
                                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View"
                                            CssClass="hashoo-btn hashoo-btn-primary" OnClick="btnSearch_Click" />
                                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                            Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel"
                                            Style="display: inline-block; vertical-align: middle;" />
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                                <i class="fa fa-list"></i> Report List
                            </h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="hashoo-table-wrapper table-responsive">
                                <asp:GridView ID="gvReport" runat="server" Width="100%" EmptyDataText="No Data Found."
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="None" EnableTheming="false"
                                    CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Master Catalogue ID">
                                            <ItemTemplate>
                                                <a href='<%# "/Procurement/Transaction/CreateMasterCatalogue.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") +"&BPOID="+ DataBinder.Eval(Container.DataItem,"BPO_ID") %>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "BPO_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                                </a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Parent BPO Ref No." HeaderText="Parent Ref No."></asp:BoundField>
                                        <asp:BoundField DataField="Version Details" HeaderText="Version Details"></asp:BoundField>
                                        <asp:TemplateField HeaderText="Version">
                                            <ItemTemplate>
                                                <a href='<%# "../../Procurement/Reports/MasterCatalogueChildReport.aspx?MCTransactionID=" + DataBinder.Eval(Container.DataItem, "Transaction_ID")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>);"
                                                    target="_blank">View Version</a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Subject" HeaderText="Subject"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared For" HeaderText="Prepared For"></asp:BoundField>
                                        <asp:BoundField DataField="Effective_Date" HeaderText="Effective Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Validity_Date" HeaderText="Expiry Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                        <asp:BoundField DataField="Distributor" HeaderText="Distributor"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="Created_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Category_Name" HeaderText="Over Group"></asp:BoundField>
                                        <asp:BoundField DataField="Article_ID" HeaderText="Article ID"></asp:BoundField>
                                        <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                        <asp:BoundField DataField="Quantity" DataFormatString="{0:N2}" HeaderText="Quantity"></asp:BoundField>
                                        <asp:BoundField DataField="Unit_Price" DataFormatString="{0:N2}" HeaderText="Unit Price"></asp:BoundField>
                                        <asp:BoundField DataField="Total_Price" DataFormatString="{0:N2}" HeaderText="Total Price"></asp:BoundField>
                                        <asp:BoundField DataField="Measurement_Type" HeaderText="UoM"></asp:BoundField>
                                        <asp:BoundField DataField="TAT_Days" HeaderText="Delivery Lead Time (Days)"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To" HeaderText="Last Sent To"></asp:BoundField>
                                        <asp:BoundField DataField="Comments/Justification" HeaderText="Comments/Justification"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To_Date" HeaderText="Sent To Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                                        <asp:BoundField DataField="Is_last_Approval" HeaderText="Final Approval"></asp:BoundField>
                                        <asp:BoundField DataField="Status_ID" HeaderText="Status"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" />
                                </asp:GridView>
                            </div>

                            <div class="prr-pager">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                <asp:Label ID="lblPageText1" runat="server" Visible="False"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False"></asp:Label>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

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

        function SelectedCategoryID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtGroupCategory.ClientID%>").val(name[1].trim())
            $("#<%=hdnCategory.ClientID%>").val(name[0].trim())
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
                }
            }
        }
        if (window.addEventListener) {
            window.addEventListener('load', fixPrrDateLayout);
            document.addEventListener('DOMContentLoaded', fixPrrDateLayout);
        }
        if (typeof (Sys) !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(fixPrrDateLayout);
        }
        setTimeout(fixPrrDateLayout, 0);
        setTimeout(fixPrrDateLayout, 300);
    </script>
</asp:Content>
