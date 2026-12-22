<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="ProcurementCategoriesAssignedReport.aspx.cs" Inherits="Procurement_Reports_ProcurementCategoriesAssignedReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />
    <style type="text/css">
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label { display: block !important; margin: 0 0 6px 0 !important; font-size: 13px !important; font-weight: 600 !important; color: #212529 !important; }
        .prr-page .form-control { display: block !important; width: 100% !important; height: 32px !important; padding: 4px 10px !important; font-size: 12px !important; border: 1px solid #ced4da !important; border-radius: 3px !important; box-sizing: border-box !important; background: #fff !important; }
        .prr-actions { display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap; }
        @media (max-width: 992px) { .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; } }
        @media (max-width: 576px) { .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; } }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-main-content prr-page">
                <div class="hashoo-container">
                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Procurement Categories Assigned Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Procurement Categories Assigned Report</p>
                    </div>

                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" EnableTheming="false"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Major Group</label>
                                        <asp:DropDownList ID="ddlMajorGroup" runat="server" CssClass="form-control" EnableTheming="false"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Employee Name</label>
                                        <asp:DropDownList ID="ddlEmployee" runat="server" CssClass="form-control" EnableTheming="false"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>PR Type</label>
                                        <asp:DropDownList ID="ddlPRType" runat="server" CssClass="form-control" EnableTheming="false"></asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="text-center" style="margin-top: 10px;">
                                <div class="prr-actions">
                                    <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" OnClick="btnSearch_Click" runat="server" Text="View" CssClass="hashoo-btn hashoo-btn-primary" />
                                    <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                        Width="80px" Height="23px" ToolTip="Excel" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card" style="border: 1px solid #ddd;">
                        <div class="card-body" style="padding: 15px; overflow-x: auto;">
                            <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" EnableTheming="false"
                                CssClass="table table-bordered">
                                <Columns>
                                    <asp:BoundField DataField="Property" HeaderText="Property"></asp:BoundField>
                                    <asp:BoundField DataField="Employee ID" HeaderText="Employee ID"></asp:BoundField>
                                    <asp:BoundField DataField="Employee Name" HeaderText="Employee Name"></asp:BoundField>
                                    <asp:BoundField DataField="PR Type" HeaderText="PR Type"></asp:BoundField>
                                    <asp:BoundField DataField="Overgroup" HeaderText="Overgroup"></asp:BoundField>
                                    <asp:BoundField DataField="Major Group" HeaderText="Major Group"></asp:BoundField>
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
                </div>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
