<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Department_Stock_Items_List.aspx.cs" EnableEventValidation="false" Inherits="Inventory_Transactions_Department_Stock_Items_List" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

<link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<div class="hashoo-main-content hashoo-transaction"><div class="hashoo-container"><div class="hashoo-page-header"><h4 class="hashoo-page-title">Unconsumed Departmental Stock List</h4><p class="hashoo-page-subtitle">Search and manage departmental stock</p></div>
    <asp:UpdatePanel ID="updtMrrList" runat="server">
        <ContentTemplate>

<div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body">
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                            <ContentTemplate>
                                <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </ContentTemplate>
                        </asp:UpdatePanel>
<asp:Panel ID="pnlSignatories" runat="server">
<div class="row mb-3">
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Department</label><asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="hashoo-form-control">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel></div></div>
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Closed</label><asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlIsClosed" runat="server" CssClass="hashoo-form-control">
                                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                                    <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="No" Value="0" Selected="True"></asp:ListItem>
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel></div></div>
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">From Date</label><asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                            <ContentTemplate>
                                                <div class="hashoo-input-icon-wrapper"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:Image ID="imgFromDate" CssClass="hashoo-input-icon" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                <asp:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></asp:CalendarExtender></div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel></div></div>
</div>
<div class="row mb-3">
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">To Date</label><asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <div class="hashoo-input-icon-wrapper"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:Image ID="imgToDate" CssClass="hashoo-input-icon" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                <asp:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></asp:CalendarExtender></div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel></div></div>
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Item/Article Name</label><asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control"></asp:TextBox>

                                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                    ServiceMethod="GetItemList" TargetControlID="txtItem"
                                                    CompletionListElementID="AutoCompleteMyElement2"
                                                    CompletionInterval="0" EnableCaching="True"
                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                                    CompletionListCssClass="CompletionListCssClass"
                                                    OnClientItemSelected="SelectedItem"
                                                    CompletionSetCount="30"
                                                    UseContextKey="true">
                                                </asp:AutoCompleteExtender>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <div id="AutoCompleteMyElement2"></div>
                                        <asp:HiddenField ID="hdnitemCode" runat="server" Value="" /></div></div>
<div class="col-md-4"><div class="hashoo-form-group"><label class="hashoo-form-label">Prepared By</label><asp:UpdatePanel ID="UpdatePanel505" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtPreparedByID" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:AutoCompleteExtender ID="acPreparedBy" runat="server"
                                                    ServiceMethod="GetPreparedBys" TargetControlID="txtPreparedByID"
                                                    CompletionListElementID="AutoCompleteMyElement3"
                                                    CompletionInterval="0" EnableCaching="True"
                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                                    CompletionListCssClass="CompletionListCssClass"
                                                    CompletionSetCount="30"
                                                    OnClientItemSelected="SelectedPreparedBy"
                                                    UseContextKey="true">
                                                </asp:AutoCompleteExtender>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <div id="AutoCompleteMyElement3"></div>
                                        <asp:HiddenField ID="hdnPreparedByID" runat="server" Value="" /></div></div>
</div>
</asp:Panel>
<div class="text-center mt-3">
<asp:Button ID="btnView" CssClass="hashoo-btn hashoo-btn-primary" AccessKey="V" runat="server" Text="Search" OnClick="btnView_Click"></asp:Button>
</div></div></div></div></div>
        </ContentTemplate>
    </asp:UpdatePanel>

    <asp:UpdatePanel ID="UpdatePanel2" runat="server" ChildrenAsTriggers="true">
        <ContentTemplate>

            <div class="row mb-3"><div class="col-lg-11 col-xl-10 mx-auto"><div class="hashoo-card"><div class="hashoo-card-body"><div class="hashoo-table-wrapper" style="width:100%; overflow:auto; max-height:600px; border:1px solid #dee2e6; border-radius:4px;">

                <asp:GridView ID="gvStockItems" EmptyDataText="No Data Found!" SkinID="WithOutPaging" DataKeyNames="Stock_ID" AutoGenerateColumns="false"
                    runat="server" OnRowDataBound="gvStockItems_RowDataBound" OnSelectedIndexChanged="gvStockItems_SelectedIndexChanged" ShowFooter="false" CssClass="hashoo-table table table-bordered table-hover mb-0" style="width:100%; white-space:nowrap; font-size:14px;">
                    <Columns>
                        <asp:TemplateField HeaderText="S.No.">
                            <ItemTemplate>
                                <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                        <asp:BoundField DataField="Name" HeaderText="Department" />
                        <asp:BoundField DataField="Comments" HeaderText="Comments" />
                        <asp:BoundField DataField="Stock_Date" HeaderText="Balance Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="Created_By_ID" HeaderText="Prepared By" />
                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="Is_Closed" HeaderText="Closed" />
                        <asp:BoundField DataField="Is_Active" HeaderText="Status" />
                    </Columns>

                    <EmptyDataRowStyle CssClass="emptyrow" />

                    <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Bold="true" Font-Size="13px" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>

                </asp:GridView>

            </div>
            <div class="d-flex flex-wrap justify-content-center align-items-center mt-4 gap-2">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                <span class="ms-3">
                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                </span>
            </div></div></div></div></div>
        </ContentTemplate>
    </asp:UpdatePanel>
</div></div>
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">
    <style type="text/css">
        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }
    </style>
    <script type="text/javascript">
        function GetItem(link, Id) {
            var row = link.parentNode.parentNode;
            row.style.cssText = 'background-color:#C0C0C0 !important';
        }
        function SelectedItem(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnitemCode = document.getElementById('<%=hdnitemCode.ClientID%>');
            hdnitemCode.value = evalue
            var name = source._element.value
            source._element.value = name
        }
        function SelectedPreparedBy(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnPreparedByID = document.getElementById('<%=hdnPreparedByID.ClientID%>');
            hdnPreparedByID.value = evalue
            var name = source._element.value
            source._element.value = name
        }
    </script>
</asp:Content>


