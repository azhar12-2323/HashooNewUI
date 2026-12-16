<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="IssueNoteReport.aspx.cs" Inherits="IssueNotetReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<style type="text/css">
.in-report .pr-filters { display:flex; flex-wrap:wrap; }
.in-report .form-group { margin-bottom:18px; }
.in-report .form-group label { display:block; font-size:16px; font-weight:600; margin-bottom:8px; color:#212529; }
.in-report .form-control { width:100%; box-sizing:border-box; }
.in-report .pr-date { display:flex; align-items:center; gap:8px; }
.in-report .pr-date input { flex:1; min-width:0; }
.in-report .pr-date img { cursor:pointer; }
.in-report .pr-actions { padding-top:12px; }
.in-report .pr-actions input[type=image] { vertical-align:middle; }
.in-report .pr-grid { overflow:auto; max-height:600px; width:100%; }
.in-report .pr-grid table { white-space:nowrap; min-width:100%; }
.in-report .pr-grid th { background:#495057; color:white; }
.in-report .pr-grid th a { color:inherit; }
@media(max-width:767px) { .in-report .pr-filters > div { width:100%; flex:0 0 100%; max-width:100%; } }
</style>
<div class="hashoo-main-content in-report"><div class="hashoo-container">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Issue Note Report</h4><p class="hashoo-page-subtitle">Search and generate Issue Note Report</p></div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="card" id="tblListContent" style="margin-bottom:20px;border:1px solid #ddd;">
                <div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
                <div class="card-body" style="padding:20px;">
                    <div class="mb-3">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                        <asp:HiddenField ID="hdnNoteID" runat="server" />
                        <asp:HiddenField ID="hdnIssueTo" runat="server" />
                        <asp:HiddenField ID="hdnIRID" runat="server" />
                        <asp:HiddenField ID="hdnItemID" runat="server" />
                    </div>
                    <div class="row pr-filters">

                        <div class="col-md-4"><div class="form-group"><label>Property</label>
                        <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Issue ID</label>
                        <asp:TextBox ID="txtIssueNoteID" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceIssueNoteID" runat="server" ServiceMethod="GetIssueNoteIDList"
                            TargetControlID="txtIssueNoteID" CompletionListElementID="Div1" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssueNoteID">
                        </asp:AutoCompleteExtender>
                        <div id="Div1">
                        </div>
                    </div></div>
<%--                    <td class="tdRight">Request By Department
                    </td>
                    <td class="tdLeft">
                        <asp:DropDownList ID="ddlDepartment" runat="server">
                        </asp:DropDownList>
                    </td>--%>
                        <div class="col-md-4"><div class="form-group"><label>Issue Type</label>
                        <asp:DropDownList ID="ddlOriginType" OnSelectedIndexChanged="ddlOriginType_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Store</label>
                        <asp:DropDownList ID="ddlStore" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>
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
                        <div class="col-md-4"><div class="form-group"><label>IR ID</label>
                        <asp:TextBox ID="txtIRID" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="acePOID" runat="server" ServiceMethod="GetIRIDList"
                            TargetControlID="txtIRID" CompletionListElementID="Div3" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssueRequestID">
                        </asp:AutoCompleteExtender>
                        <div id="Div3">
                        </div>

                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Serial No.</label>
                        <asp:TextBox ID="txtSerialNo" runat="server" CssClass="form-control"></asp:TextBox>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Issue To</label>
                        <asp:TextBox ID="txtIssueTo" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceIssueTo" runat="server" ServiceMethod="GetUserList"
                            TargetControlID="txtIssueTo" CompletionListElementID="Div2" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOriginID">
                        </asp:AutoCompleteExtender>
                        <div id="Div2">
                        </div>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Item / Article</label>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtItemID" AutoPostBack="true" runat="server" CssClass="form-control"></asp:TextBox>
                                <asp:AutoCompleteExtender ID="aceItemID" runat="server" ServiceMethod="GetAllItemList"
                                    TargetControlID="txtItemID" CompletionListElementID="Div4" CompletionInterval="0"
                                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                    CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemListID">
                                </asp:AutoCompleteExtender>
                                <div id="Div4">
                                </div>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>
<%--                    <td class="tdRight">Final Approval
                    </td>
                    <td class="tdLeft">
                        <asp:DropDownList ID="ddlLastApproved" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Not Approved" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>--%>
                        <div class="col-md-4"><div class="form-group"><label>Item Group</label>
                        <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="form-control" ID="ddlRootCategoryID" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Segment</label>
                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="form-control" ID="ddlSegement" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Status</label>
                        <asp:DropDownList ID="ddlActive" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>From Date <span class="error">*  </span></label>
                        <div class="pr-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate">*</asp:RequiredFieldValidator>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Expenditure Type</label>
                        <asp:DropDownList ID="ddlExpType" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>MFF Post</label>
                        <asp:DropDownList ID="ddlPost" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Posted" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Un-posted" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Stock</label>
                        <asp:DropDownList ID="ddlStock" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Stock" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Non-Stock" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>To Date <span class="error">*  </span></label>
                        <div class="pr-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate">*</asp:RequiredFieldValidator>
                    </div></div>
<%--                    <td class="tdRight">Checked/Un-Checked</td>
                    <td class="tdLeft">
                        <asp:DropDownList ID="ddlCheckedBy" runat="server">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Checked" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Un-Checked" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>--%>
                        <div class="col-md-4"><div class="form-group"><label>Major Group</label>
                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="form-control" ID="ddlMajorGroupCategory" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>IDs Post</label>
                        <asp:DropDownList ID="ddlIDSPosted" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Posted" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Un-posted" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>Checked By</label>
                        <asp:DropDownList ID="ddlCheckedBy" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Checked" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Un-Checked" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                        <div class="col-md-4"><div class="form-group"><label>&nbsp;</label>
                        <asp:CheckBox ID="ChkShowArticles" Text="Show Articles" runat="server" />
                    </div></div>
                    </div>
                    <div id="tblbutton" class="text-center pr-actions">
<asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary" />
<asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="90px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
                    </div>
                </div>
            </div>
            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;"><div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Issue Note List</h2></div><div class="card-body" style="padding:20px;"><div class="table-responsive pr-grid">
                <asp:GridView ID="gvIssueNoteReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" CssClass="table table-striped table-bordered table-hover">
                    <Columns>

                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Issue ID">
                            <ItemTemplate>
                                <a href='<%# "/"+DataBinder.Eval(Container.DataItem,"Link")+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") + "&TransactionID="+ DataBinder.Eval(Container.DataItem,"Issue_ID") %>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Issue_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Issue_ID")%>
                                </a>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# "Total" %>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="StoreReturnIDs" HeaderText="Store Return ID"></asp:BoundField>
                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                        <asp:BoundField DataField="Issue_Type" HeaderText="Issue Type"></asp:BoundField>
                        <asp:BoundField DataField="Issue_To" HeaderText="Issue To"></asp:BoundField>
                        <asp:BoundField DataField="Segment" HeaderText="Segment"></asp:BoundField>
                        <asp:BoundField DataField="Meal_Type" HeaderText="Meal Type"></asp:BoundField>
                        <asp:BoundField DataField="IR_ID" HeaderText="IR ID / Receipt ID"></asp:BoundField>
                        <asp:BoundField DataField="Issue_Date" HeaderText="Issue Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By"></asp:BoundField>
                        <asp:BoundField DataField="Checked_By" HeaderText="Checked By"></asp:BoundField>
                        <asp:BoundField DataField="Checked_Date" HeaderText="Checked Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Store" HeaderText="Store"></asp:BoundField>
                        <asp:BoundField DataField="MajorGroup" HeaderText="Major Group"></asp:BoundField>
                        <asp:BoundField DataField="Category" HeaderText="Item Group"></asp:BoundField>
                        <asp:BoundField DataField="Item_ID" HeaderText="Article ID"></asp:BoundField>
                        <asp:BoundField DataField="Item" HeaderText="Item / Article Name"></asp:BoundField>
                        <asp:TemplateField HeaderText="Store Return Qty" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"StoreReturnQty"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["SRQtyTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Issued Qty" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"Issue_Qty"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["QtyTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Total Issued Qty" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"TotalIssuedQty"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["TotalIssuedQuantity"])%>
                            </FooterTemplate>
                        </asp:TemplateField>

                        <%--<asp:BoundField DataField="Issue_Qty" HeaderText="Quantity" DataFormatString="{0:N2}"></asp:BoundField>--%>
                        <asp:BoundField DataField="UoM" HeaderText="UoM"></asp:BoundField>
                        <%--<asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="{0:N2}"></asp:BoundField>--%>
                        <asp:TemplateField HeaderText="Unit Price" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"UnitPrice"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["UnitTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>
                        <%--<asp:BoundField DataField="TotalPrice" HeaderText="Total Price" DataFormatString="{0:N2}"></asp:BoundField>--%>
                        <asp:TemplateField HeaderText="Total Price" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}",DataBinder.Eval(Container.DataItem,"TotalPrice"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}",ViewState["TPTotal"])%>
                            </FooterTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Stock" HeaderText="Stock"></asp:BoundField>
                        <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Expenditure Type"></asp:BoundField>
                        <asp:BoundField DataField="posted_in_gl" HeaderText="MFF Post"></asp:BoundField>
                        <asp:BoundField DataField="IDsPost" HeaderText="IDs Post"></asp:BoundField>
                        <asp:BoundField DataField="IDs Posted Date" HeaderText="IDs Posted Date"  DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Is_Active" HeaderText="Status"></asp:BoundField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="thead-dark" />
                    <FooterStyle CssClass="footerstyle" Font-Bold="true"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
            </div>
            <div style="margin-top: 20px; margin-bottom: 70px; display: none" align="center">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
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

        function SelectedIssueNoteID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtIssueNoteID.ClientID%>").val(name[2].trim())
            $("#<%=hdnNoteID.ClientID%>").val(name[2].trim())
        }

        function SelectedOriginID(source, eventArgs) {
            var name = source._element.value;
            var value = eventArgs._value;
            $("#<%=txtIssueTo.ClientID%>").val(name.trim());
            $("#<%=hdnIssueTo.ClientID%>").val(value);
        }

        function SelectedIssueRequestID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtIRID.ClientID%>").val(name[2].trim())
            $("#<%=hdnIRID.ClientID%>").val(name[2].trim())
        }

        function SelectedItemListID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            $("#<%=hdnItemID.ClientID%>").val(name[0].trim());
            $("#<%=txtItemID.ClientID%>").val(name[1].trim());
        }

    </script>
</div></div>
</asp:Content>
