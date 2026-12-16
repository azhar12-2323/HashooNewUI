<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="GatePassReport.aspx.cs" Inherits="GatePassReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link rel="stylesheet" href="../../Assets/css/hashoo-forms-standard.css" />

    <style type="text/css">
        /* Force the reference blue theme even if MasterPage/site CSS overrides Bootstrap. */
        .hashoo-main-content .card-header.bg-primary,
        .hashoo-main-content .card-header {
            background-color: #0d6efd !important;
            background: #0d6efd !important;
            color: #ffffff !important;
            border-color: #0d6efd !important;
        }

        .hashoo-main-content .card-header h2,
        .hashoo-main-content .card-header h2 i {
            color: #ffffff !important;
        }

        .hashoo-main-content .btn-primary,
        .hashoo-main-content input.btn-primary,
        .hashoo-main-content button.btn-primary,
        .hashoo-main-content .button,
        .hashoo-main-content input.button {
            background-color: #0d6efd !important;
            background: #0d6efd !important;
            border: 1px solid #0d6efd !important;
            color: #ffffff !important;
            border-radius: 18px !important;
        }

        .hashoo-main-content .btn-primary:hover,
        .hashoo-main-content .button:hover,
        .hashoo-main-content input.button:hover {
            background-color: #0b5ed7 !important;
            background: #0b5ed7 !important;
            border-color: #0a58ca !important;
            color: #ffffff !important;
        }

        .hashoo-main-content .card {
            overflow: hidden;
            border-radius: 8px;
        }

        select.form-control { width: 100% !important; max-width: 100% !important; box-sizing: border-box !important; }
        .col-md-3, .col-md-6 { overflow: hidden; }
        .form-group { margin-bottom: 20px !important; overflow: hidden; }
        .row { overflow: hidden; }

        /* Match the compact, centered reference screenshot layout. */
        .hashoo-main-content .hashoo-container {
            width: 820px !important;
            max-width: calc(100% - 30px) !important;
            margin-left: auto !important;
            margin-right: auto !important;
        }

        .hashoo-main-content .hashoo-page-title {
            font-size: 18px !important;
            line-height: 1.25 !important;
            margin: 0 0 4px 0 !important;
            font-weight: 700 !important;
        }

        .hashoo-main-content .hashoo-page-subtitle {
            font-size: 10px !important;
            margin: 0 0 12px 0 !important;
        }

        .hashoo-main-content .card-footer {
            text-align: center !important;
            padding: 8px 12px !important;
        }

        .hashoo-main-content .card-body {
            padding: 20px 25px !important;
        }

        @media (max-width: 767px) {
            .hashoo-main-content .hashoo-container {
                width: 100% !important;
                max-width: 100% !important;
            }
        }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-main-content">
                <div class="hashoo-container">
                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Gate Pass Report</h4>
                        <p class="hashoo-page-subtitle">View gate pass information with comprehensive tracking</p>
                    </div>
                    <asp:HiddenField ID="hdnGatePassID" runat="server" />
                    <asp:HiddenField ID="hdnOriginID" runat="server" />
                    <asp:HiddenField ID="hdnItemID" runat="server" />
                    <asp:HiddenField ID="hdnIssueTo" runat="server" />

                    <div style="margin-bottom:15px;">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    </div>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white" style="padding: 10px 15px;">
                            <h2 style="margin:0;font-weight:bold;font-size:16px"><i class="fa fa-filter"></i> Filters</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Gate Pass ID</label>
                                        <asp:TextBox ID="txtGatePassID" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Department</label>
                                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Return Type</label>
                                        <asp:DropDownList ID="ddlReturnType" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;">
                                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                            <asp:ListItem Text="Returnable" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Non-Returnable" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Item / Article Name</label>
                                        <asp:TextBox ID="txtItemID" AutoPostBack="true" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceItemID" runat="server" ServiceMethod="GetAllItemList"
                                            TargetControlID="txtItemID" CompletionListElementID="Div4" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemListID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div4"></div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Issue Type</label>
                                        <asp:DropDownList ID="ddlRequiredType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRequiredType_SelectedIndexChanged" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Supplier" Value="S"></asp:ListItem>
                                            <asp:ListItem Text="Property" Value="B"></asp:ListItem>
                                            <asp:ListItem Text="Other" Value="O"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Issue To</label>
                                        <asp:TextBox ID="txtIssueTo" AutoPostBack="true" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceIssueTo" runat="server" ServiceMethod="GetIssueToList"
                                            TargetControlID="txtIssueTo" CompletionListElementID="Div5" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssueToListID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div5"></div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>From Date <span class="error">*</span></label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate" ForeColor="Red" Display="Dynamic">*</asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Closed</label>
                                        <asp:DropDownList ID="ddlClosed" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Closed" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Not Closed" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Status</label>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;">
                                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                            <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Reason</label>
                                        <asp:DropDownList ID="ddlReasons" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>To Date <span class="error">*</span></label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate" ForeColor="Red" Display="Dynamic">*</asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Pending Action</label>
                                        <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Final Approval</label>
                                        <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="form-control" style="max-width: 100% !important; width: 100% !important;">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Expected From Date</label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtExpectedReturnDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="imgExpectedReturnDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="ceExpectedReturnDate" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtExpectedReturnDate" Format="dd/MM/yyyy" PopupButtonID="imgExpectedReturnDate">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>&nbsp;</label>
                                        <div>
                                            <asp:CheckBox ID="ChkShowArticles" Text="Show Articles" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Expected To Date</label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtExpectedReturnToDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="imgExpectedReturnToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="ceExpectedReturnToDate" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtExpectedReturnToDate" Format="dd/MM/yyyy" PopupButtonID="imgExpectedReturnToDate">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer text-center" style="margin-top: 20px;">
                            <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary" />
                            <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="90px" Height="23px" Style="margin-left:15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
                        </div>
                    </div>

                    <div class="card" style="margin-top: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white" style="padding: 10px 15px;">
                            <h2 style="margin:0;font-weight:bold;font-size:16px"><i class="fa fa-list"></i> Gate Pass Report List</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive">
                                <asp:GridView ID="gvGatePassReport" SkinID="WithOutPaging" runat="server" Width="150%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Gate Pass ID">
                                            <ItemTemplate>
                                                <a href='<%# "/Inventory/Transactions/GatePass.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") + "&GPID="+ DataBinder.Eval(Container.DataItem,"Gatepass_ID") %>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Gatepass_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                                </a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Print">
                                            <ItemTemplate>
                                                <asp:HyperLink ID="lnkPrint" NavigateUrl='<%# "../Reports/rptGatePass.aspx?Gatepass_ID="+ DataBinder.Eval(Container.DataItem,"Gatepass_ID") %>'
                                                    runat="server" Target="_parent">View</asp:HyperLink>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Version">
                                            <ItemTemplate>
                                                <a href='<%# "../../Inventory/Reports/GatePassVersioningReport.aspx?GPTID=" + DataBinder.Eval(Container.DataItem, "Transaction_ID")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>);"
                                                    target="_blank">View Version</a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                        <asp:BoundField DataField="Department" HeaderText="Department"></asp:BoundField>
                                        <asp:BoundField DataField="Gatepass_Instructions" HeaderText="Gate Pass Instructions"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Returnable" HeaderText="Return Type"></asp:BoundField>
                                        <asp:BoundField DataField="Issue_Type" HeaderText="Issue Type"></asp:BoundField>
                                        <asp:BoundField DataField="Required_For" HeaderText="Issue To"></asp:BoundField>
                                        <asp:BoundField DataField="Reason" HeaderText="Reason"></asp:BoundField>
                                        <asp:BoundField DataField="Item_ID" HeaderText="Article ID"></asp:BoundField>
                                        <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                        <asp:BoundField DataField="GatePass_Qty" HeaderText="Original Quantity"></asp:BoundField>
                                        <asp:BoundField DataField="CheckOutQuantity" HeaderText="Check-Out Quantity"></asp:BoundField>
                                        <asp:BoundField DataField="ReceivedQuantity" HeaderText="Check-In Quantity"></asp:BoundField>                        
                                        <asp:BoundField DataField="BalanceQuantity" HeaderText="Balance Quantity"></asp:BoundField>
                                        <asp:BoundField DataField="UoM" HeaderText="UoM"></asp:BoundField>
                                        <asp:BoundField DataField="Expected_Return_Date" HeaderText="Expected Return Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Actual_Return_Date" HeaderText="Actual Return Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                        <asp:BoundField DataField="Closed" HeaderText="Closed"></asp:BoundField>
                                        <asp:BoundField DataField="Status_Name" HeaderText="Status"></asp:BoundField>
                                        <asp:BoundField DataField="Last_Approved" HeaderText="Final Approved"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="headerstyle2" />
                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                </asp:GridView>
                            </div>
                            <div style="margin-top:20px;text-align:center;">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="button" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="button" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="button" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="button" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                <br />
                                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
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
        function SelectedItemListID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItemID.ClientID%>").val(name[1].trim())
            $("#<%=hdnItemID.ClientID%>").val(name[0].trim())
        }

        function SelectedIssueToListID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=hdnIssueTo.ClientID%>").val(name[0].trim())
            $("#<%=txtIssueTo.ClientID%>").val(name[1].trim())

        }
    </script>

</asp:Content>
