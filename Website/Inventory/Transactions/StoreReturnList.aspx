<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="StoreReturnList.aspx.vb" Inherits="Inventory_Transactions_StoreReturnList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<div class="hashoo-main-content hashoo-transaction"><div class="hashoo-container">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Store Return List</h4><p class="hashoo-page-subtitle">Search and manage store returns</p></div>
<asp:UpdatePanel ID="updtReciptListk" runat="server">

        <ContentTemplate>
<div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
<asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
<div class="row mb-4">
<div class="col-md-6"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Status</label>
<asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="hashoo-form-control" style="width: 80%; display: block;">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
</div>
<div class="col-md-6"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Store Return ID</label>
<asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtTransactionID" runat="server" CssClass="hashoo-form-control" style="width: 80%; display: block;"></asp:TextBox>
                                </ContentTemplate>
                            </asp:UpdatePanel>
</div>
</div>
<div class="row mb-3"><div class="col-12">
<ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_signatories"
                                ExpandControlID="pnlCollapsible_signatories" TargetControlID="pnlSignatories"
                                ImageControlID="imgSignatories" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                            </ajaxToolkit:CollapsiblePanelExtender>
                            <asp:Panel ID="pnlCollapsible_signatories" runat="server" CssClass="collapsible-header" style="cursor: pointer; padding: 10px; background: #f8f9fa; border-radius: 5px; margin-bottom: 10px;">
                                <p class="p mb-0" style="font-size: 16px; font-weight: 600; cursor: pointer;">
                                    <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" />
                                    Advance Search
                                </p>
                            </asp:Panel>
                            <asp:Panel ID="pnlSignatories" runat="server">
<div class="row mb-4">
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Return Type</label>
<asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlFormID" Enabled="false" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Store</label>
<asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlWarehouseID" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">From Date</label>
<asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                                <ContentTemplate>
                                                    <div style="position: relative; width: 90%;"><asp:TextBox ID="txtFromDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="hashoo-form-control" style="width: 100%; display: block; padding-right: 40px;"></asp:TextBox>
                                                    <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                    <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate"
                                                        Format="dd/MM/yyyy" PopupButtonID="imgFromDate">
                                                    </asp:CalendarExtender></div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
</div><div class="row mb-4">
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Item</label>
<asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" style="width: 90%; display: block;"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                                        TargetControlID="txtItem" CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="True">
                                                    </asp:AutoCompleteExtender>
                                                </ContentTemplate>
                                            </asp:UpdatePanel><div id="AutoCompleteMyElement">
                                            </div>
                                            <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
</div>
<div class="col-md-4"></div>
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">To Date</label>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <div style="position: relative; width: 90%;"><asp:TextBox ID="txtToDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="hashoo-form-control" style="width: 100%; display: block; padding-right: 40px;"></asp:TextBox>
                                                    <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                    <asp:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate"
                                                        Format="dd/MM/yyyy" PopupButtonID="imgToDate">
                                                    </asp:CalendarExtender></div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
</div><div class="row mb-4">
<div class="col-md-4"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Prepared By</label>
<asp:DropDownList ID="ddlPreperedBy" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block;">
                                            </asp:DropDownList>
</div>
<div class="col-md-8"><label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; display: block;">Origin</label>
<asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                                <ContentTemplate>

                                                    <asp:DropDownList ID="ddlOriginType" Enabled="false" runat="server" AutoPostBack="True" SkinID="WithOutJquery" CssClass="hashoo-form-control" style="width: 90%; display: block; margin-bottom: 10px;">
                                                    </asp:DropDownList>

                                                    <asp:HiddenField ID="hdnOriginID" runat="server" />
                                                    <asp:TextBox ID="txtOriginID" runat="server" AutoPostBack="true" MaxLength="50" TabIndex="10" CssClass="hashoo-form-control" style="width: 90%; display: block;"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvOriginID" runat="server" ControlToValidate="txtOriginID"
                                                        ErrorMessage="Origin is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save">
                                                    </asp:RequiredFieldValidator>
                                                    <asp:AutoCompleteExtender ID="aceOriginID" runat="server" ServiceMethod="GetOriginList"
                                                        TargetControlID="txtOriginID" CompletionListElementID="Div" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedValue">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="Div">
                                                    </div>

<%--                                                    <asp:DropDownList ID="ddlOriginID" runat="server" AutoPostBack="false" SkinID="WithOutJquery">
                                                    </asp:DropDownList>--%>

                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</div>
</div>
<asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox ID="txtDocumentID" runat="server" SkinID="small-textbox" Visible="false"></asp:TextBox>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlPurchasedBy" runat="server" AppendDataBoundItems="true"
                                                        Visible="false" SkinID="WithOutJquery">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
<asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlPurchaseType" runat="server" AppendDataBoundItems="true"
                                                        Visible="false" SkinID="WithOutJquery">
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
</asp:Panel></div></div>
<div class="row mb-3"><div class="col-12 text-center"><asp:Button ID="btnView" AccessKey="V" runat="server" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="Search"></asp:Button>
<asp:Button ID="btnCreate" CssClass="hashoo-btn hashoo-btn-primary me-2" runat="server" Text="New" />
<asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="80" Height="23" AccessKey="E" Style="display: inline-block; vertical-align: middle;" /></div></div>
</div></div></div></div>
        </ContentTemplate>

    </asp:UpdatePanel>

    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
        <ContentTemplate>
            <div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
<div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                <asp:UpdatePanel ID="updgrid" runat="server"> <%--Changes by Owais--%>
                    <ContentTemplate>
                        <asp:GridView ID="GridView1" EmptyDataText="No Data Found!" DataKeyNames="Transaction ID"
                    AutoGenerateColumns="false" Visible="false" runat="server" Width="100%" AllowPaging="false" AllowSorting="True"
                    ShowFooter="false" SkinID="WithOutPaging" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
<HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
<EmptyDataRowStyle CssClass="text-center text-muted p-4" />
<RowStyle CssClass="table-row" />
<AlternatingRowStyle CssClass="table-alt-row" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((CInt(ViewState("currentPageNumber")) - 1) * 20) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Transaction ID" HeaderText="Receipt ID" />
<%--                        <asp:BoundField DataField="PO_ID" HeaderText="PO ID" />--%>
                        <%--<asp:BoundField DataField="Receipt_Date" HeaderText="Date" />--%>
                        <asp:BoundField DataField="Make_Date" HeaderText="Date" />
                        <asp:BoundField DataField="DocumentTR_ID" HeaderText="Document" />
                        <asp:BoundField DataField="ID" HeaderText="Supplier" />

                        <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" />
                        <asp:BoundField DataField="Sent By" HeaderText="Sent By" />
                        <asp:BoundField DataField="Sent To" HeaderText="Sent To" />

                    </Columns>
                </asp:GridView>

                <asp:GridView ID="GridView2" EmptyDataText="No Data Found!" DataKeyNames="Transaction ID"
                    AutoGenerateColumns="false" runat="server" Width="100%" SkinID="WithOutPaging" AllowPaging="false" AllowSorting="True"
                    ShowFooter="false" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
<HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
<EmptyDataRowStyle CssClass="text-center text-muted p-4" />
<RowStyle CssClass="table-row" />
<AlternatingRowStyle CssClass="table-alt-row" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((CInt(ViewState("currentPageNumber")) - 1) * 50) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <%--<asp:BoundField DataField="Transaction ID" HeaderText="Receipt ID"></asp:BoundField>--%>

                        <asp:TemplateField HeaderText="Receipt ID">
                            <ItemTemplate>
                                <a href="StoreReturn.aspx?OperationMode=Edit&TransactionID=<%#Container.DataItem("Transaction ID")%>&SentTo=<%#Container.DataItem("Sent_To")%>" id="a"
                                    onclick="showred()" target="_parent">
                                    <%# DataBinder.Eval(Container.DataItem, "Transaction ID")%>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

<%--                        <asp:BoundField DataField="PO_ID" HeaderText="PO ID" />--%>
                        <%--<asp:BoundField DataField="Receipt_Date" HeaderText="Date" />--%>
                        <asp:BoundField DataField="Make_Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}" />
                        <asp:BoundField DataField="DocumentTR_ID" HeaderText="Receipt Type" />
                        <asp:BoundField DataField="ID" HeaderText="Supplier/Department" />

                        <asp:BoundField DataField="Prepared By" HeaderText="Prepared By" />
                        <asp:BoundField DataField="Sent By" HeaderText="Sent By" />
                        <asp:BoundField DataField="Sent To" HeaderText="Sent To" />
                        <asp:BoundField DataField="ActivityType_Name" HeaderText="Pending Action" />
                    </Columns>
                </asp:GridView>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ibtnExport" />
                    </Triggers>
                </asp:UpdatePanel>
                
            </div>
            <div class="d-flex flex-wrap justify-content-center align-items-center mt-4 gap-2" style="margin-bottom: 20px;">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last"
                    OnCommand="ChangePage" Visible="False" />
                <span class="ms-3 d-flex align-items-center text-dark fw-medium" style="font-size: 16px;"><asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"> Page </asp:Label>
                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"></asp:Label>
                &nbsp;<asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"> of </asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent"
                    BorderColor="Transparent"></asp:Label></span>
            </div>
</div></div></div></div>
        </ContentTemplate>
    </asp:UpdatePanel>
    <script language="javascript" type="text/javascript">

        function SelectedValue(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnOriginID.ClientID%>');
            DepCode.value = evalue;
            var name = source._element.value.split(' | ');
            DepCode.value = name[0].trim();
            source._element.value = name[1].trim();
        }

    </script>
</div></div>
</asp:Content>

