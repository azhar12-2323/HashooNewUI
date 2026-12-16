<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="FxFinanceLogsReport.aspx.cs" Inherits="FinancialIntegration_Reports_FxFinanceLogsReport" %>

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
        .cr-card .cr-req { color: #dc3545 !important; font-weight: 700; }

        .cr-card .cr-input { display: block !important; float: none !important; width: 100% !important; max-width: none !important; box-sizing: border-box !important; height: 40px !important; margin: 0 !important; padding: 6px 18px !important; font-size: 15px !important; line-height: 1.5 !important; color: #212529 !important; background: #fff !important; border: 1px solid #ced4da !important; border-radius: 4px !important; box-shadow: none !important; }
        .cr-card select.cr-input { padding: 6px 12px !important; -webkit-appearance: menulist !important; appearance: auto !important; }
        .cr-card .cr-input[disabled] { background: #e9ecef !important; color: #495057 !important; cursor: not-allowed; }
        .cr-card .cr-input::placeholder { color: #9aa0a6; opacity: 1; }
        .cr-card .cr-input:focus { outline: 0; border-color: #86b7fe !important; box-shadow: 0 0 0 .2rem rgba(13,110,253,.15) !important; }

        .cr-card .cr-cal { display: block; margin: 4px 0 0 0; cursor: pointer; }

        .cr-actions { text-align: center; margin-top: 14px; }
        .cr-card .cr-btn, .cr-paging .cr-btn { display: inline-block !important; width: auto !important; min-width: 0 !important; height: auto !important; margin: 0 4px !important; padding: 8px 32px !important; border: 0 !important; border-radius: 50px !important; font-size: 14px !important; font-weight: 700 !important; line-height: 1.4 !important; color: #fff !important; background: linear-gradient(180deg, #1a73f0, #0a58ca) !important; box-shadow: none !important; text-shadow: none !important; cursor: pointer; vertical-align: middle; }
        .cr-card .cr-btn:hover, .cr-paging .cr-btn:hover { background: #0a58ca !important; }
        .cr-card .cr-excel { margin-left: 10px !important; vertical-align: middle; border: 0 !important; background: none !important; padding: 0 !important; }

        .cr-paging { text-align: center; margin-top: 20px; }

        .cr-msg { margin: 0 0 16px 0; padding: 10px 15px; border: 1px solid #f1aeb5; border-radius: 6px; background: #f8d7da; text-align: center; }

        .cr-scroll { width: 100%; overflow-x: auto; }
        .cr-card table.cr-table { width: 100%; margin: 0; border-collapse: collapse; font-size: 14px; color: #000; }
        .cr-card table.cr-table th { padding: 8px 12px; background: #495057 !important; color: #fff !important; border: 1px solid #dee2e6; font-size: 13px; font-weight: 700; text-align: left; white-space: nowrap; }
        /* log text columns wrap (original had ItemStyle-Wrap="true") */
        .cr-card table.cr-table td { padding: 8px 12px; border: 1px solid #dee2e6; white-space: normal; overflow-wrap: anywhere; vertical-align: top; color: #000; }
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
                <h4 class="hashoo-page-title">Fx Finance Logs Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Fx Finance Logs Report</p>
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
                                    <label class="cr-label">Property <span class="cr-req">*</span></label>
                                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlproperty" runat="server" Enabled="false" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">JV Type</label>
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlJvType" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                                <asp:ListItem Text="Success" Value="1" Selected="True"></asp:ListItem>
                                                <asp:ListItem Text="Failure" Value="500"></asp:ListItem>
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">From Date</label>
                                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="FromDateImage" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                                <!-- Row 2 -->
                                <div class="cr-field">
                                    <label class="cr-label">To Date</label>
                                    <asp:TextBox ID="txtToDate" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="ToDateImage" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                            </div>

                            <!-- Buttons -->
                            <div class="cr-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" CssClass="cr-btn" EnableTheming="false" OnClick="btnSearch_Click" />
                                <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" ToolTip="Excel" CssClass="cr-excel" EnableTheming="false" />
                            </div>

                        </div>
                    </div>

                    <!-- Grid Card -->
                    <div class="cr-card">
                        <div class="cr-card-header cr-info">
                            <h2 class="cr-card-title"><i class="fa fa-list"></i>Fx Finance Logs</h2>
                        </div>
                        <div class="cr-card-body cr-grid-body">
                            <div class="cr-scroll">
                                <asp:GridView ID="gvReport" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="cr-table" EnableTheming="false">
                                    <Columns>
                                        <asp:BoundField HeaderText="Log Date" ItemStyle-Wrap="true" DataField="Logdate" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}" />
                                        <asp:BoundField HeaderText="Status Code" ItemStyle-Wrap="true" DataField="Statuscode" />
                                        <asp:BoundField HeaderText="Request Body" ItemStyle-Wrap="true" DataField="Requestbody" HeaderStyle-Wrap="true" />
                                        <asp:BoundField HeaderText="Response Message" ItemStyle-Wrap="true" DataField="Responsemessage" HeaderStyle-Wrap="true" />
                                        <asp:BoundField HeaderText="Last Process" ItemStyle-Wrap="true" DataField="Lastprocess" HeaderStyle-Wrap="true" />
                                        <asp:BoundField HeaderText="Failure Attempt" ItemStyle-Wrap="true" DataField="Failureattempt" />
                                        <asp:BoundField HeaderText="Data Modified" ItemStyle-Wrap="true" DataField="IsDirty" DataFormatString="{0:Yes/No}" />
                                        <asp:BoundField HeaderText="Property Name" ItemStyle-Wrap="true" DataField="Branch_Name" />
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                </asp:GridView>
                            </div>

                            <!-- Paging (same controls / handlers as original) -->
                            <div class="cr-paging" align="center">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="cr-btn" CommandName="First"
                                    OnCommand="ChangePage" Visible="False" EnableTheming="false" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="cr-btn" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" EnableTheming="false" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="cr-btn" CommandName="Next"
                                    OnCommand="ChangePage" Visible="False" EnableTheming="false" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="cr-btn" CommandName="Last"
                                    OnCommand="ChangePage" Visible="False" EnableTheming="false" />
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
