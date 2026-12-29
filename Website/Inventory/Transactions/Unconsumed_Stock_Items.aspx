<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Unconsumed_Stock_Items.aspx.cs" Inherits="Inventory_Transactions_Unconsumed_Stock_Items" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<div class="hashoo-main-content hashoo-transaction">
<div class="hashoo-container">
<div class="hashoo-page-header">
<h4 class="hashoo-page-title mb-1">Unconsumed Departmental Stock</h4>
<p class="hashoo-page-subtitle mb-0">Fields marked with <span class="text-danger">*</span> are mandatory</p>
</div>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
<ContentTemplate>
<div class="row mb-3"><div class="col-12"><div class="hashoo-card"><div class="hashoo-card-body">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <asp:Label ID="lblerror" runat="server" ForeColor="red"></asp:Label>
                                        <asp:HiddenField ID="hdnCompanyId" runat="server" />
                                        <asp:Label ID="lblProperty_ID" runat="server" Visible="false"></asp:Label>
                                        <asp:TextBox ID="txtTransactionID" runat="server" Visible="false"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
<div class="hashoo-form-section">
<div class="row mb-3">
<div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Property</label>
<asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                    <ContentTemplate>
                                        <asp:Label CssClass="hashoo-form-control-static" ID="lblProperty" runat="server"></asp:Label>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
<div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Department <span class="error">*</span></label>
<asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList CssClass="hashoo-form-control" ID="ddlDepartment" runat="server" OnSelectedIndexChanged="ddlDepartment_SelectedIndexChanged" AutoPostBack="true" Enabled="true">
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvDepartments" runat="server" CssClass="error" ValidationGroup="Save" ErrorMessage="Department is required."
                                            ControlToValidate="ddlDepartment" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
</div><div class="row mb-3">
<div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Over Group <span class="error">*</span></label>
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList CssClass="hashoo-form-control" ID="ddlItemGroup" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlItemGroup_SelectedIndexChanged">
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvItemGroup" runat="server" CssClass="error" ValidationGroup="Save" ErrorMessage="Department is required."
                                            ControlToValidate="ddlItemGroup" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
<div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Balance Date <span class="error">*</span></label>
<asp:HiddenField ID="hdnReceiptDate" runat="server" Value="" />
<div class="hashoo-input-icon-wrapper"><asp:TextBox CssClass="hashoo-form-control" ID="txtReceivingDate" runat="server" SkinID="small-textbox" placeholder="dd/MM/yyyy" MaxLength="10"></asp:TextBox>
<asp:Image CssClass="hashoo-input-icon" ID="imgReceivingDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
<ajaxToolkit:CalendarExtender ID="ceReceivingDate" CssClass="MyCalendar" runat="server"
                                    TargetControlID="txtReceivingDate" Format="dd/MM/yyyy" PopupButtonID="imgReceivingDate">
                                </ajaxToolkit:CalendarExtender>
</div>
<asp:RegularExpressionValidator ID="revReceiveDate" runat="server" CssClass="error"
                                    ErrorMessage="Receipt date is required as dd/mm/yyyy!" Display="Dynamic" ControlToValidate="txtReceivingDate"
                                    EnableClientScript="False" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>
</div></div>
</div><div class="row mb-3">
<div class="col-md-6"><div class="hashoo-form-group"><label class="hashoo-form-label">Close</label>
<asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                    <ContentTemplate>
                                        <asp:CheckBox CssClass="hashoo-checkbox" ID="chkClosed" Visible="true" Enabled="true" runat="server"></asp:CheckBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
</div></div>
</div><div class="row mb-3">
<div class="col-md-12"><div class="hashoo-form-group"><label class="hashoo-form-label">Comments</label>
<asp:TextBox CssClass="hashoo-form-control" ID="txtComments" runat="server" Width="100%" Rows="3" TextMode="MultiLine">
                                    </asp:TextBox>
</div></div>
</div><div class="row mb-3">
<div class="col-12 text-center"><asp:Button ID="btnView" runat="server" OnClick="btnView_Click" ValidationGroup="Save" CssClass="hashoo-btn hashoo-btn-primary" Text="View"></asp:Button></div>
</div>
</div></div></div></div></div>
<div class="row mb-3"><div class="col-12"><div class="hashoo-card">
<ajaxToolkit:CollapsiblePanelExtender ID="cpeItemDetails" runat="server" CollapseControlID="pnlCollapsible_ItemDetails"
                    ExpandControlID="pnlCollapsible_ItemDetails" TargetControlID="pnlItemDetails"
                    ImageControlID="pnlCollapsible_ItemDetails_Image1" Enabled="true" ExpandDirection="Vertical"
                    ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                    CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                </ajaxToolkit:CollapsiblePanelExtender>
<asp:Panel ID="pnlCollapsible_ItemDetails" runat="server" CssClass="collapsible-header hashoo-card-header" style="cursor: pointer; padding: 1rem 1.5rem; background: #f8f9fa; border-bottom: 1px solid #dee2e6;">
                    <h5 class="mb-0" style="font-size: 1.125rem; font-weight: 600; color: #1a1a1a;">
                        <asp:Image ID="pnlCollapsible_ItemDetails_Image1" runat="server" ImageAlign="AbsMiddle" />
                        Item/Article Detail
                
                    </h5>
                </asp:Panel>
<asp:Panel ID="pnlItemDetails" runat="server">
<div class="hashoo-card-body">
<div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
<asp:UpdatePanel ID="udp1233" runat="server"><ContentTemplate>
<asp:GridView ID="gvItemDetail" runat="server" SkinID="WithOutPaging" Width="150%" CssClass="hashoo-table table table-bordered table-hover mb-0" style="white-space: nowrap; min-width: 100%; font-size: 14px;" HeaderStyle-BackColor="#495057" HeaderStyle-ForeColor="White" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" AutoGenerateColumns="false" OnRowDataBound="gvItemDetail_RowDataBound">
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No.">
                                                <ItemTemplate>
                                                    <%#Container.DataItemIndex+1 %>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblSNo" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Item Group">
                                                <FooterTemplate>
                                                    <asp:Label ID="lblItemGroup" runat="server"></asp:Label>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemGroup" runat="server" Text='<%#Eval("Item_Group")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Item ID">
                                                <FooterTemplate>
                                                    <asp:Label ID="lblItemID" runat="server"></asp:Label>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Item/Article Name">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemName" runat="server" Text='<%#Eval("Item_Name")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblItemName" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Opening Quantity">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblOpeningBalance" runat="server" Text='<%#Eval("Opening_Balance")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblOpeningBalance" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issued Quantity">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblIssuedQuantity" runat="server" Text='<%#Eval(String.Format("{0:0.##}","Issued_Qty"))%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblIssuedQuantity" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Unconsumed Quantity">
                                                <ItemTemplate>
                                                    <asp:TextBox CssClass="hashoo-form-control" ID="txtUnconsumedQuantity" runat="server" Text='<%# Eval(String.Format("{0:0.##}","Unconsumed_Qty")) %>' style="min-width: 100px;" SkinID="text-small"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="rfvItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="True"
                                                        ControlToValidate="txtUnconsumedQuantity" CssClass="error"
                                                        ErrorMessage="Unconsumed Quantity is required!">*</asp:RequiredFieldValidator>
                                                    <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtUnconsumedQuantity"
                                                        FilterType="Custom" ValidChars=".0123456789" />
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="UoM">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblUoM" runat="server" Text='<%#Eval("UoM")%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblUoM" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Unit Price">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblUnitPrice" runat="server" Text='<%#Eval(String.Format("{0:0.##}","Unit_Price"))%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblUnitPrice" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Total Price">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblTotalPrice" runat="server" Text='<%#Eval(String.Format("{0:0.##}","Total_Price"))%>'></asp:Label>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Label ID="lblTotalPrice" runat="server"></asp:Label>
                                                </FooterTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
</ContentTemplate></asp:UpdatePanel>
</div>
<div class="d-flex justify-content-end align-items-center gap-3 mt-3"><label class="hashoo-form-label mb-0">Grand Total</label><div style="width: 180px;"><asp:TextBox CssClass="hashoo-form-control" ID="txtGrandTotal" runat="server" Width="150px" ReadOnly="true" >
                                    </asp:TextBox></div></div>
<div class="text-center mt-4"><asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                    <ContentTemplate>
                                        <asp:Button ID="btnAddItems" runat="server" OnClick="btnAddItems_Click" Visible="false" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="Calculate Price"></asp:Button>
                                        <asp:Button ID="btnSave" Width="100px" AccessKey="S" Visible="false" runat="server" OnClick="btnSave_Click" ValidationGroup="Save" CssClass="hashoo-btn hashoo-btn-primary" Text="    Save    "></asp:Button>
                                    </ContentTemplate>
                                </asp:UpdatePanel></div>
</div>
</asp:Panel>
</div></div></div>
</ContentTemplate>
</asp:UpdatePanel>
</div></div>
</asp:Content>
