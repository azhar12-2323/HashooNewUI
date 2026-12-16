<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" CodeFile="ItemCurrentBalanceStatusReportAllNew.aspx.vb" Inherits="ItemCurrentBalanceStatusReportAllNew" %>


<asp:Content ID="Content5" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript" language="javascript">
        function SummaryChecked() {
            var chkSummaryOnly = document.getElementById('<%=chkSummaryOnly.ClientID%>');

        }
        function SerialNoChecked() {
            var chkShowSerialNo = document.getElementById('<%=chkShowSerialNo.ClientID%>');

        }
    </script>
    <style type="text/css">
        .auto-style1 {
            width: 288px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <style type="text/css">
        .stock-hand-report .form-group { margin-bottom: 18px; }
        .stock-hand-report .form-group label { display: block; font-weight: 600; margin-bottom: 8px; }
        .stock-hand-report .form-control { box-sizing: border-box; max-width: 100%; width: 100% !important; }
        .stock-hand-report .input-group .form-control { width: 100% !important; }
        .stock-hand-report .stock-report-options > span { margin-right: 22px; display: inline-block; }
        .stock-hand-report .stock-report-options label { margin-left: 5px; }
    </style>
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <div class="hashoo-main-content">
        <div class="hashoo-container stock-hand-report">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Stock in Hand Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Stock in Hand Report</p>
            </div>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                <div class="card-header bg-primary" style="padding: 10px 15px;">
                    <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                </div>
                <div class="card-body" style="padding: 20px;">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Property <span class="error">*  </span></label>
<asp:UpdatePanel ID="upd_pnlProperty" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Group/Category</label>
<asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlRootCategoryID" runat="server" CssClass="form-control">
                            <%--<asp:ListItem Text="< None >" Value="0"></asp:ListItem>--%>
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4" style="display: none;">
                            <div class="form-group">
                                <label>Status</label>
<asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control"></asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4" style="display: none;">
                            <div class="form-group">
                                <label>Nature</label>
<asp:UpdatePanel ID="Ajaxpanel4" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlNature" runat="server" CssClass="form-control"></asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Store</label>
<asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control"></asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
<%--<td class="tdRight">Date</td>
            <td class="tdLeft">
                <asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                    <ContentTemplate>
                        <asp:TextBox ID="txtBalanceDate" runat="server" SkinID="small-textbox" MaxLength="10"></asp:TextBox>
                        <asp:Image ID="imgBalanceDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                        <ajaxToolkit:CalendarExtender ID="ceDate" CssClass="MyCalendar" runat="server" TargetControlID="txtBalanceDate" Format="dd/MM/yyyy" PopupButtonID="imgBalanceDate"></ajaxToolkit:CalendarExtender>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </td>--%>
<%--								<td class="tdCenter">Rec. Trans
					              <asp:UpdatePanel ID="Ajaxpanel6" runat="server">		    
								      <asp:TextBox ID="txtTransactionID" runat="server" CssClass="textBoxRight" Width="102px"></asp:TextBox>
									</asp:UpdatePanel> 
								</td>
            --%>
<%--<td class="tdRight">Item</td>
            <td class="tdLeft" valign="middle">
                <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                    <ContentTemplate>
                        <asp:TextBox ID="txtItem" runat="server"></asp:TextBox>

                        <asp:AutoCompleteExtender ID="acetxtitem" TargetControlID="txtItem" ServiceMethod="GetItemList"
                            CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="True"
                            MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionSetCount="30"
                            CompletionListCssClass="CompletionListCssClass"
                            runat="server" UseContextKey="True" />

                        </asp:AutoCompleteExtender>
                    </ContentTemplate>
                </asp:UpdatePanel>
                <div id="AutoCompleteMyElement"></div>
                <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
            </td>--%>
<%--<td class="tdRight">Category</td>
            <td class="tdLeft" colspan="0" valign="middle">
                <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlRootCategoryID" runat="server">
                            <asp:ListItem Text="< None >" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </td>--%>
<%-- <td class="tdRight">Priority</td>
								<td class="tdleft">
                                    <asp:UpdatePanel ID="UpdatePanel4" runat="server"><ContentTemplate>
                                        <asp:dropdownlist id="ddlPriority" runat="server" CssClass="select" >
                                        </asp:dropdownlist>
                                    </ContentTemplate></asp:UpdatePanel>
                                </td>--%>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Unit Price</label>
<asp:UpdatePanel ID="UpdatePanel23650" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlUnitPriceExpression" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value=""></asp:ListItem>
                            <asp:ListItem Text="=" Value="="></asp:ListItem>
                            <asp:ListItem Text=">" Value=">"></asp:ListItem>
                            <asp:ListItem Text="<" Value="<"></asp:ListItem>
                            <asp:ListItem Text=">=" Value=">="></asp:ListItem>
                            <asp:ListItem Text="<=" Value="<="></asp:ListItem>
                            <asp:ListItem Text="<>" Value="<>"></asp:ListItem>
                        </asp:DropDownList>

                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Date</label>
<asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                    <ContentTemplate>
                        <div class="input-group"><asp:TextBox ID="txtBalanceDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="form-control"></asp:TextBox><span class="input-group-addon"><asp:Image ID="imgBalanceDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" /></span></div>
                        <ajaxToolkit:CalendarExtender ID="ceDate" CssClass="MyCalendar" runat="server" TargetControlID="txtBalanceDate" Format="dd/MM/yyyy" PopupButtonID="imgBalanceDate"></ajaxToolkit:CalendarExtender>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>View Articles</label>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlStoreItems" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Stock" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Non-Stock" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Unit Price Amount</label>
<asp:TextBox ID="txtUnitPrice" SkinID="small-textboxNumeric" runat="server" Style="margin: 3px 0;" CssClass="form-control"></asp:TextBox>
                <asp:FilteredTextBoxExtender ID="fteAdd_Quantity" runat="server" TargetControlID="txtUnitPrice"
                    FilterType="Custom" ValidChars=".0123456789" />
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Expenditure Type</label>
<asp:UpdatePanel ID="UpdatePanel3" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlExpType" runat="server" CssClass="form-control"></asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Item/Article</label>
<asp:UpdatePanel ID="UpdatePanel31" runat="server">
                    <ContentTemplate>
                        <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:AutoCompleteExtender ID="acetxtitem" TargetControlID="txtItem" ServiceMethod="GetItemList"
                            CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="True"
                            MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionSetCount="30"
                            CompletionListCssClass="CompletionListCssClass"
                            runat="server" UseContextKey="True">
                        </asp:AutoCompleteExtender>
                    </ContentTemplate>
                </asp:UpdatePanel>
                <div id="AutoCompleteMyElement"></div>
                <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12" style="padding-top: 12px; padding-bottom: 16px;">
                            <div class="stock-report-options">
<asp:CheckBox ID="chkSummaryOnly" runat="server" Text="Show Summary Only"
                    onClick="SummaryChecked();" Visible="False" />
                <asp:CheckBox ID="chkShowSerialNo" runat="server" Text="Show Serial No." onClick="SerialNoChecked();" />
                <asp:CheckBox ID="chkNonZeroQuantity" Checked="true" runat="server" Text="Show Non-Zero Balance Only" />
<%--                                                <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" ImageUrl="../../Images/excel-logo.jpg"
                                                    Height="21px" Width="21px" AccessKey="E" Visible="false" />
                --%>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 text-center">
<asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                    <ContentTemplate>
                        <asp:Button ID="btnView" AccessKey="V" runat="server" Visible="false" Text="View" CssClass="btn btn-primary" target="_blank" />&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnPrintView" AccessKey="V" runat="server" Text="View" CssClass="btn btn-primary" target="_blank" />&nbsp;&nbsp;&nbsp;
                    </ContentTemplate>
                </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>
            <div class="table-responsive" style="width: 100%; overflow-x: auto;">
<asp:UpdatePanel ID="Ajaxpanel8" runat="server">
                <ContentTemplate>
                </ContentTemplate>
            </asp:UpdatePanel>
            </div>
        </div>
    </div>
<script type="text/javascript">
    function IAmSelected(source, eventArgs) {
        source._element.value = source._element.value.substring(source._element.value.indexOf('|', 0) + 2);
    }
             </script>
<%--</div>--%>
<%--<tr>
                 <td align="center">
                    <asp:UpdatePanel ID="Ajaxpanel9" runat="server"><ContentTemplate>
                   Total Quantity: <asp:Label ID="lblTotalQuantity" CssClass="label" runat="server" ></asp:Label>
                  </ContentTemplate> </asp:UpdatePanel> 
                 </td>
               </tr>--%>
</asp:Content>


