<%@ Page Language="vb" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" Inherits="WebInventory_FinancialYearBalanceReport" CodeFile="FinancialYearBalanceReport.aspx.vb" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .financial-balance-report .filter-label { display: block; font-size: 16px; font-weight: bold; color: #343a40; margin-bottom: 10px; }
        .financial-balance-report .form-group { margin-bottom: 18px; }
        .financial-balance-report .form-control { width: 100%; min-height: 34px; box-sizing: border-box; }
        .financial-balance-report .date-field { display: flex; align-items: center; gap: 8px; }
        .financial-balance-report .date-field .form-control { flex: 1; min-width: 0; width: auto; }
        .financial-balance-report .date-field img { width: 20px; height: 20px; cursor: pointer; flex-shrink: 0; }
        .financial-balance-report .report-actions { display: flex; justify-content: center; align-items: center; gap: 15px; margin-top: 12px; }
        .financial-balance-report .report-grid { overflow: auto; max-height: 600px; width: 100%; }
        .financial-balance-report .report-grid table { min-width: 100%; margin-bottom: 0; }
        .financial-balance-report .report-grid th { background-color: #495057; color: #fff; font-size: 13px; font-weight: bold; }
        .financial-balance-report .report-grid th a { color: #fff; }
        .financial-balance-report .report-grid td { padding: 8px; }
    </style>
    <div class="hashoo-main-content financial-balance-report">
        <div class="hashoo-container">
            <asp:UpdatePanel ID="updtFinancialBalanceReport" runat="server">
                <ContentTemplate>
                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Financial Year Balance Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Financial Year Balance Report</p>
                    </div>
                    <asp:Label ID="lblerror" runat="server" CssClass="error"></asp:Label>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="filter-label">Property <span class="error">*  </span></label>
                                        <asp:UpdatePanel ID="upd_pnlProperty" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="filter-label">Financial Year Start Date</label>
                                        <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                            <ContentTemplate>
                                                <div class="date-field">
                                                    <asp:TextBox ID="txtStartDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="form-control"></asp:TextBox>
                                                    <asp:Image ID="imgStartDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                </div>
                                                <ajaxToolkit:CalendarExtender ID="ceStartDate" CssClass="MyCalendar" runat="server" TargetControlID="txtStartDate" Format="dd/MM/yyyy" PopupButtonID="imgStartDate"></ajaxToolkit:CalendarExtender>

                                                <asp:RegularExpressionValidator ID="revStartDate" runat="server" CssClass="error" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$"
                                                    EnableClientScript="False" ControlToValidate="txtStartDate" ErrorMessage="Start date is required as dd/mm/yyyy"></asp:RegularExpressionValidator>
                                                <%--<asp:RequiredFieldValidator ID="rfvStartDate" runat="server" CssClass="error" EnableClientScript="False" ControlToValidate="txtStartDate"
                                    ErrorMessage="Start Date is required.">*</asp:RequiredFieldValidator>--%>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="filter-label">Category</label>
                                        <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList CssClass="form-control" ID="ddlRootCategoryID" runat="server">
                                                </asp:DropDownList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="filter-label">Item/Article Name</label>
                                        <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>
                                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                    ServiceMethod="GetItemList" TargetControlID="txtItem"
                                                    CompletionListElementID="AutoCompleteMyElement"
                                                    CompletionInterval="0" EnableCaching="True"
                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                    CompletionListCssClass="CompletionListCssClass" CompletionListItemCssClass="CompletionListItemCssClass"
                                                    CompletionSetCount="30"
                                                    UseContextKey="True">
                                                </asp:AutoCompleteExtender>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <div id="AutoCompleteMyElement"></div>
                                        <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                                    </div>
                                </div>
                            </div>
                            <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                <ContentTemplate>
                                    <asp:ValidationSummary ID="vsBalance" runat="server" ShowSummary="false" Width="473px" CssClass="error" ShowMessageBox="True"></asp:ValidationSummary>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <div class="report-actions">
                                <asp:Button ID="btnSubmit" AccessKey="S" runat="server" Text="View" CssClass="btn btn-primary"></asp:Button>
                                <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel"
                                    ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80" Height="23" AccessKey="E" Style="display: inline;" />
                            </div>
                        </div>
                    </div>
                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-list"></i> Financial Year Balance List</h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="table-responsive report-grid">
                                <asp:GridView ID="GridView1" EmptyDataText="No Data Found!" SkinID="WithOutPaging" AutoGenerateColumns="false" runat="server" OnSorting="GridView1_Sorting" AllowPaging="False" AllowSorting="true" ShowFooter="true" CssClass="table table-striped table-bordered table-hover">
                                    <HeaderStyle BackColor="#495057" ForeColor="White" Font-Bold="true" Font-Size="13px" />
                                    <Columns>
                                        <asp:BoundField ReadOnly="True" DataField="Branch_Name" HeaderText="Property" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField ReadOnly="True" DataField="Item_Id" HeaderText="Article ID" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField ReadOnly="True" DataField="Name" HeaderText="Item/Article Name" HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />
                                        <asp:BoundField ReadOnly="True" DataField="Serial_No" HeaderText="Serial No." HeaderStyle-Wrap="false" ItemStyle-Wrap="false" />

                                        <asp:TemplateField HeaderText="Quantity" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                                            <ItemTemplate>
                                                <%# String.Format("{0:0.##}", Container.DataItem("Quantity"))%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="UoM" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                                            <ItemTemplate>
                                                <%#Container.DataItem("Measurement_Type")%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Unit Price" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                                            <ItemTemplate>
                                                <%# String.Format("{0:N2}", Container.DataItem("Unit_Price"))%>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <%# "Total: "%>
                                            </FooterTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Total Price" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                                            <ItemTemplate>
                                                <%# String.Format("{0:N2}", Container.DataItem("Total_Price"))%>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <%# String.Format("{0:N2}", ViewState("sumTotalPrice"))%>
                                            </FooterTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField ReadOnly="True" DataField="Warehouse_Name" HeaderText="Store" ItemStyle-Wrap="false" HeaderStyle-Wrap="false" />
                                        <asp:BoundField ReadOnly="True" DataField="Nature" HeaderText="Nature" ItemStyle-Wrap="false" HeaderStyle-Wrap="false" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="ibtnExport" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
    </div>
</asp:Content>