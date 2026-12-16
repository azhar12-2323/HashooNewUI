<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="MasterSupplierRequestReport.aspx.cs" Inherits="Supplier_Reports_MasterSupplierRequestReport" %>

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

        .cr-card .cr-cal { display: block; margin: 4px 0 0 0; cursor: pointer; }

        .cr-actions { text-align: center; margin-top: 14px; }
        .cr-card .cr-btn, .cr-paging .cr-btn { display: inline-block !important; width: auto !important; min-width: 0 !important; height: auto !important; margin: 0 4px !important; padding: 8px 32px !important; border: 0 !important; border-radius: 50px !important; font-size: 14px !important; font-weight: 700 !important; line-height: 1.4 !important; color: #fff !important; background: linear-gradient(180deg, #1a73f0, #0a58ca) !important; box-shadow: none !important; text-shadow: none !important; cursor: pointer; vertical-align: middle; }
        .cr-card .cr-btn:hover, .cr-paging .cr-btn:hover { background: #0a58ca !important; }
        .cr-card .cr-excel { margin-left: 10px !important; vertical-align: middle; border: 0 !important; background: none !important; padding: 0 !important; }

        .cr-paging { text-align: center; margin-top: 20px; }

        .cr-msg { margin: 0 0 16px 0; padding: 10px 15px; border: 1px solid #f1aeb5; border-radius: 6px; background: #f8d7da; }

        .cr-scroll { width: 100%; overflow-x: auto; }
        .cr-card table.cr-table { width: 100%; margin: 0; border-collapse: collapse; font-size: 14px; color: #000; }
        .cr-card table.cr-table th { padding: 8px 12px; background: #495057 !important; color: #fff !important; border: 1px solid #dee2e6; font-size: 13px; font-weight: 700; text-align: left; white-space: nowrap; }
        .cr-card table.cr-table td { padding: 8px 12px; border: 1px solid #dee2e6; white-space: nowrap; color: #000; }
        .cr-card table.cr-table tr:nth-child(even) td { background: #f8f9fa; }
        .cr-card table.cr-table tr:hover td { background: #eef3fb; }
        .cr-card table.cr-table td a { color: #0d6efd; text-decoration: none; }
        .cr-card table.cr-table td a:hover { text-decoration: underline; }
        .cr-card table.cr-table .emptyrow td { text-align: center; color: #6c757d; padding: 16px; background: #fff; }

        @media (max-width: 900px) { .cr-grid { grid-template-columns: 1fr; } }
    </style>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Supplier Request Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Supplier Request Report</p>
            </div>

            <asp:UpdatePanel runat="server">
                <ContentTemplate>
                    <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                    <asp:HiddenField ID="hdnSentTo" runat="server" />

                    <!-- Message Panel (LblError always renders, same as original; box is hidden by JS while empty) -->
                    <asp:UpdatePanel ID="msgPanel" runat="server">
                        <ContentTemplate>
                            <div id="dvMsg" runat="server" class="cr-msg" style="display: none;">
                                <asp:Image ID="imgError" runat="server" Visible="false" />
                                <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>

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
                                    <asp:DropDownList ID="ddlProperty" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                    </asp:DropDownList>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Transaction ID</label>
                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Supplier Name</label>
                                    <asp:TextBox ID="txtSupplierName" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <!-- Row 2 -->
                                <div class="cr-field">
                                    <label class="cr-label">User ID</label>
                                    <asp:TextBox ID="txtUserID" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Primary Email</label>
                                    <asp:TextBox ID="txtPrimaryEmail" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Supplier Code</label>
                                    <asp:TextBox ID="txtSupplierCOACode" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <!-- Row 3 -->
                                <div class="cr-field">
                                    <label class="cr-label">Final Approval</label>
                                    <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Prepared By</label>
                                    <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetEmployeeList"
                                        TargetControlID="txtPreparedBy" CompletionListElementID="DivPreparedBy" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedEmployeeID">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivPreparedBy">
                                    </div>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Last Sent To</label>
                                    <asp:TextBox ID="txtSentTo" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                                        TargetControlID="txtSentTo" CompletionListElementID="DivLastSentTo" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivLastSentTo">
                                    </div>
                                </div>

                                <!-- Row 4 -->
                                <div class="cr-field">
                                    <label class="cr-label">Status</label>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                        <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Pending Action</label>
                                    <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                    </asp:DropDownList>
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

                                <!-- Row 5 -->
                                <div class="cr-field">
                                    <label class="cr-label">NT No.</label>
                                    <asp:TextBox ID="txtNtNo" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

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
                                <asp:Button ID="btnSearch" AccessKey="S" runat="server" Text="View" CssClass="cr-btn" EnableTheming="false" OnClick="btnSearch_Click" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" CssClass="cr-excel" EnableTheming="false" />
                            </div>

                        </div>
                    </div>

                    <!-- Grid Card -->
                    <div class="cr-card">
                        <div class="cr-card-header cr-info">
                            <h2 class="cr-card-title"><i class="fa fa-list"></i>Supplier Request List</h2>
                        </div>
                        <div class="cr-card-body cr-grid-body">
                            <div class="cr-scroll">
                                <asp:GridView ID="gvList" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="cr-table" EnableTheming="false">
                                    <Columns>

                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Transaction ID">
                                            <ItemTemplate>
                                                <a href='<%# "/Supplier/Transaction/MasterSupplierSetup.aspx?OperationMode=Edit&SUPPID=" + DataBinder.Eval(Container.DataItem, "Supplier_Request_Master_ID") + "&SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName") + "&PreparedBy=" + DataBinder.Eval(Container.DataItem, "Prepared_By")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Supplier_Request_Master_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction Id")%></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:BoundField DataField="Jaggaer Code" HeaderText="Jaggaer Code"></asp:BoundField>

                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier Name"></asp:BoundField>

                                        <asp:BoundField DataField="Request By Property" HeaderText="Request By Property"></asp:BoundField>

                                        <asp:BoundField DataField="User_ID" HeaderText="User ID"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Code" HeaderText="Supplier Code"></asp:BoundField>

                                        <asp:BoundField DataField="Supplier Group" HeaderText="Supplier Group"></asp:BoundField>

                                        <asp:BoundField DataField="Distributor Name" HeaderText="Distributor Name"></asp:BoundField>
                                        <asp:BoundField DataField="Distributor City" HeaderText="Distributor City"></asp:BoundField>
                                        <asp:BoundField DataField="Contact_Person" HeaderText="Contact Person"></asp:BoundField>

                                        <asp:BoundField DataField="Designation" HeaderText="Designation"></asp:BoundField>
                                        <asp:BoundField DataField="CNIC_No" HeaderText="CNIC"></asp:BoundField>
                                        <asp:BoundField DataField="Address1" HeaderText="Address1"></asp:BoundField>

                                        <asp:BoundField DataField="Address2" HeaderText="Address2"></asp:BoundField>
                                        <asp:BoundField DataField="City_Name" HeaderText="City"></asp:BoundField>
                                        <asp:BoundField DataField="Mobile_No" HeaderText="Mobile No."></asp:BoundField>

                                        <asp:BoundField DataField="Phone_No" HeaderText="Phone No."></asp:BoundField>
                                        <asp:BoundField DataField="Fax_No" HeaderText="Fax No."></asp:BoundField>
                                        <asp:BoundField DataField="Email" HeaderText="Primary Email"></asp:BoundField>

                                        <asp:BoundField DataField="Secondary Email" HeaderText="Secondary Email"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To_Date" HeaderText="Sent To Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>

                                        <asp:BoundField DataField="Is_last_Approval" HeaderText="Finally Approved"></asp:BoundField>
                                        <asp:BoundField DataField="Pending Action" HeaderText="Pending Action"></asp:BoundField>
                                        <asp:BoundField DataField="Vendor_Category_Name" HeaderText="Supplier Category"></asp:BoundField>

                                        <asp:BoundField DataField="Vendor_Type_Name" HeaderText="Supplier Type"></asp:BoundField>

                                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Registration_Status_Name" HeaderText="Registration Status"></asp:BoundField>

                                        <asp:BoundField DataField="NTN" HeaderText="NTR No."></asp:BoundField>
                                        <asp:BoundField DataField="Sales_Tax_No" HeaderText="Sales Tax No."></asp:BoundField>
                                        <asp:BoundField DataField="IsActive" HeaderText="Status"></asp:BoundField>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Branch Name"></asp:BoundField>
                                        <asp:BoundField DataField="Version" HeaderText="Version"></asp:BoundField>

                                        <asp:TemplateField HeaderText="View Version Detail">
                                            <ItemTemplate>
                                                <a href='<%# "../../Supplier/Reports/SupplierVersionDetailReport.aspx?SuppId=" + DataBinder.Eval(Container.DataItem, "Transaction Id")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Transaction Id")%>);"
                                                    target="_blank">View Version</a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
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

                /* UI only: show the message box only when LblError has text (runs on load and after every partial postback) */
                function toggleMsgBox() {
                    var box = document.getElementById('<%= dvMsg.ClientID %>');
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
