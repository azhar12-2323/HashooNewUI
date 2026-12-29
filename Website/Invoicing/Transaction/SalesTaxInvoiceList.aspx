<%@ Page Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true"
    CodeFile="SalesTaxInvoiceList.aspx.vb" Inherits="SalesTaxInvoiceList" %>

<%--Theme="InvoicingMain"--%>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <%--<script type="text/javascript">
        var checkedAll = false;
        var headerInput;
        function checkAll(e) {
            var row = e.parentNode.parentNode;
            var GridView = row.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            headerInput = inputList[0].id;
            checkedAll = ((checkedAll == false) ? true : false);

            $.each(inputList, function (i, v) {
                v.checked = checkedAll;
            });

            if (checkedAll) {
                btnMarkInvoices.disabled = checkedAll;
            }
            else {
                btnMarkInvoices.setAttribute("disabled", "disabled");
            }

        }

        function individualCheck(e) {
            var btnMarkInvoices = document.getElementById("btnMarkInvoices");
            var row = e.parentNode.parentNode;
            var GridView = row.parentNode;
            var inputList = GridView.getElementsByTagName("input");
            headerInput = inputList[0].id;
            $.each(inputList, function (i, v) {
                if (checkedAll) {
                    inputList[0].checked = false;
                    checkedAll = false;
                }
                if (v.id != headerInput) {
                    if ($(inputList + ':checked').length == inputList.length) {
                        inputList[0].checked = true;
                        checkedAll = true;
                        btnMarkInvoices.disabled = false;
                    }
                    else if ($(inputList + ':checked').length > 1) {
                        btnMarkInvoices.disabled = true;
                    }
                    else {
                        btnMarkInvoices.setAttribute("disabled", "disabled");
                    }

                }
            });
        }
    </script>--%>
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
        <%--<p>
            Sales Tax Invoice List
        </p>--%>
        <h4 class="hashoo-page-title">Payment Advice List</h4>
                <p class="hashoo-page-subtitle">Search and manage payment advice</p>
    </div>
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <asp:Label ID="lblerror" runat="server" CssClass="error"></asp:Label>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
    <asp:TabContainer runat="server" ID="Tabs" ActiveTabIndex="0">
        <%--<asp:TabPanel runat="server" ID="tabInvoiceList" Height="100%" Width="100%" HeaderText="Invoice List">--%>
        <%--<asp:TabPanel runat="server" ID="TabPanel1" Height="100%" Width="100%" HeaderText="Payment Advice List">
            <ContentTemplate>
                
            </ContentTemplate>
        </asp:TabPanel>--%>
        <%--<asp:TabPanel runat="server" ID="tabMarkInvoices" Visible="false" Height="100%" Width="100%" HeaderText="Invoice Approval">--%>
        <%--<asp:TabPanel runat="server" ID="tabMarkInvoices" Visible="false" Height="100%" Width="100%" HeaderText="Payment Advice Approval">
            <ContentTemplate>
                <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                    <ContentTemplate>
                        <table id="tblListContent" align="center" class="tbl-content" style="top: 0px; padding: 15px 0;">
                            <tr>
                                <td colspan="4" class="tdCenter">
                                    <asp:Label ID="lblSaveMsg" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td class="tdRight">Payment Advice ID From
                                </td>
                                <td>
                                    <asp:TextBox ID="txtInvoiceFrom" runat="server"></asp:TextBox>
                                </td>
                                <td class="tdRight">From Date
                                </td>
                                <td class="tdLeft">
                                    <asp:TextBox ID="txtMarkInvoiceFromDate" runat="server" SkinID="small-textbox" ValidationGroup="Search"></asp:TextBox>

                                    <asp:ImageButton ID="Image" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                    <ajaxToolkit:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtMarkInvoiceFromDate" Format="dd/MM/yyyy" PopupButtonID="Image">
                                    </ajaxToolkit:CalendarExtender>

                                </td>
                            </tr>
                            <tr>
                                <td class="tdRight">Payment Advice ID To
                                </td>
                                <td>
                                    <asp:TextBox ID="txtInvoiceTo" runat="server"></asp:TextBox>
                                </td>
                                <td class="tdRight">To Date
                                </td>
                                <td class="tdLeft">
                                    <asp:TextBox ID="txtMarkInvoiceToDate" runat="server" SkinID="small-textbox" ValidationGroup="Search"></asp:TextBox>

                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                    <ajaxToolkit:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtMarkInvoiceToDate" Format="dd/MM/yyyy" PopupButtonID="ImageButton1">
                                    </ajaxToolkit:CalendarExtender>

                                </td>
                            </tr>
                        </table>
                        <table id="tblbutton" width="100%" style="padding: 6px 0;">
                            <tr>
                                <td style="text-align: right; width: 50%;">
                                    <asp:Button ID="btnMarkInvoiceSearch" TabIndex="0" AccessKey="S" runat="server" Text="Search" OnClick="btnMarkInvoiceSearch_Click" />
                                </td>
                                <td style="text-align: left">
                                    <asp:Button ID="btnMarkInvoices" TabIndex="0" CausesValidation="false" AccessKey="S" runat="server" Text="Release Payment" OnClick="btnMarkInvoices_Click" />
                                    <asp:Button ID="btnReset" TabIndex="0" AccessKey="R" runat="server" Text="Reset" OnClick="btnReset_Click" />
                                </td>
                            </tr>
                        </table>
                        <div class="gridscroll">
                            <asp:GridView ID="gvMarkInvoiceList" runat="server" SkinID="WithOutPaging" Width="100%" EmptyDataText="No Data Found!"
                                ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" DataKeyNames="Transaction_ID,Sales_Tax_Invoice_ID,Sent_To_ID">
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="CheckBox1" runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Payment Advice ID">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lbtnInvoiceTransactionID3" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>' CommandArgument='<%# "SalesTaxInvoiceID=" + DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID").ToString() + "&" + "SentTo=" + User.Identity.Name%>' OnCommand="lbtnInvoiceTransactionID_Command">
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:BoundField DataField="Source_Ref_ID" HeaderText="PO ID"></asp:BoundField>
                                    <asp:BoundField DataField="Source_Transaction_ID" HeaderText="PR ID"></asp:BoundField>
                                    <asp:BoundField DataField="CustomerName" HeaderText="Supplier"></asp:BoundField>
                                    <asp:TemplateField HeaderText="Vendor Invoice No.">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtVendorInvoiceNo" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvVendorInvoiceNo" runat="server" CssClass="error"
                                                Enabled="False" ControlToValidate="txtVendorInvoiceNo" Display="Dynamic"> * </asp:RequiredFieldValidator>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:N}" DataField="Total_Sale_Amount"
                                        HeaderText="Total Value"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Prepared_Date"
                                        HeaderText="Prepared Date"></asp:BoundField>
                                    <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Send_Date"
                                        HeaderText="Sent Date"></asp:BoundField>
                                    <asp:BoundField DataField="Status_Name" HeaderText="Status"></asp:BoundField>

                                    <asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:HyperLink ID="lnkPrint" NavigateUrl='<%# "../reports/SalesTaxInvoiceReport.aspx?SalesTaxInvoiceID="& DataBinder.Eval(Container.DataItem,"Sales_Tax_Invoice_ID") %>'
                                                runat="server" Target="_parent">Print</asp:HyperLink>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle CssClass="emptyrow" />
                                <HeaderStyle CssClass="headerstyle2" />
                                <FooterStyle CssClass="footerstyle"></FooterStyle>
                                <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                            </asp:GridView>
                        </div>
                        <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
                            <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnFirst2" runat="server" Text="<<" CssClass="button" CommandName="First"
                                        OnCommand="MarkInvoiceChangePage" Visible="False" />
                                    <asp:Button ID="btnPrevious2" runat="server" Text="<" CssClass="button" CommandName="Previous"
                                        OnCommand="MarkInvoiceChangePage" Visible="False" />
                                    <asp:Button ID="btnNext2" runat="server" Text=">" CssClass="button" CommandName="Next"
                                        OnCommand="MarkInvoiceChangePage" Visible="False" />
                                    <asp:Button ID="btnLast2" runat="server" Text=">>" CssClass="button" CommandName="Last"
                                        OnCommand="MarkInvoiceChangePage" Visible="False" />
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <br />
                            <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                <ContentTemplate>
                                    <asp:Label ID="lblFirst" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                        BorderColor="Transparent" ForeColor="#3495D0"> Page </asp:Label>
                                    <asp:Label ID="lblCurrentPage2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                        BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                    <asp:Label ID="lblNext" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                        BorderColor="Transparent" ForeColor="#3495D0"> of </asp:Label>
                                    <asp:Label ID="lbltotalPages2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                        BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </ContentTemplate>
        </asp:TabPanel>--%>
    </asp:TabContainer>
    <div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
    <div class="hashoo-form-section" id="dvSearchList" runat="server">
                    <div class="hashoo-form-section">
                        <%--style="width: 100%; position: relative; top: 22px;"--%>
                        <div class="row mb-3">
                            <div class="col-12">
                                
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Status</label>
<asp:UpdatePanel ID="UpdatePanel11" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control">
                                            <asp:ListItem Text="All"></asp:ListItem>
                                            <asp:ListItem Text="Pending Your Action" Selected="true"></asp:ListItem>
                                            <asp:ListItem Text="Pending Next Level Action"></asp:ListItem>
                                            <asp:ListItem Text="Paid"></asp:ListItem>
                                            <asp:ListItem Text="Cancelled"></asp:ListItem>
                                        </asp:DropDownList>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
                            <div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Payment Advice ID</label>
<asp:UpdatePanel ID="UpdatePanel125" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtSalesTaxInvoiceTransactionID" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-12">
                                <ajaxToolkit:CollapsiblePanelExtender ID="cpeAdvanceSearch" runat="server" CollapseControlID="pnCpeAdvanceSearchHeader"
                                    ExpandControlID="pnCpeAdvanceSearchHeader" TargetControlID="pnCpeAdvanceSearch"
                                    ImageControlID="imgSource" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                    Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                </ajaxToolkit:CollapsiblePanelExtender>
                                <asp:Panel ID="pnCpeAdvanceSearchHeader" runat="server" CssClass="collapsible-header hashoo-card-header" style="cursor:pointer; border-radius:5px; margin-bottom:12px; background:#f8f9fa;">
                                    <p class="p mb-0" style="cursor:pointer; font-size:16px; font-weight:600;">
                                        <asp:Image ID="imgSource" runat="server" ImageAlign="AbsMiddle" />
                                        Advance Search
                            <%-- <p style="border-bottom: 1px dashed #CCCCCC; margin: 0 auto; position: relative;
                                        top: 10px; width: 99.7%;" />
                                </p>--%>
                                </p>
</asp:Panel>
                                <asp:Panel ID="pnCpeAdvanceSearch" runat="server">
                                    <div id="tblAdvanceSearch" class="hashoo-form-section">
                                        <div class="row mb-3">
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">PO ID</label>
<asp:UpdatePanel ID="UpdatePanel12" runat="server">
                                                    <ContentTemplate>
                                                        <asp:TextBox ID="txtSourceRefID" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
</div></div>
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Item</label>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                    <ContentTemplate>
                                                        <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                        <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                                            TargetControlID="txtItem" CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="30" UseContextKey="True">
                                                        </asp:AutoCompleteExtender>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
</div></div>
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">From Date</label>
<div class="hashoo-input-icon-wrapper"><asp:TextBox ID="txtFromDate" runat="server" SkinID="small-textbox" CssClass="hashoo-form-control"></asp:TextBox>
                                                            <asp:ImageButton ID="Image2" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" CssClass="hashoo-input-icon" />
                                                        
<ajaxToolkit:CalendarExtender ID="CalendarExtender2" CssClass="MyCalendar" runat="server"
                                                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="Image2">
                                                            </ajaxToolkit:CalendarExtender></div>
</div></div>
                                        </div>
                                        <div class="row mb-3">
                                            <%--<td class="tdRight">
                                            Trans.Status
                                        </td>
                                        <td class="tdLeft" style="width: 228px">
                                            <asp:UpdatePanel ID="UpdatePanel555" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlTransactionStatus" runat="server" CssClass="select" Width="100px">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </td>
                                            --%>
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Supplier</label>
<asp:UpdatePanel ID="UpdatePanel121" runat="server">
                                                    <ContentTemplate>
                                                        <asp:TextBox ID="txtCustomer" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
</div></div>
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Records / Page</label>
<asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                                    <ContentTemplate>
                                                        <asp:TextBox ID="txtPageSize" runat="server" SkinID="small-textboxNumeric" Text="20" CssClass="hashoo-form-control"></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender runat="server" ID="fteps" TargetControlID="txtPageSize"
                                                            ValidChars="1234567890">
                                                        </asp:FilteredTextBoxExtender>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
</div></div>
                                            <div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">To Date</label>
<div class="hashoo-input-icon-wrapper"><asp:TextBox ID="txtToDate" runat="server" SkinID="small-textbox" CssClass="hashoo-form-control"></asp:TextBox>
                                                            <asp:ImageButton ID="Image1" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20"
                                                                Height="20" CssClass="hashoo-input-icon" />
                                                        
<ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server"
                                                                TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="Image1">
                                                            </ajaxToolkit:CalendarExtender></div>
</div></div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                    
                </div>
                <div class="row mb-3">
                    <%--style="float: left; margin-right: 15px; margin-top: 14px;" --%>
                    <div class="col-12 text-center">
                            <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2"
                                        Text="Search"></asp:Button>
                                    &nbsp;
                        <asp:Button ID="btnCreate" OnClick="btnCreate_Click" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2" Visible="false"
                            Text="Create"></asp:Button>
                                    <asp:ImageButton ID="btnExcel" runat="server" Visible="false" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                        Width="80" Height="23" Style="display:inline-block; vertical-align:middle;" OnClick="btnExcel_Click" ToolTip="Export to Excel" />
                                </ContentTemplate>
                            </asp:UpdatePanel>

                            <%--<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                <ContentTemplate>
                                </ContentTemplate>
                            </asp:UpdatePanel>--%>


                        </div>
                </div>
                
</div></div></div></div>
<div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
    <div class="hashoo-table-wrapper" style="width:100%; overflow:auto; max-height:600px; border:1px solid #dee2e6; border-radius:4px;">
                    <%--style="float: right; margin-right: 15px; margin-bottom: 15px;"--%>
                    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                        <ContentTemplate>
                            <asp:GridView ID="gvList" runat="server" EmptyDataText="No Data Found!"
                                ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" SkinID="WithOutPaging" DataKeyNames="Transaction_ID" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space:nowrap; min-width:100%; font-size:14px;">
                                <%--Width="100%" GridLines="None" ForeColor="#333333"
                            CellPadding="4" AutoGenerateColumns="False" EmptyDataText="No Data Found!" DataKeyNames="Transaction_ID"
                            ShowFooter="True"--%>
                                <Columns>
                                    <asp:TemplateField HeaderText="Sr. No.">
                                        <ItemTemplate>
                                            <%#((CInt(ViewState("currentPageNumber")) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:BoundField DataField="Transaction_ID" HeaderText="ST Invoice ID"></asp:BoundField>--%>
                                    <%--<asp:TemplateField HeaderText="ST Invoice ID">--%>
                                    <asp:TemplateField HeaderText="Payment Advice ID">
                                        <ItemTemplate>
                                            <%--<asp:LinkButton ID="lbtnInvoiceTransactionID" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>' CommandArgument='<%# "SalesTaxInvoiceID=" + DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID").ToString() + "&" + "SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_User").ToString()%>' OnCommand="lbtnInvoiceTransactionID_Command" >
                                            </asp:LinkButton>--%>
                                            <a href='<%# "SalesTaxInvoice.aspx?OperationMode=Edit&SalesTaxInvoiceID=" & DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID") & "&SentTo=" & DataBinder.Eval(Container.DataItem, "Sent_To_User")%>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>

                                    <asp:BoundField DataField="Receipt_ID" HeaderText="Receipt ID"></asp:BoundField>
                                    <%--<asp:BoundField DataField="Source_Transaction_ID" HeaderText="PR ID"></asp:BoundField>--%>

                                    <asp:BoundField DataField="CustomerName" HeaderText="Supplier"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:N}" DataField="Total_Sale_Amount"
                                        HeaderText="Total Price"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Prepared_Date"
                                        HeaderText="Prepared Date"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Payment_Due_Date"
                                        HeaderText="Payment Due Date"></asp:BoundField>

                                    <%--<asp:BoundField DataField="Invoice_Type_Name" HeaderText="Invoice Type"></asp:BoundField>--%>
                                    <%--<asp:BoundField DataField="Prepared_by_ID" HeaderText="Prepared By"></asp:BoundField>--%>
                                    <%--<asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Received_Date"
                            HeaderText="Recovery Rec Date"></asp:BoundField>
                        <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Received_Date_Customer"
                            HeaderText="Customer Rec Date"></asp:BoundField>--%>
                                    <%--<asp:BoundField DataField="Sent_By" HeaderText="Sent By"></asp:BoundField>--%>

                                    <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Send_Date"
                                        HeaderText="Sent Date"></asp:BoundField>
                                    <asp:BoundField DataField="Status_Name" HeaderText="Status"></asp:BoundField>
                                    <%--<asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lbtnInvoiceTransactionID2" runat="server" Text="View" CommandArgument='<%# "SalesTaxInvoiceID=" + DataBinder.Eval(Container.DataItem, "Sales_Tax_Invoice_ID").ToString() + "&" + "SentTo=" + User.Identity.Name%>' OnCommand="lbtnInvoiceTransactionID_Command">
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>

                                    <asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:HyperLink ID="lnkPrint" NavigateUrl='<%# "../reports/SalesTaxInvoiceReport.aspx?SalesTaxInvoiceID="& DataBinder.Eval(Container.DataItem,"Sales_Tax_Invoice_ID") %>'
                                                runat="server" Target="_parent">Print</asp:HyperLink>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField></asp:TemplateField>
                                </Columns>

                                <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                <FooterStyle CssClass="footerstyle"></FooterStyle>
                                <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                            </asp:GridView>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
                <div class="d-flex flex-wrap justify-content-center align-items-center gap-2 mt-4" style="margin-bottom:20px;">
                    <asp:UpdatePanel ID="UpdatePanel177" runat="server">
                        <ContentTemplate>
                            <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary me-2" CommandName="First"
                                OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary me-2" CommandName="Previous"
                                OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary me-2" CommandName="Next"
                                OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary me-2" CommandName="Last"
                                OnCommand="ChangePage" Visible="False" />
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <br />
                    <asp:UpdatePanel ID="UpdatePanel178" runat="server">
                        <ContentTemplate>
                            <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#3495D0"> Page </asp:Label>
                            <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                            <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#3495D0"> of </asp:Label>
                            <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                        </ContentTemplate>
                        <Triggers>
                            <asp:PostBackTrigger ControlID="btnExcel" />
                            <%--            <asp:PostBackTrigger ControlID="btnSave" />
            <asp:PostBackTrigger ControlID="btnNew" />
            <asp:PostBackTrigger ControlID="btnCancel" />--%>
                        </Triggers>
                    </asp:UpdatePanel>
                </div>
                <%--<script src="../../Scripts/jquery-1.5.1.js" type="text/javascript"></script>--%>
                <script type="text/javascript">
                    function GetItem(link, Id) {
                        var row = link.parentNode.parentNode;
                        row.style.cssText = 'background-color:#C0C0C0 !important';
                    }

                </script>

</div></div></div></div>
</div></div>
</asp:Content>

