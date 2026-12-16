<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="UnpaidInvoiceReport.aspx.cs" Inherits="Users_UnpaidInvoiceReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link rel="stylesheet" href="../Assets/css/hashoo-forms-standard.css" />

    <style type="text/css">
        /* Scoped to this page only (.upr-page) */
        .upr-page .row { display: flex; flex-wrap: wrap; margin: 0; }
        .upr-page .col-md-6 { width: 49%; padding: 0 14px; box-sizing: border-box; }
        .upr-page .form-group { margin-bottom: 16px; }

        .upr-page .card {
            background: #fff !important;
            border: 1px solid #e3e6ea !important;
            border-radius: 10px !important;
            box-shadow: 0 1px 4px rgba(0,0,0,.10);
            overflow: hidden;
        }
        .upr-page .card-header {
            background: #0d6efd !important;
            padding: 0 12px !important;
            height: 35px;
            display: flex;
            align-items: center;
        }
        .upr-page .card-header h2 {
            margin: 0 !important;
            padding: 0 !important;
            color: #000080 !important;
            font-size: 15px !important;
            font-weight: 700 !important;
            font-family: Arial, Helvetica, sans-serif !important;
            text-align: left !important;
            background: none !important;
            border: none !important;
        }
        .upr-page .card-header h2 i { color: #000080 !important; }

        .upr-page .form-group label {
            display: block !important;
            float: none !important;
            width: auto !important;
            text-align: left !important;
            margin: 0 0 8px 0 !important;
            color: #212529 !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            font-family: Arial, Helvetica, sans-serif !important;
        }
        .upr-page .form-group label .error { color: #dc3545 !important; font-weight: 400; }

        .upr-page .form-control {
            display: block !important;
            width: 100% !important;
            max-width: 333px !important;
            height: 32px !important;
            padding: 4px 12px !important;
            font-size: 12px !important;
            font-family: Arial, Helvetica, sans-serif !important;
            color: #212529 !important;
            background: #fff !important;
            border: 1px solid #ced4da !important;
            border-radius: 3px !important;
            box-sizing: border-box !important;
            box-shadow: none !important;
        }
        .upr-page select.form-control {
            -webkit-appearance: menulist !important;
            appearance: auto !important;
            background-image: none !important;
        }

        .upr-page .text-center { text-align: center !important; margin-top: 28px !important; padding: 0; }
        .upr-page input.btn.btn-primary,
        .upr-page input.btn.btn-secondary {
            display: inline-block !important;
            width: auto !important;
            height: 30px !important;
            min-width: 83px;
            padding: 0 22px !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            font-family: Arial, Helvetica, sans-serif !important;
            color: #fff !important;
            background: linear-gradient(180deg, #0d6efd 0%, #0056d6 100%) !important;
            border: none !important;
            border-radius: 20px !important;
            cursor: pointer;
            vertical-align: middle;
        }
        .upr-page .text-center input[type=image] { vertical-align: middle; }

        .upr-page .table-responsive { overflow-x: auto; }
        .upr-page table.table {
            width: 100%;
            border-collapse: collapse !important;
            font-size: 13px;
            color: #212529;
        }
        .upr-page table.table th,
        .upr-page table.table td {
            padding: 8px 10px !important;
            border: 1px solid #dee2e6 !important;
            text-align: left;
        }
        .upr-page table.table th,
        .upr-page .thead-dark,
        .upr-page .thead-dark th {
            background: #212529 !important;
            color: #fff !important;
            font-weight: 600;
        }
        .upr-page table.table tr:nth-child(even) td { background: #f8f9fa; }
        .upr-page table.table tr:hover td { background: #eef3fb; }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>

            <div class="hashoo-main-content upr-page">
                <div class="hashoo-container">

                    <!-- Page Header -->
                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Unpaid Payment Advice Report</h4>
                        <p class="hashoo-page-subtitle">View unpaid payment advice report</p>
                    </div>

                    <!-- Message (LblError is always rendered, same as original) -->
                    <div style="margin-bottom: 15px;">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    </div>

                    <!-- Filter Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-filter"></i> Filters</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">

                            <!-- Row 1: Property, PR ID -->
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Property <span class="error">*</span></label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>PR ID</label>
                                        <asp:TextBox ID="txtPRID" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="acePRID" runat="server" ServiceMethod="GetCRCCodeList"
                                            TargetControlID="txtPRID" CompletionListElementID="Div1" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass"
                                            CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div1"></div>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="text-center">
                            <asp:Button ID="btnSearch" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click"
                                CssClass="btn btn-primary" />
                            <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
                        </div>
                    </div>

                    <br />

                    <!-- Grid Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-list"></i> Unpaid Payment Advice Report List</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive">
                                <asp:GridView ID="gvList" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="SNO" HeaderText="S No." Visible="false"></asp:BoundField>
                                        <asp:BoundField DataField="Branch Name" HeaderText="Property"></asp:BoundField>
                                        <asp:BoundField DataField="Invoice ID" HeaderText="Payment Advice ID"></asp:BoundField>
                                        <asp:BoundField DataFormatString="{0:dd/MM/yyyy}" DataField="Invoice Date" HeaderText="Payment Advice Date"></asp:BoundField>
                                        <asp:BoundField DataField="Purchase Request ID" HeaderText="PR ID"></asp:BoundField>
                                        <asp:BoundField DataFormatString="{0:dd/MM/yyyy}" DataField="Purchase Request Date" HeaderText="PR Date"></asp:BoundField>
                                        <asp:BoundField DataField="Purchase Order ID" HeaderText="PO ID"></asp:BoundField>
                                        <asp:BoundField DataFormatString="{0:dd/MM/yyyy}" DataField="Purchase Order Date" HeaderText="PO Date"></asp:BoundField>
                                        <asp:BoundField DataField="Item Name" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Total Amount" HeaderText="Total Amount" DataFormatString="{0:###,##0}"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" />
                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                </asp:GridView>
                            </div>

                            <!-- Pager (code-behind toggles Visible, same as original) -->
                            <div style="margin-top: 20px; text-align: center;">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary" CommandName="First" OnCommand="ChangePage"
                                    Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary" CommandName="Next" OnCommand="ChangePage"
                                    Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary" CommandName="Last" OnCommand="ChangePage"
                                    Visible="False" />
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
                        </div>
                    </div>

                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>

</asp:Content>
