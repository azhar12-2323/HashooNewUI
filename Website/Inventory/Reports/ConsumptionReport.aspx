<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="ConsumptionReport.aspx.cs" Inherits="Inventory_Reports_Consumption_Report" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .consumption-report .filter-fields .form-group { margin-bottom: 18px; }
        .consumption-report .filter-fields .form-group > label { display: block; font-size: 16px; font-weight: 700; margin-bottom: 10px; color: #343a40; }
        .consumption-report .filter-fields .form-control { width: 100% !important; max-width: 100%; box-sizing: border-box; min-height: 34px; }
        .consumption-report .date-field { display: flex; align-items: center; gap: 8px; }
        .consumption-report .date-field .form-control { flex: 1; min-width: 0; }
        .consumption-report .date-field img { width: 20px; height: 20px; cursor: pointer; }
        .consumption-report .report-actions { display: flex; align-items: center; justify-content: center; gap: 15px; margin-top: 12px; }
        .consumption-report .report-grid { overflow: auto; max-height: 600px; width: 100%; }
        .consumption-report .report-grid th { background-color: #495057 !important; color: white !important; font-size: 13px; font-weight: bold; white-space: nowrap; }
        .consumption-report .report-grid td { vertical-align: middle; }
    </style>
    <div class="hashoo-main-content consumption-report">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Consumption Report by Item Group</h4>
                <p class="hashoo-page-subtitle">Search and generate Consumption Report by Item Group</p>
            </div>
            <asp:UpdatePanel runat="server">
                <ContentTemplate>
                    <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                        </div>
                        <div class="card-body filter-fields" style="padding: 20px;">
                            <div id="tblListContent">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Property <span class="error">*  </span></label>
                                            <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Item Group</label>
                                            <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList CssClass="form-control" ID="ddlRootCategoryID" runat="server">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Store</label>
                                            <asp:UpdatePanel ID="Ajaxpanel23" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>From Date <span class="error">*  </span></label>
                                            <div class="date-field">
                                                <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                                    ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                                <asp:Image ID="ValidityDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            </div>
                                            <ajaxToolkit:CalendarExtender ID="ValidityDateCalender" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="ValidityDateImage">
                                            </ajaxToolkit:CalendarExtender>
                                            <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate" ErrorMessage="From Date required."></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Department</label>
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList CssClass="form-control" ID="ddlDepartment" runat="server">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>To Date <span class="error">*  </span></label>
                                            <div class="date-field">
                                                <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                                    ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                                <asp:Image ID="ValidityToImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            </div>
                                            <ajaxToolkit:CalendarExtender ID="ValidityToCalender" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ValidityToImage">
                                            </ajaxToolkit:CalendarExtender>
                                            <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate" ErrorMessage="To Date required."></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="tblbutton" class="report-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" />
                            </div>
                        </div>
                    </div>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-list"></i> Consumption Report Results</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive report-grid">
                                <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                        <asp:BoundField DataField="Department_Name" HeaderText="Department"></asp:BoundField>
                                        <asp:BoundField DataField="Item_Group_Name" HeaderText="Item Group"></asp:BoundField>
                                        <asp:BoundField DataField="Meal_Period" HeaderText="Meal Period"></asp:BoundField>
                                        <asp:BoundField DataField="Total_Issuance_Amount" HeaderText="Total Price"></asp:BoundField>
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
