<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="EmployeeReport.aspx.cs" Inherits="EmployeeReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Page-local styles: self-contained (no Bootstrap / theme dependency), scoped with the cr- prefix -->
    <style type="text/css">
        .cr-card { background: #fff; border: 1px solid #ddd; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,.08); overflow: hidden; margin-bottom: 40px; }
        .cr-card-header { padding: 10px 15px; background: #0d6efd; }
        .cr-card-header.cr-info { background: #0dcaf0; }
        .cr-card .cr-card-title { margin: 0 !important; padding: 0 !important; border: 0 !important; background: none !important; color: #fff !important; font-size: 18px !important; font-weight: 700 !important; line-height: 1.2 !important; text-transform: none !important; }
        .cr-card-body { padding: 40px 41px 44px 41px; }
        .cr-card-body.cr-grid-body { padding: 20px; min-height: 84px; box-sizing: border-box; }

        .cr-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); column-gap: 31px; }
        .cr-field { margin: 0 0 16px 0; min-width: 0; }

        .cr-card .cr-label { display: block !important; float: none !important; width: auto !important; margin: 0 0 8px 0 !important; padding: 0 !important; background: none !important; text-align: left !important; font-size: 16px !important; font-weight: 600 !important; line-height: 24px !important; color: #212529 !important; }

        .cr-card .cr-input { display: block !important; float: none !important; width: 100% !important; max-width: none !important; box-sizing: border-box !important; height: 40px !important; margin: 0 !important; padding: 6px 18px !important; font-size: 15px !important; line-height: 1.5 !important; color: #212529 !important; background: #fff !important; border: 1px solid #ced4da !important; border-radius: 4px !important; box-shadow: none !important; }
        .cr-card select.cr-input { padding: 6px 12px !important; -webkit-appearance: menulist !important; appearance: auto !important; }
        .cr-card .cr-input::placeholder { color: #9aa0a6; opacity: 1; }
        .cr-card .cr-input:focus { outline: 0; border-color: #86b7fe !important; box-shadow: 0 0 0 .2rem rgba(13,110,253,.15) !important; }

        .cr-actions { text-align: center; margin-top: 14px; }
        .cr-card .cr-btn, .cr-paging .cr-btn { display: inline-block !important; width: auto !important; min-width: 0 !important; height: auto !important; margin: 0 4px !important; padding: 8px 32px !important; border: 0 !important; border-radius: 50px !important; font-size: 14px !important; font-weight: 700 !important; line-height: 1.4 !important; color: #fff !important; background: linear-gradient(180deg, #1a73f0, #0a58ca) !important; box-shadow: none !important; text-shadow: none !important; cursor: pointer; vertical-align: middle; }
        .cr-card .cr-btn:hover, .cr-paging .cr-btn:hover { background: #0a58ca !important; }
        .cr-card .cr-excel { margin-left: 10px !important; vertical-align: middle; border: 0 !important; background: none !important; padding: 0 !important; }

        .cr-paging { text-align: center; margin-top: 20px; }

        .cr-msg { margin: 0 0 16px 0; padding: 10px 15px; border: 1px solid #f1aeb5; border-radius: 6px; background: #f8d7da; text-align: center; }

        .cr-scroll { width: 100%; overflow-x: auto; }
        .cr-card table.cr-table { width: 100%; margin: 0; border-collapse: collapse; font-size: 14px; color: #000; }
        .cr-card table.cr-table th { padding: 8px 12px; background: #495057 !important; color: #fff !important; border: 1px solid #dee2e6; font-size: 13px; font-weight: 700; text-align: left; white-space: nowrap; }
        .cr-card table.cr-table td { padding: 8px 12px; border: 1px solid #dee2e6; white-space: nowrap; color: #000; }
        .cr-card table.cr-table tr:nth-child(even) td { background: #f8f9fa; }
        .cr-card table.cr-table tr:hover td { background: #eef3fb; }
        .cr-card table.cr-table .emptyrow td { text-align: center; color: #6c757d; padding: 16px; background: #fff; }

        @media (max-width: 900px) { .cr-grid { grid-template-columns: 1fr; } }
    </style>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Employee Report</h4>
                <p class="hashoo-page-subtitle">Search and generate employee reports</p>
            </div>

            <asp:UpdatePanel runat="server">
                <ContentTemplate>

                    <!-- Message (LblError always renders, same as original; box is hidden by JS while empty) -->
                    <div id="crMsgBox" class="cr-msg" style="display: none;">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    </div>

                    <!-- Filter Card -->
                    <div class="cr-card">
                        <div class="cr-card-header">
                            <h2 class="cr-card-title"><i class="fa fa-filter"></i>Filter Criteria</h2>
                        </div>
                        <div class="cr-card-body">

                            <div class="cr-grid">

                                <!-- Row 1 -->
                                <div class="cr-field">
                                    <label class="cr-label">Property</label>
                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlProperty" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Employee ID</label>
                                    <asp:TextBox ID="txtEmployeeID" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:FilteredTextBoxExtender ID="ftbEmployeeID" runat="server" TargetControlID="txtEmployeeID" ValidChars="1234567890"></asp:FilteredTextBoxExtender>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Department</label>
                                    <asp:UpdatePanel ID="updDepartment" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                                <!-- Row 2 -->
                                <div class="cr-field">
                                    <label class="cr-label">Status</label>
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                                <asp:ListItem Text="Active" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">User Id</label>
                                    <asp:TextBox ID="txtUserId" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                            </div>

                            <!-- Buttons -->
                            <div class="cr-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="Search" CssClass="cr-btn" EnableTheming="false" OnClick="btnSearch_Click" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" CssClass="cr-excel" EnableTheming="false" />
                            </div>

                        </div>
                    </div>

                    <!-- Grid Card -->
                    <div class="cr-card">
                        <div class="cr-card-header cr-info">
                            <h2 class="cr-card-title"><i class="fa fa-list"></i>Employee Report</h2>
                        </div>
                        <div class="cr-card-body cr-grid-body">
                            <div class="cr-scroll">
                                <asp:GridView ID="gvList" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="cr-table" EnableTheming="false">
                                    <Columns>
                                        <asp:BoundField DataField="SNO" HeaderText="S No."></asp:BoundField>
                                        <asp:BoundField DataField="Employee_ID" HeaderText="Employee ID"></asp:BoundField>
                                        <asp:BoundField DataField="User_ID" HeaderText="User ID"></asp:BoundField>
                                        <asp:BoundField DataField="Full_Name" HeaderText="Full Name"></asp:BoundField>

                                        <asp:BoundField DataField="Father_Name" HeaderText="Father Name"></asp:BoundField>
                                        <asp:BoundField DataField="Address1" HeaderText="Address" HeaderStyle-Width="90px"></asp:BoundField>
                                        <asp:BoundField DataField="City" HeaderText="City"></asp:BoundField>
                                        <asp:BoundField DataField="Department" HeaderText="Department"></asp:BoundField>
                                        <asp:BoundField DataField="Phone_No" HeaderText="Phone No."></asp:BoundField>
                                        <asp:BoundField DataField="Mobile_No" HeaderText="Mobile No."></asp:BoundField>
                                        <asp:BoundField DataField="Email" HeaderText="Email"></asp:BoundField>

                                        <asp:BoundField DataField="Designation" HeaderText="Designation"></asp:BoundField>

                                        <asp:BoundField DataField="Supervisor_Name" HeaderText="Supervisor Name"></asp:BoundField>
                                        <asp:BoundField DataField="Supervisor_User_ID" HeaderText="Supervisor User ID"></asp:BoundField>
                                        <asp:BoundField DataField="Role_Name" HeaderText="Role"></asp:BoundField>
                                        <asp:BoundField DataField="IsActive" HeaderText="Active"></asp:BoundField>
                                        <asp:BoundField DataField="Last_Modified" HeaderText="Last Modified"></asp:BoundField>
                                        <asp:BoundField DataField="Modified_On" HeaderText="Modified On" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                </asp:GridView>
                            </div>

                            <!-- Paging (same controls / handlers as original) -->
                            <div class="cr-paging" align="center">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First" OnCommand="ChangePage"
                                    Visible="False" CssClass="cr-btn" EnableTheming="false" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" CssClass="cr-btn" EnableTheming="false" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage"
                                    Visible="False" CssClass="cr-btn" EnableTheming="false" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage"
                                    Visible="False" CssClass="cr-btn" EnableTheming="false" />
                                <br />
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

                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnExcel" />
                </Triggers>
            </asp:UpdatePanel>

            <script type="text/javascript">
                /* UI only: show the message box only when LblError has text (runs on load and after every partial postback) */
                function toggleMsgBox() {
                    var box = document.getElementById('crMsgBox');
                    var lbl = document.getElementById('<%= LblError.ClientID %>');
                    if (box) {
                        var txt = lbl ? (lbl.innerText || lbl.textContent || '') : '';
                        box.style.display = txt.replace(/\s/g, '') !== '' ? '' : 'none';
                    }
                }
                Sys.Application.add_load(toggleMsgBox);
            </script>
        </div>
    </div>
</asp:Content>
