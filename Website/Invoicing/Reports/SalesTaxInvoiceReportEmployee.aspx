<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" CodeFile="SalesTaxInvoiceReportEmployee.aspx.vb" Inherits="Invoicing_Reports_SalesTaxInvoiceReportEmployee" %>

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

        /* date box + calendar icon on one line */
        .upr-page .upr-date { display: flex; align-items: center; gap: 6px; max-width: 333px; }
        .upr-page .upr-date .form-control { flex: 1 1 auto; width: auto !important; min-width: 0; }
        .upr-page .upr-date img { cursor: pointer; flex: 0 0 auto; }
        .upr-page .upr-date span { color: #dc3545; font-weight: 700; }

        /* checkbox row */
        .upr-page .upr-check { min-height: 32px; display: flex; align-items: center; font-size: 13px; font-family: Arial, Helvetica, sans-serif; color: #212529; }
        .upr-page .upr-check label { display: inline !important; margin: 0 0 0 6px !important; font-weight: 600 !important; font-size: 13px !important; }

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
                        <h4 class="hashoo-page-title">Payment Advice Report</h4>
                        <p class="hashoo-page-subtitle">View payment advice report</p>
                    </div>

                    <!-- Hidden field + message (same controls as original) -->
                    <asp:HiddenField ID="hdnSentTo" runat="server" />
                    <div style="margin-bottom: 15px;">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                    </div>

                    <!-- Filter Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-filter"></i> Filters</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">

                            <!-- Row 1: Property, Payment Advice ID, PO ID -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Payment Advice ID</label>
                                        <asp:TextBox ID="txtSalesTaxTransactionID" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>PO ID</label>
                                        <asp:TextBox ID="txtPOID" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                            </div>

                            <!-- Row 2: Receipt ID, Item Group, Item / Article -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Receipt ID</label>
                                        <asp:TextBox ID="txtReceiptID" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Item Group</label>
                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList CssClass="form-control" ID="ddlItemGroup" runat="server">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Item / Article</label>
                                        <asp:TextBox ID="txtItemID" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceItemID" runat="server" ServiceMethod="GetAllItemList"
                                            TargetControlID="txtItemID" CompletionListElementID="Div1" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemListID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div1"></div>
                                    </div>
                                </div>
                            </div>

                            <!-- Row 3: Supplier, Pending Action, Payment Status -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Supplier</label>
                                        <asp:TextBox ID="txtSupplier" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="acSupplier" runat="server" ServiceMethod="GetUserList"
                                            TargetControlID="txtSupplier" CompletionListElementID="Div2" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSupplier">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div2"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Pending Action</label>
                                        <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Payment Status</label>
                                        <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="form-control">
                                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Paid" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Unpaid" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>

                            <!-- Row 4: From Date, From Due Date, Store -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date <span class="error">*</span></label>
                                        <div class="upr-date">
                                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                            <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                                            </ajaxToolkit:CalendarExtender>
                                            <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate">*</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Due Date</label>
                                        <div class="upr-date">
                                            <asp:TextBox ID="txtFromDueDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                            <asp:Image ID="imgFromDueDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtFromDueDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDueDate">
                                            </ajaxToolkit:CalendarExtender>
                                        </div>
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

                            <!-- Row 5: To Date, To Due Date, Invoice No. -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date <span class="error">*</span></label>
                                        <div class="upr-date">
                                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                            <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                            </ajaxToolkit:CalendarExtender>
                                            <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate">*</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Due Date</label>
                                        <div class="upr-date">
                                            <asp:TextBox ID="txtDueDate" runat="server" MaxLength="10" ReadOnly="false" CssClass="form-control"></asp:TextBox>
                                            <asp:Image ID="imgToDueDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                            <ajaxToolkit:CalendarExtender ID="CalendarExtender2" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtDueDate" Format="dd/MM/yyyy" PopupButtonID="imgToDueDate">
                                            </ajaxToolkit:CalendarExtender>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Invoice No.</label>
                                        <asp:TextBox ID="txtInvoiceNo" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                            </div>

                            <!-- Row 6: Last Sent To, Show Articles -->
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Last Sent To</label>
                                        <asp:TextBox ID="txtSentTo" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                                            TargetControlID="txtSentTo" CompletionListElementID="Div3" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div3"></div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>&nbsp;</label>
                                        <div class="upr-check">
                                            <asp:CheckBox ID="ChkShowArticles" Text="Show Articles" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="text-center" style="padding-bottom: 15px;">
                            <asp:Button ID="btnSearch" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click"
                                CssClass="btn btn-primary" />
                            <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
                            <asp:Button ID="btnSendSupplierRep" AccessKey="S" Enabled="false" Visible="false" runat="server"
                                Text="Email Reports To Suppliers" OnClick="btnSendSupplierRep_Click" CssClass="btn btn-primary" Style="margin-left: 15px;" />
                        </div>
                    </div>

                    <br />

                    <!-- Grid Card -->
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary text-white">
                            <h2><i class="fa fa-list"></i> Payment Advice Report List</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive">
                                <asp:GridView ID="gvList" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                                        <asp:TemplateField HeaderText="Payment Advice ID">
                                            <ItemTemplate>
                                                <a href='<%# "/Invoicing/Transaction/SalesTaxInvoice.aspx?OperationMode=Edit&SalesTaxInvoiceID=" & DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID") & "&SentTo=" & DataBinder.Eval(Container.DataItem, "Sent_To_User")%>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Recipt_ID" HeaderText="Receipt ID" />
                                        <asp:BoundField DataField="PO_ID" HeaderText="PO ID" />
                                        <asp:BoundField DataField="Transaction_Date" HeaderText="Payment Advice Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="InvoiceNo" HeaderText="Invoice No." />
                                        <asp:BoundField DataField="InvoiceDate" HeaderText="Invoice Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Payment_Due_Date" HeaderText="Payment Due Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                        <asp:BoundField DataField="Warehouse_Name" HeaderText="Store"></asp:BoundField>
                                        <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="PreparedBy" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Item_Name" HeaderText="Item / Article"></asp:BoundField>

                                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="PR_Qty" HeaderText="Purchase Return Qty" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="Unit_Amount" HeaderText="Unit Price" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="Total_Price" HeaderText="Total Price" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="GST_Percentage" HeaderText="GST %" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="Gst_Amount" HeaderText="GST Amount" DataFormatString="{0:N2}"></asp:BoundField>
                                        <asp:BoundField DataField="Paid" HeaderText="Paid"></asp:BoundField>
                                        <asp:BoundField DataField="Paid_Date" HeaderText="Approval 2 / Payment Date"></asp:BoundField>
                                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                                        <asp:BoundField DataField="Sent_To_User" HeaderText="Last Sent To"></asp:BoundField>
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

    <script type="text/javascript">
        function SelectedSentToID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSentTo.ClientID%>").val(name[1].trim());
            $("#<%=hdnSentTo.ClientID%>").val(name[0].trim());
        }

        function SelectedItemListID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItemID.ClientID%>").val(name[2].trim());
        }

        function SelectedSupplier(source, eventArgs) {
            var name = eventArgs._value;
            $("#<%=txtSupplier.ClientID%>").val(name.trim());
        }
    </script>

</asp:Content>
