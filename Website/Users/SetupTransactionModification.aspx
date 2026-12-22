<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="SetupTransactionModification.aspx.cs" Inherits="Users_SetupTransactionModification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="server">
    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
        .stm-page .row {
            display: flex !important;
            flex-wrap: wrap !important;
            margin: 0 -10px !important;
        }
        .stm-page .col-md-4,
        .stm-page .col-md-6,
        .stm-page .col-md-12 {
            padding: 0 10px !important;
            box-sizing: border-box !important;
        }
        .stm-page .col-md-4 {
            width: 33.333% !important;
            max-width: 33.333% !important;
            flex: 0 0 33.333% !important;
        }
        .stm-page .col-md-6 {
            width: 50% !important;
            max-width: 50% !important;
            flex: 0 0 50% !important;
        }
        .stm-page .col-md-12 {
            width: 100% !important;
            max-width: 100% !important;
            flex: 0 0 100% !important;
        }
        .stm-page .form-group {
            margin-bottom: 14px !important;
        }
        .stm-page .form-group > label {
            display: block !important;
            margin: 0 0 6px 0 !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            color: #212529 !important;
        }
        .stm-page .form-control,
        .stm-page select.hashoo-form-control,
        .stm-page input.hashoo-form-control,
        .stm-page textarea.hashoo-form-control {
            display: block !important;
            width: 100% !important;
            max-width: 100% !important;
            height: 40px !important;
            padding: 8px 12px !important;
            font-size: 14px !important;
            border: 1px solid #ced4da !important;
            border-radius: 4px !important;
            box-sizing: border-box !important;
            background: #fff !important;
        }
        .stm-page textarea.hashoo-form-control {
            height: auto !important;
            min-height: 80px !important;
        }
        .stm-page .chzn-container {
            display: none !important;
        }
        html body form .stm-page select.hashoo-form-control {
            appearance: auto !important;
            -webkit-appearance: menulist !important;
            -moz-appearance: menulist !important;
        }

        /* Date textbox + calendar icon on one line */
        html body form .stm-page table.stm-date-table,
        .stm-page table.stm-date-table {
            width: 100% !important;
            border-collapse: collapse !important;
            border: 0 !important;
            table-layout: fixed !important;
            margin: 0 !important;
        }
        .stm-page table.stm-date-table td {
            border: 0 !important;
            padding: 0 !important;
            vertical-align: middle !important;
            background: transparent !important;
        }
        .stm-page table.stm-date-table td.stm-date-icon {
            width: 28px !important;
            padding-left: 6px !important;
        }
        .stm-page table.stm-date-table img {
            width: 22px !important;
            height: 22px !important;
            cursor: pointer !important;
            display: inline-block !important;
            vertical-align: middle !important;
        }

        .stm-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 8px;
        }
        .stm-pager {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 16px;
            margin-bottom: 40px;
        }
        html body form .stm-page .stm-grid {
            width: 100% !important;
            border-collapse: collapse !important;
        }
        html body form .stm-page .stm-grid th {
            background: #495057 !important;
            color: #fff !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            text-align: center !important;
            padding: 10px 8px !important;
        }
        html body form .stm-page .stm-grid td {
            text-align: center !important;
            vertical-align: middle !important;
            padding: 10px 8px !important;
            border-bottom: 1px solid #dee2e6 !important;
        }
        html body form .stm-page .stm-grid tr:nth-child(even) td {
            background: #f8f9fa !important;
        }

        @media (max-width: 992px) {
            .stm-page .col-md-4,
            .stm-page .col-md-6 {
                width: 100% !important;
                max-width: 100% !important;
                flex: 0 0 100% !important;
            }
        }
    </style>

    <div class="hashoo-container stm-page">
        <div class="row hashoo-mb-3">
            <div class="col-md-12">
                <h4 class="hashoo-page-title">Setup Transaction Modification</h4>
                <p class="hashoo-page-subtitle">Fields marked with <span class="hashoo-text-danger">*</span> are mandatory</p>
            </div>
        </div>

        <asp:UpdatePanel ID="UpdatePanelMain" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="hashoo-card hashoo-mb-3">
                    <div class="hashoo-card-body">
                        <div class="hashoo-text-center hashoo-mb-3">
                            <asp:Label ID="lblError" runat="server" CssClass="hashoo-text-danger no-hashoo-style"></asp:Label>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="hashoo-form-label required" for="<%= ddlSearchMode.ClientID %>">Search Mode</label>
                                    <asp:DropDownList ID="ddlSearchMode" runat="server" AutoPostBack="true"
                                        EnableTheming="false" CssClass="hashoo-form-control"
                                        OnSelectedIndexChanged="ddlSearchMode_SelectedIndexChanged">
                                        <asp:ListItem Value="DateRange" Text="By Date Range" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="TransactionID" Text="By Transaction ID"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <asp:Panel ID="trDateRange" runat="server">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label class="hashoo-form-label required" for="<%= ddlTransaction.ClientID %>">Transaction Type</label>
                                        <asp:DropDownList ID="ddlTransaction" runat="server" EnableTheming="false" CssClass="hashoo-form-control">
                                            <asp:ListItem Value="">--Select--</asp:ListItem>
                                            <asp:ListItem Value="PR" Text="Purchase Request"></asp:ListItem>
                                            <asp:ListItem Value="PO" Text="Purchase Order"></asp:ListItem>
                                            <asp:ListItem Value="RN" Text="Receipt Note"></asp:ListItem>
                                            <asp:ListItem Value="IR" Text="Issue Request"></asp:ListItem>
                                            <asp:ListItem Value="IN" Text="Issue Note"></asp:ListItem>
                                            <asp:ListItem Value="GP" Text="Gate Pass"></asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvTransaction" runat="server" CssClass="hashoo-text-danger"
                                            ValidationGroup="SearchValidation" ControlToValidate="ddlTransaction" InitialValue=""
                                            ErrorMessage="Transaction Type is required." Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label class="hashoo-form-label required" for="<%= txtFromDate.ClientID %>">From Date</label>
                                        <table class="stm-date-table no-hashoo-style">
                                            <tr>
                                                <td class="stm-date-input">
                                                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="hashoo-form-control no-hashoo-style" MaxLength="10"></asp:TextBox>
                                                </td>
                                                <td class="stm-date-icon">
                                                    <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" CssClass="hashoo-text-danger"
                                            ValidationGroup="SearchValidation" ErrorMessage="From Date is required."
                                            ControlToValidate="txtFromDate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label class="hashoo-form-label required" for="<%= txtToDate.ClientID %>">To Date</label>
                                        <table class="stm-date-table no-hashoo-style">
                                            <tr>
                                                <td class="stm-date-input">
                                                    <asp:TextBox ID="txtToDate" runat="server" CssClass="hashoo-form-control no-hashoo-style" MaxLength="10"></asp:TextBox>
                                                </td>
                                                <td class="stm-date-icon">
                                                    <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" CssClass="hashoo-text-danger"
                                            ValidationGroup="SearchValidation" ErrorMessage="To Date is required."
                                            ControlToValidate="txtToDate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="trTransactionID" runat="server" Visible="false">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="hashoo-form-label required" for="<%= txtTransactionID.ClientID %>">Transaction ID</label>
                                        <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvTransactionID" runat="server" CssClass="hashoo-text-danger"
                                            ValidationGroup="SearchValidation" ControlToValidate="txtTransactionID"
                                            ErrorMessage="Transaction ID is required!" Display="Dynamic"
                                            SetFocusOnError="true" Enabled="false"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label class="hashoo-form-label required" for="<%= txtComments.ClientID %>">Comment</label>
                                    <asp:TextBox ID="txtComments" runat="server" CssClass="hashoo-form-control" TextMode="MultiLine"
                                        Rows="3" MaxLength="500"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvtxtComments" runat="server" CssClass="hashoo-text-danger"
                                        ValidationGroup="SaveValidation" ControlToValidate="txtComments"
                                        ErrorMessage="Comment is required!" Display="Dynamic"
                                        SetFocusOnError="true" EnableViewState="False"></asp:RequiredFieldValidator>
                                </div>
                            </div>
                        </div>

                        <div class="stm-actions">
                            <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" OnClick="btnSearch_Click" runat="server"
                                Text="View" ToolTip="View Transaction" ValidationGroup="SearchValidation"
                                CssClass="hashoo-btn hashoo-btn-primary" />
                            <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click"
                                ValidationGroup="SaveValidation" Visible="false"
                                CssClass="hashoo-btn hashoo-btn-primary" />
                        </div>
                    </div>
                </div>

                <div class="hashoo-card hashoo-mb-3">
                    <div class="hashoo-card-body">
                        <div class="hashoo-table-wrapper">
                            <asp:GridView ID="gvTransactions" runat="server" AutoGenerateColumns="False" GridLines="None"
                                CssClass="stm-grid table table-bordered" Width="100%" Visible="false"
                                DataKeyNames="Transaction_ID">
                                <HeaderStyle Wrap="true" />
                                <Columns>
                                    <asp:BoundField DataField="Transaction_ID" HeaderText="Transaction ID"></asp:BoundField>
                                    <asp:TemplateField HeaderText="Closed">
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkIsClosedByID" runat="server"
                                                Checked='<%# Convert.ToBoolean(Convert.ToInt32(DataBinder.Eval(Container.DataItem,"Is_Closed"))) %>'></asp:CheckBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>

                        <div class="stm-pager">
                            <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary"
                                CommandName="First" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary"
                                CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary"
                                CommandName="Next" OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary"
                                CommandName="Last" OnCommand="ChangePage" Visible="False" />
                            <asp:Label ID="lblPageText1" runat="server" Visible="False">Page</asp:Label>
                            <asp:Label ID="lblCurrentPage" runat="server" Visible="False"></asp:Label>
                            <asp:Label ID="lblPageText2" runat="server" Visible="False">of</asp:Label>
                            <asp:Label ID="lbltotalPages" runat="server" Visible="False"></asp:Label>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
