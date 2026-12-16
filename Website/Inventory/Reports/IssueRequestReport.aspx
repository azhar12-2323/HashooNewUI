<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="IssueRequestReport.aspx.cs" Inherits="IssueRequestReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<style type="text/css">
.issue-report .form-group {margin-bottom:16px;}
.issue-report .form-group > label {display:block;font-size:16px;font-weight:700;margin-bottom:10px;color:#343a40;}
.issue-report .form-group select, .issue-report .form-group input[type=text] {display:block;width:100% !important;max-width:100%;height:36px;box-sizing:border-box;border:1px solid #ced4da;border-radius:4px;padding:6px 10px;background-color:#fff;}
.issue-report .form-group select:disabled,.issue-report .form-group input:disabled {background-color:#e9ecef;}
.issue-report .ledger-date {display:flex;align-items:center;width:100%;}
.issue-report .ledger-date input {flex:1;min-width:0;}
.issue-report .ledger-date img {cursor:pointer;max-width:22px;}
.issue-report .report-actions {margin-top:12px;}
.issue-report .report-grid {overflow:auto;max-height:600px;width:100%;}
.issue-report .report-grid th {background:#495057 !important;color:white !important;white-space:nowrap;font-size:13px;}
.issue-report .report-grid td {vertical-align:middle;}
</style>
<div class="hashoo-main-content issue-report"><div class="hashoo-container">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Issue Request Report</h4><p class="hashoo-page-subtitle">Search and generate Issue Request Report</p></div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div id="tblListContent" class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
<div class="card-body" style="padding:20px;">
<asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                        <asp:HiddenField ID="hdnReceiptID" runat="server" />
                        <asp:HiddenField ID="hdnOriginID" runat="server" />
                        <asp:HiddenField ID="hdnPOID" runat="server" />
                        <asp:HiddenField ID="hdnItemID" runat="server" />
                        <asp:HiddenField ID="hdnSentTo" runat="server" />
<div class="row">
<div class="col-md-4"><div class="form-group"><label>Property</label>
<asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>IR ID</label>
<asp:TextBox ID="txtIssueRequestID" runat="server"></asp:TextBox>
                        <%--<asp:AutoCompleteExtender ID="aceIssueRequestID" runat="server" ServiceMethod="GetIssueRequestIDList"
                            TargetControlID="txtIssueRequestID" CompletionListElementID="Div1" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssueRequestID">
                        </asp:AutoCompleteExtender>
                        <div id="Div1">
                        </div>--%>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Required For Department</label>
<asp:DropDownList ID="ddlDepartment" runat="server">
                        </asp:DropDownList>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>Required Type</label>
<asp:DropDownList ID="ddlOriginType" runat="server">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Store</label>
<asp:DropDownList ID="ddlStore" runat="server">
                        </asp:DropDownList>
</div></div>
<%--                    <td class="tdRight">PO ID</td>
                    <td class="tdLeft">
                        <asp:TextBox ID="txtPOID" runat="server"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="acePOID" runat="server" ServiceMethod="GetPurchaseOrderList"
                            TargetControlID="txtPOID" CompletionListElementID="Div3" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedPOID">
                        </asp:AutoCompleteExtender>
                        <div id="Div3">
                        </div>

                    </td>--%>
<%--                    <td class="tdRight">Origin</td>
                    <td class="tdLeft">
                        <asp:TextBox ID="txtOrigin" runat="server"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceOrigin" runat="server" ServiceMethod="GetUserList"
                            TargetControlID="txtOrigin" CompletionListElementID="Div2" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOriginID">
                        </asp:AutoCompleteExtender>
                        <div id="Div2">
                        </div>

                    </td>--%>
<div class="col-md-4"><div class="form-group"><label>Item Group</label>
<asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="select" ID="ddlRootCategoryID" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>Item / Article</label>
<asp:TextBox ID="txtItemID" AutoPostBack="true" runat="server"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceItemID" runat="server" ServiceMethod="GetAllItemList"
                            TargetControlID="txtItemID" CompletionListElementID="Div4" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemListID">
                        </asp:AutoCompleteExtender>
                        <div id="Div4">
                        </div>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Final Approval</label>
<asp:DropDownList ID="ddlLastApproved" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Closed</label>
<asp:DropDownList ID="ddlClosed" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Closed" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Not Closed" Value="0"></asp:ListItem>
                        </asp:DropDownList>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>Segment</label>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="select" ID="ddlSegement" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Status</label>
<asp:DropDownList ID="ddlStatus" runat="server">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Major Group</label>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="select" ID="ddlMajorGroupCategory" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>Pending Action</label>
<asp:DropDownList ID="ddlPendingAction" runat="server">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Stock</label>
<asp:DropDownList ID="ddlStock" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Stock" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Non-Stock" Value="0"></asp:ListItem>
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Expenditure Type</label>
<asp:DropDownList ID="ddlExpType" runat="server">
                        </asp:DropDownList>
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>From Date <span class="error">*  </span></label>
<div class="input-group ledger-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false"></asp:TextBox><span class="input-group-addon"><asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></span></div>
                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate">*</asp:RequiredFieldValidator>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Last Sent To</label>
<asp:TextBox ID="txtSentTo" runat="server"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceSentTo" runat="server" ServiceMethod="GetSentToList"
                            TargetControlID="txtSentTo" CompletionListElementID="Div3" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSentToID">
                        </asp:AutoCompleteExtender>
                        <div id="Div3">
                        </div>
</div></div>
<div class="col-md-4"><div class="form-group"><label>&nbsp;</label>
<asp:CheckBox ID="ChkShowArticles" Text="Show Articles" runat="server" />
</div></div>
</div>
<div class="row">
<div class="col-md-4"><div class="form-group"><label>To Date <span class="error">*  </span></label>
<div class="input-group ledger-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false"></asp:TextBox><span class="input-group-addon"><asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></span></div>
                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate">*</asp:RequiredFieldValidator>
</div></div>
</div>

            <div id="tblbutton" class="text-center report-actions">
<asp:Button ID="btnSearch" CssClass="btn btn-primary" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" />
<asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="90px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
</div>
</div>
</div>
            <br />
            <div class="clear">
            </div>
            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Issue Request List</h2></div>
<div class="card-body" style="padding:20px;"><div class="table-responsive report-grid">
                <asp:GridView ID="gvIssueRequestReport" CssClass="table table-striped table-bordered table-hover" SkinID="WithOutPaging" runat="server" Width="150%" EmptyDataText="No Data Found!"
                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal">
                    <Columns>

                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="IR ID">
                            <ItemTemplate>
                                <a href='<%# "/Inventory/Transactions/mrr.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") + "&IRRID="+ DataBinder.Eval(Container.DataItem,"Issue_Request_ID") %>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Issue_Request_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                </a>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# "Total" %>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Version">
                            <ItemTemplate>
                                <a href='<%# "../../Inventory/Reports/IssueRequestVersioning.aspx?IRTID=" + DataBinder.Eval(Container.DataItem, "Transaction_ID")%>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>);"
                                    target="_blank">View Version</a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Issue_Note_ID" HeaderText="Issue Note ID"></asp:BoundField>
                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                        <asp:BoundField DataField="Required_For" HeaderText="Required For"></asp:BoundField>
                        <asp:BoundField DataField="Required_Date" HeaderText="Required Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Segment" HeaderText="Segment"></asp:BoundField>
                        <asp:BoundField DataField="Meal_Type" HeaderText="Sub Segment"></asp:BoundField>
                        <asp:BoundField DataField="MajorGroup" HeaderText="Major Group"></asp:BoundField>
                        <asp:BoundField DataField="Category" HeaderText="Item Group"></asp:BoundField>
                        <asp:BoundField DataField="Item_ID" HeaderText="Article ID"></asp:BoundField>
                        <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>


                        <asp:TemplateField HeaderText="Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"Req_Qty"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["QtyTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="UoM" HeaderText="UoM"></asp:BoundField>
                        <asp:BoundField DataField="Last Modified By" HeaderText="Last Modified By"></asp:BoundField>
                        <asp:BoundField DataField="Last Modified Date" HeaderText="Last Modified Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Reason/Justification" HeaderText="Reason/Justification"></asp:BoundField>
                        <%--<asp:BoundField DataField="Unit_Price" HeaderText="Unit Price"></asp:BoundField>--%>

                        <asp:TemplateField HeaderText="Unit Price" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"Unit_Price"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["UnitPriceTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <%--                        <asp:BoundField DataField="Total_Price" HeaderText="Total Price"></asp:BoundField>--%>

                        <asp:TemplateField HeaderText="Total Price" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"Total_Price"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["TotalPrice"])%>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <%--<asp:BoundField DataField="Stock" HeaderText="Stock"></asp:BoundField>
                        <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Exp Type"></asp:BoundField>--%>
                        <asp:BoundField DataField="Store" HeaderText="Store"></asp:BoundField>

                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                        <asp:BoundField DataField="Pending Action" HeaderText="Pending Action"></asp:BoundField>
                        <asp:BoundField DataField="Last_Aproved" HeaderText="Last Approved"></asp:BoundField>
                        <asp:BoundField DataField="Closed" HeaderText="Closed"></asp:BoundField>
                        <asp:BoundField DataField="Status_Name" HeaderText="Status"></asp:BoundField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="thead-dark" BackColor="#495057" ForeColor="White" Font-Bold="true" />
                    <FooterStyle CssClass="footerstyle" Font-Bold="true"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
            </div>
            <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                <br />
                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
            </div>
</div></div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>
    <script type="text/javascript">

        <%--function SelectedIssueRequestID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtIssueRequestID.ClientID%>").val(name[2].trim())
            $("#<%=hdnReceiptID.ClientID%>").val(name[2].trim())
        }--%>

        <%--        function SelectedOriginID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtOrigin.ClientID%>").val(name[2].trim())
            $("#<%=hdnOriginID.ClientID%>").val(name[2].trim())
        }--%>

<%--        function SelectedPOID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtPOID.ClientID%>").val(name[2].trim())
            $("#<%=hdnPOID.ClientID%>").val(name[2].trim())
        }--%>

        function SelectedSentToID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSentTo.ClientID%>").val(name[1].trim())
            $("#<%=hdnSentTo.ClientID%>").val(name[0].trim())
        }

        function SelectedItemListID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItemID.ClientID%>").val(name[2].trim())
            $("#<%=hdnItemID.ClientID%>").val(name[2].trim())
        }

    </script>
</div></div>
</asp:Content>