<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="DepartmentCOAMappingReport.aspx.cs" Inherits="FinancialIntegration_Reports_DepartmentCOAMappingReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .dept-coa .hashoo-container { max-width: none; width: 100%; padding: 0; }
        .dept-coa .coa-heading { margin: 0 0 10px; color: #0078c9; font-size: 13px; font-weight: 700; line-height: 20px; }
        .dept-coa .coa-filters { display: grid; grid-template-columns: minmax(180px, .8fr) minmax(220px, 1.4fr) minmax(220px, 1.4fr); align-items: center; gap: 16px; background: #fff; padding: 2px 0; }
        .dept-coa .coa-field { display: flex; align-items: center; gap: 4px; min-width: 0; }
        .dept-coa .coa-field > label { margin: 0; white-space: nowrap; color: #0078c9; font-size: 11px; font-weight: 400; }
        .dept-coa .coa-field > div { flex: 1; min-width: 0; }
        .dept-coa .company-display { color: #0078c9; font-size: 13px; overflow-wrap: anywhere; }
        .dept-coa .coa-field select.form-control { width: 100% !important; min-width: 0; height: 47px !important; border: 1px solid #c9d1db; border-radius: 5px; background-color: #fff; color: #0078c9; font-size: 13px; padding: 0 16px; box-sizing: border-box; }
        .dept-coa .report-actions { display: flex; align-items: center; justify-content: flex-start; gap: 12px; padding: 12px 0 12px 7%; }
        .dept-coa .report-actions input[type=submit] { width: 117px !important; height: 46px !important; padding: 0 !important; border: 0 !important; border-radius: 25px !important; background: linear-gradient(110deg,#0785f9,#0059b7) !important; color: #fff !important; font-size: 11px; font-weight: 700; box-shadow: 0 3px 6px rgba(0,0,0,.14); cursor: pointer; }
        .dept-coa .report-actions input[type=image] { margin: 0 !important; vertical-align: middle; }
        .dept-coa .report-scroll { overflow: auto; max-height: 600px; width: 100%; }
        .dept-coa .report-scroll table { min-width: 760px; }
        .dept-coa .report-scroll th { background: #495057; color: #fff; font-size: 13px; padding: 10px; }
        .dept-coa .report-scroll td { padding: 9px 10px; vertical-align: middle; }
        .dept-coa .report-pagination { text-align: center; margin-top: 20px; }
        @media (max-width: 1000px) { .dept-coa .coa-filters { grid-template-columns: 1fr 1fr; } }
        @media (max-width: 650px) { .dept-coa .coa-filters { grid-template-columns: 1fr; } .dept-coa .report-actions { padding-left: 0; } }
    </style>
    <div class="hashoo-main-content dept-coa">
        <div class="hashoo-container">
            <h4 class="coa-heading">Department COA Mapping Report</h4>
            <asp:UpdatePanel runat="server">
                <ContentTemplate>
                            <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            <div class="coa-filters" id="tblListContent">
                                <div class="coa-field">
                                        <label>Company:</label>
                                        <div class="company-display">
                                            <asp:Label ID="txtCompany" runat="server"> </asp:Label>
                                            <asp:Label ID="txtCompanyid" Visible="false" runat="server"> </asp:Label>
                                        </div>
                                </div>
                                <div class="coa-field">
                                        <label>Property <span class="error">*</span></label>
                                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlproperty" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                </div>
                                <div class="coa-field">
                                        <label>Department</label>
                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                </div>
                            </div>
                            <div id="tblbutton" class="report-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary" />
                                <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" Style="vertical-align: middle;" ToolTip="Excel" />
                            </div>
                            <div class="table-responsive report-scroll">
                                <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" CssClass="table table-striped table-bordered table-hover mb-0">
                                    <Columns>
                                        <asp:BoundField HeaderText="Department Code" ItemStyle-Wrap="true" DataField="DeptCode" />
                                        <asp:BoundField HeaderText="Department Name" ItemStyle-Wrap="true" DataField="Name" />
                                        <asp:BoundField HeaderText="T-Code" ItemStyle-Wrap="true" DataField="Department_COA_Code" />
                                        <asp:BoundField HeaderText="Prepared By" ItemStyle-Wrap="true" DataField="User_ID" />
                                        <asp:BoundField HeaderText="Prepared Date" ItemStyle-Wrap="true" DataField="Prepared_Date" />
                                        <asp:BoundField HeaderText="Active" ItemStyle-Wrap="true" DataField="Is_Active" />
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="headerstyle2" />
                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                </asp:GridView>
                            </div>
                            <div class="report-pagination">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary btn-sm" CommandName="First"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary btn-sm" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary btn-sm" CommandName="Next"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary btn-sm" CommandName="Last"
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
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnExcel" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
    </div>
    <script type="text/javascript">

</script>
</asp:Content>
