<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="ItemCategoryCOAMappingReport.aspx.cs" Inherits="FinancialIntegration_Reports_ItemCategoryCOAMappingReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link rel="stylesheet" href="<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>" />

    <style type="text/css">
        /* Scoped to this page only (.upr-page) */
        .upr-page .row { display: flex; flex-wrap: wrap; margin: 0; }
        .upr-page .col-md-4 { width: 33.333%; padding: 0 14px; box-sizing: border-box; }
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

        /* read-only value (Company) */
        .upr-page .upr-static {
            min-height: 32px;
            display: flex;
            align-items: center;
            font-size: 13px;
            font-family: Arial, Helvetica, sans-serif;
            color: #212529;
        }
        .upr-page .upr-static span { color: #212529 !important; font-size: 13px !important; font-family: Arial, Helvetica, sans-serif !important; }

        /* validation message */
        .upr-page .upr-error { color: #dc3545 !important; font-size: 12px !important; display: block; margin-top: 4px; }

        .upr-page .text-center { text-align: center !important; margin-top: 12px !important; padding: 0; }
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
        .upr-page table.table th { white-space: nowrap; }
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
                        <h4 class="hashoo-page-title">Item Category COA Mapping Report</h4>
                        <p class="hashoo-page-subtitle">View item category COA mapping report</p>
                    </div>

                    <!-- Message (same control as original) -->
                    <div style="margin-bottom: 15px;">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    </div>

                    <!-- Filter Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-filter"></i> Filters</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">

                            <!-- Row 1: Company, Property, Over Group -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Company</label>
                                        <div class="upr-static">
                                            <asp:Label ID="txtCompany" runat="server"> </asp:Label>
                                            <asp:Label ID="txtCompanyid" Visible="false" runat="server"> </asp:Label>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Property <span class="error">*</span></label>
                                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlproperty" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Over Group <span class="error">*</span></label>
                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlOverGroupCategory" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                                <asp:RequiredFieldValidator InitialValue="-1" ID="ReqOverGroupCategory" Display="Dynamic"
                                                    runat="server" ControlToValidate="ddlOverGroupCategory" CssClass="upr-error"
                                                    Text="Please select Over Group " ErrorMessage="ErrorMessage"></asp:RequiredFieldValidator>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="text-center" style="padding-bottom: 15px;">
                            <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click"
                                CssClass="btn btn-primary" />
                            <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" ToolTip="Excel" />
                        </div>
                    </div>

                    <br />

                    <!-- Grid Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-list"></i> Item Category COA Mapping Report List</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive">
                                <asp:GridView ID="gvReport" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField HeaderText="Major Group" ItemStyle-Wrap="true" DataField="MajorGroup" />
                                        <asp:BoundField HeaderText="Item Group" ItemStyle-Wrap="true" DataField="ItemGroup" />
                                        <asp:BoundField HeaderText="Inventory COA Code" ItemStyle-Wrap="true" DataField="Inventory_COA_Code" />
                                        <asp:BoundField HeaderText="Inventory COA Title" ItemStyle-Wrap="true" DataField="Inventory_COA_Title" />
                                        <asp:BoundField HeaderText="CAPEX COA Code" ItemStyle-Wrap="true" DataField="Capex_COA_Code" />
                                        <asp:BoundField HeaderText="CAPEX COA Title" ItemStyle-Wrap="true" DataField="Capex_COA_Title" />
                                        <asp:BoundField HeaderText="Expense COA Code" ItemStyle-Wrap="true" DataField="Expense_COA_Code" />
                                        <asp:BoundField HeaderText="Expense COA Title" ItemStyle-Wrap="true" DataField="Expense_COA_Title" />
                                        <asp:BoundField HeaderText="Prepared By" ItemStyle-Wrap="true" DataField="User_ID" />
                                        <asp:BoundField HeaderText="Prepared Date" ItemStyle-Wrap="true" DataField="Prepared_Date" />
                                        <asp:BoundField HeaderText="Active" ItemStyle-Wrap="true" DataField="Is_Active" />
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
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary" CommandName="First"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary" CommandName="Next"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary" CommandName="Last"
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

                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>

    <script type="text/javascript">


</script>
</asp:Content>
