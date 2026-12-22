<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="ReOrderStockReport.aspx.cs" Inherits="Inventory_Reports_ReOrderStockReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .reorder-report .filter-fields .form-group { margin-bottom: 18px; }
        .reorder-report .filter-fields .form-group > label { display: block; font-size: 16px; font-weight: 700; margin-bottom: 10px; color: #343a40; }
        .reorder-report .filter-fields .form-control { width: 100% !important; max-width: 100%; box-sizing: border-box; min-height: 34px; }
        .reorder-report .date-field { display: flex; align-items: center; gap: 8px; }
        .reorder-report .date-field .form-control { flex: 1; min-width: 0; }
        .reorder-report .date-field img { width: 20px; height: 20px; cursor: pointer; }
        .reorder-report .report-actions { display: flex; align-items: center; justify-content: center; gap: 15px; margin-top: 12px; }
        .reorder-report .report-grid { overflow: auto; max-height: 600px; width: 100%; }
        .reorder-report .report-grid th { background-color: #495057 !important; color: white !important; font-size: 13px; font-weight: bold; white-space: nowrap; }
        .reorder-report .report-grid td { vertical-align: middle; }
        .reorder-report .stock-options { display: flex; flex-wrap: wrap; align-items: center; gap: 12px 28px; min-height: 34px; }
        .reorder-report .stock-toggle {
            display: flex !important;
            align-items: center !important;
            gap: 10px !important;
            min-height: 32px !important;
            padding-left: 0 !important;
            margin: 0 !important;
        }
        .reorder-report .stock-toggle input[type="checkbox"] {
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
        .reorder-report .stock-toggle input[type="checkbox"]:checked {
            background-color: #28a745 !important;
            border-color: #28a745 !important;
            background-position: right center !important;
        }
        .reorder-report .stock-toggle input[type="checkbox"]:disabled {
            opacity: 0.55 !important;
            cursor: not-allowed !important;
        }
        .reorder-report .stock-toggle span > label { display: none !important; }
        .reorder-report .stock-toggle .hashoo-switch-label {
            margin: 0 !important;
            font-size: 14px !important;
            font-weight: 600 !important;
            color: #2c3e50 !important;
            cursor: pointer !important;
        }
        .reorder-report span.error.no-hashoo-style:empty,
        .reorder-report span[id$="LblError"]:empty {
            display: none !important;
            padding: 0 !important;
            margin: 0 !important;
            border: none !important;
            background: none !important;
            min-height: 0 !important;
        }
    </style>
    <div class="hashoo-main-content reorder-report">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Reorder Stock Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Reorder Stock Report</p>
            </div>
            <asp:UpdatePanel runat="server">
                <ContentTemplate>
                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                        </div>
                        <div class="card-body filter-fields" style="padding: 20px;">
                            <div id="tblListContent">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Property</label>
                                            <asp:DropDownList ID="ddlProperty" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Group/Category</label>
                                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Store</label>
                                            <asp:DropDownList ID="ddlStore" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Date</label>
                                            <div class="date-field">
                                                <asp:TextBox ID="txtDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="form-control"></asp:TextBox>
                                                <asp:Image ID="imgDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                            </div>
                                            <ajaxToolkit:CalendarExtender ID="ceDate" CssClass="MyCalendar" runat="server" TargetControlID="txtDate" Format="dd/MM/yyyy" PopupButtonID="imgDate"></ajaxToolkit:CalendarExtender>
                                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" CssClass="error" ErrorMessage="Date is required."
                                                ControlToValidate="txtDate" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-8">
                                        <div class="form-group">
                                            <label>Stock Filters</label>
                                            <div class="stock-options">
                                                <div class="form-check form-switch stock-toggle">
                                                    <asp:CheckBox ID="ChkMinStock" Text="" AutoPostBack="true" OnCheckedChanged="ChkMinStock_CheckedChanged" runat="server" />
                                                    <label class="form-check-label hashoo-switch-label" for="<%= ChkMinStock.ClientID %>">SOH less than Min Stock</label>
                                                </div>
                                                <div class="form-check form-switch stock-toggle">
                                                    <asp:CheckBox ID="ChkMaxStock" Text="" AutoPostBack="true" OnCheckedChanged="ChkMaxStock_CheckedChanged" runat="server" />
                                                    <label class="form-check-label hashoo-switch-label" for="<%= ChkMaxStock.ClientID %>">SOH less than Max Stock</label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="tblbutton" class="report-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" OnClick="btnSearch_Click" runat="server" Text="View" CssClass="btn btn-primary" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" />
                            </div>
                        </div>
                    </div>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-list"></i> Reorder Stock Report Results</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive report-grid">
                                <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="Store" HeaderText="Store"></asp:BoundField>
                                        <asp:BoundField DataField="Over_Group" HeaderText="Over Group"></asp:BoundField>
                                        <asp:BoundField DataField="Major_Group" HeaderText="Major Group"></asp:BoundField>
                                        <asp:BoundField DataField="Item_Group" HeaderText="Item Group"></asp:BoundField>
                                        <asp:BoundField DataField="Article_ID" HeaderText="Article ID"></asp:BoundField>
                                        <asp:BoundField DataField="Article_Name" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Stock_Avail" HeaderText="Stock On Hand" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="UoM" HeaderText="UoM"></asp:BoundField>
                                        <asp:BoundField DataField="Min_Stock" HeaderText="Min Stock" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="Poten_Stock" HeaderText="Max Level" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="On_Order" HeaderText="On Order" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="To_Order" HeaderText="Reorder Level" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="30_Days_Cons" HeaderText="30 Days Cons." DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="365_Days_Cons" HeaderText="365 Days Cons." DataFormatString="{0:N2}"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" BackColor="#495057" ForeColor="White" Font-Bold="true" />
                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                </asp:GridView>
                            </div>
                            <div style="margin-top: 20px; margin-bottom: 20px;" align="center">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-default btn-sm" CommandName="First"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-default btn-sm" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-default btn-sm" CommandName="Next"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-default btn-sm" CommandName="Last"
                                    OnCommand="ChangePage" Visible="False" />
                                <br />
                                <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                    BorderColor="Transparent"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                    BorderColor="Transparent"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                    BorderColor="Transparent"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                    BorderColor="Transparent"></asp:Label>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnExcel" />
                </Triggers>
            </asp:UpdatePanel>
            <script type="text/javascript">

   
            </script>
        </div>
    </div>
</asp:Content>