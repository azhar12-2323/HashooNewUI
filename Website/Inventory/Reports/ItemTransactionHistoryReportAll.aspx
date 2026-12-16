<%@ Page Language="VB" AutoEventWireup="false" CodeFile="ItemTransactionHistoryReportAll.aspx.vb" Inherits="WebInventory_ItemHistoryReportAll" MasterPageFile="~/MasterPage.master" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<style type="text/css">
.ith-report .pr-filters { display:flex; flex-wrap:wrap; }
.ith-report .form-group { margin-bottom:18px; }
.ith-report .form-group label { display:block; font-size:16px; font-weight:600; margin-bottom:8px; color:#212529; }
.ith-report .form-control { width:100%; box-sizing:border-box; }
.ith-report .pr-date { display:flex; align-items:center; gap:8px; }
.ith-report .pr-date input { flex:1; min-width:0; }
.ith-report .pr-date img { cursor:pointer; }
.ith-report .pr-actions { padding-top:12px; }
.ith-report .pr-actions input[type=image] { vertical-align:middle; }
.ith-report .pr-grid { overflow:auto; max-height:600px; width:100%; }
.ith-report .pr-grid table { white-space:nowrap; min-width:100%; }
.ith-report .pr-grid th { background:#495057; color:white; }
.ith-report .pr-grid th a { color:inherit; }
@media(max-width:767px) { .ith-report .pr-filters > div { width:100%; flex:0 0 100%; max-width:100%; } }
.ith-report .pr-filters > div { min-width:0; }
.ith-report .pr-date input { width:100% !important; height:34px; }
</style>

    <script type="text/javascript" language="javascript">
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(EndRequestHandler);
        function EndRequestHandler(sender, args) {
            if (args.get_error() != undefined) {
                args.set_errorHandled(true);
            }
        }
    </script>

    <asp:UpdatePanel ID="updtItemTransactionHistory" runat="server">
        <ContentTemplate>
<div class="hashoo-main-content ith-report"><div class="hashoo-container">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Item Transaction History Report</h4><p class="hashoo-page-subtitle">Search and generate Item Transaction History Report</p></div>
<div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
<div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
<div class="card-body" style="padding:20px;">
<div class="mb-3"><asp:Label ID="lblerror" runat="server" CssClass="Error" ForeColor="Red"></asp:Label></div><div class="row pr-filters">
<div class="col-md-4"><div class="form-group"><label>Property <span class="error">*  </span></label>
<asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Transaction</label>
<asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlTransaction" runat="server" AutoPostBack="True" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>From Date <span class="error">*</span></label>
<asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                            <ContentTemplate>
                                <div class="pr-date"><asp:TextBox ID="txtFromDate" runat="server" SkinID="small-textbox" ValidationGroup="ItemTransHistory" MaxLength="10" CssClass="form-control"></asp:TextBox>
                                <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                <ajaxToolkit:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server"
                                    TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate">
                                </ajaxToolkit:CalendarExtender>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" CssClass="error" ValidationGroup="ItemTransHistory"
                                    ErrorMessage="From date is required as dd/mm/yyyy!" Display="Dynamic" ControlToValidate="txtFromDate"
                                    EnableClientScript="False" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="rfvReceiveDate" runat="server" CssClass="error" ErrorMessage="From Date is required!" ValidationGroup="ItemTransHistory"
                                    SetFocusOnError="true" Display="Dynamic" ControlToValidate="txtFromDate">*</asp:RequiredFieldValidator>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Trans Type</label>
<asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlFormID" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Group</label>
<asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="form-control" ID="ddlRootCategoryID" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>To Date <span class="error">*</span></label>
<asp:UpdatePanel ID="Ajaxpanel13" runat="server">
                            <ContentTemplate>
                                <div class="pr-date"><asp:TextBox ID="txtToDate" runat="server" SkinID="small-textbox" ValidationGroup="ItemTransHistory" MaxLength="10" CssClass="form-control"></asp:TextBox>
                                <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                <ajaxToolkit:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server"
                                    TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate">
                                </ajaxToolkit:CalendarExtender>
                                <asp:RegularExpressionValidator ID="revReceiveDate" runat="server" CssClass="error" ValidationGroup="ItemTransHistory"
                                    ErrorMessage="To date is required as dd/mm/yyyy!" Display="Dynamic" ControlToValidate="txtToDate"
                                    EnableClientScript="False" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" CssClass="error" ErrorMessage="To Date is required!"
                                    ValidationGroup="ItemTransHistory" SetFocusOnError="true" Display="Dynamic" ControlToValidate="txtToDate">*</asp:RequiredFieldValidator>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<%--     <td class="tdRight">
                        Particular
                    </td>
                    <td class="tdLeft">
                        <table width="80px">
                            <tr>
                                <td>
                                     <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                     <ContentTemplate>
                                    <asp:DropDownList ID="ddlOriginType" runat="server" AutoPostBack="True">
                                    </asp:DropDownList>
                                       </ContentTemplate>
                                     </asp:UpdatePanel>
                                </td>
                                <td>
                                     <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                    <ContentTemplate>
                                    <asp:DropDownList ID="ddlOriginID" runat="server" AutoPostBack="True">
                                    </asp:DropDownList>
                                       </ContentTemplate>
                                     </asp:UpdatePanel>
                                </td>
                            </tr>
                        </table>
                    </td>
                   
                    <td class="tdRight">
                        PHF ID
                    </td>
                    <td class="tdLeft">
                      <asp:UpdatePanel ID="Ajaxpanel4" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtPHFRef" runat="server" ></asp:TextBox>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                    --%>
<div class="col-md-4"><div class="form-group"><label>Item / Article Name<span class="error">*</span></label>
<asp:UpdatePanel ID="UpdatePanel31" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtItem" runat="server" ValidationGroup="ItemTransHistory" CssClass="form-control"></asp:TextBox>
                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                    TargetControlID="txtItem" CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0"
                                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                    CompletionSetCount="30" UseContextKey="True">
                                </asp:AutoCompleteExtender>
                                <asp:RequiredFieldValidator ID="rfvPHFRef" runat="server" CssClass="error" ErrorMessage="Item/Article Name is required." ValidationGroup="ItemTransHistory"
                                    ControlToValidate="txtItem" SetFocusOnError="true"></asp:RequiredFieldValidator>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        <div id="AutoCompleteMyElement">
                        </div>
                        <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
</div></div>
<div class="col-md-4"><div class="form-group"><label>Serial No.</label>
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtSerialNo" runat="server" MaxLength="30" CssClass="form-control"></asp:TextBox>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Store</label>
<asp:UpdatePanel ID="Ajaxpanel23" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label>Segment</label>
<asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlSegment" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div>
<div class="col-md-4"><div class="form-group"><label><asp:Literal ID="litUnIssueItem" runat="server" Visible="false" Text="Un Issue Item"></asp:Literal></label>
<asp:UpdatePanel ID="UpdatePanel3" runat="server">
                            <ContentTemplate>
                                <asp:CheckBox ID="chkUnIssueItem" Visible="false" runat="server" />
                            </ContentTemplate>
                        </asp:UpdatePanel>
</div></div></div><div class="pr-actions text-center" style="display:flex;justify-content:center;align-items:center;flex-wrap:wrap;">
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:Button ID="btnView" AccessKey="S" runat="server" Text="View" CssClass="btn btn-primary" ValidationGroup="ItemTransHistory"></asp:Button>
                            </ContentTemplate>

                        </asp:UpdatePanel>
<asp:ImageButton runat="server" ID="ibtnExport" CausesValidation="false"
                                OnClick="ibtnExport_Click" ToolTip="Export to Excel" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" AccessKey="E" />
<%--                        <asp:ImageButton ID="btnPDF" runat="server" CausesValidation="false"  OnClick="btnPDF_Click" ImageUrl="~/App_Themes/Main/img/pdf.png"  Style="width: 26px; height: 26px;" ToolTip="PDF"  />
                        --%></div></div></div>
<div class="card" style="margin-bottom:20px;border:1px solid #ddd;"><div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Item Transaction History List</h2></div><div class="card-body" style="padding:20px;">
            <div class="table-responsive pr-grid">

                <asp:GridView ID="GridView1" CssClass="table table-striped table-bordered table-hover" EmptyDataText="No Data Found!" Width="125%" runat="server" ShowFooter="true" SkinID="WithOutPaging">
                    <Columns>


                        <%-- <asp:TemplateField HeaderText="Iss Trans ID" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>
                              
                                <a href="../transactions/issue.aspx?TransactionID=<%#Container.DataItem(1)%>&FormID=<%#Container.DataItem(3)%>"
                                    target="_blank">
                                    <!-- <%#Container.DataItem(1)%> 1 is Column Index of Issue Trans, due to problem in Design Mode, if use Column Name-->
                                    <%# Container.DataItem(1) %>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                        <asp:TemplateField HeaderText="Receipt ID" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>
                                <a href="../transactions/receipt.aspx?OperationMode=Edit&TransactionID=<%#Container.DataItem(0)%>&FormID=<%#Container.DataItem(3)%>"
                                    target="_blank">
                                    <!-- <%#Container.DataItem(0)%> 0 is Column Index of Receipt Trans, due to problem in Design Mode, if use Column Name-->
                                    <%# Container.DataItem(0) %>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Issue ID" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>

                                <a href="../transactions/issue.aspx?OperationMode=Edit&TransactionID=<%#Container.DataItem(1)%>&FormID=<%#Container.DataItem(3)%>"
                                    target="_blank">
                                    <!-- <%#Container.DataItem(1)%> 1 is Column Index of Issue Trans, due to problem in Design Mode, if use Column Name-->
                                    <%# Container.DataItem(1) %>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField ReadOnly="True" DataField="Branch_Name" HeaderText="Property" HtmlEncode="false" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />

                        <asp:BoundField ReadOnly="True" DataField="Date" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" HtmlEncode="false" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:BoundField ReadOnly="True" DataField="Document" HeaderText="Trans Name" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:BoundField ReadOnly="True" DataField="ID" HeaderText="Origin" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:BoundField ReadOnly="True" DataField="Segment" HeaderText="Segment" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:BoundField ReadOnly="True" DataField="Meal_Type" HeaderText="Meal Type" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <%--  <asp:BoundField ReadOnly="True" DataField="From_Site_Name" HeaderText="Site" ItemStyle-Wrap="false"  HeaderStyle-Wrap="false" />--%>
                        <asp:BoundField ReadOnly="True" DataField="Item_Name" HeaderText="Item / Article Name" ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:BoundField ReadOnly="True" DataField="Serial_No" HeaderText="Serial No." ItemStyle-Wrap="false"
                            HeaderStyle-Wrap="false" />
                        <asp:TemplateField HeaderText="Rec Qty / Store Return Qty" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>
                                <%# String.Format("{0:0.##}", Container.DataItem("Rec_Quantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:0.##}", ViewState("RecQtyTotal"))%>
                            </FooterTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Iss Qty / Purchase Return Qty" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>
                                <%# String.Format("{0:0.##}", Container.DataItem("Iss_Quantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:0.##}", ViewState("IssQtyTotal"))%>
                            </FooterTemplate>
                        </asp:TemplateField>
                        <asp:BoundField ReadOnly="True" DataField="Unit_Price" HeaderText="Unit Price" HtmlEncode="False"
                            DataFormatString="{0:N2}" ItemStyle-Wrap="false" HeaderStyle-Wrap="false" />

                        <asp:TemplateField HeaderText="Total" ItemStyle-Wrap="false" HeaderStyle-Wrap="false">
                            <ItemTemplate>
                                <%# String.Format("{0:N2}", Container.DataItem("Total_Price"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState("sumTotalPrice"))%>
                            </FooterTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>
            <div style="margin-top:20px;" align="center">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary btn-sm" CommandName="First"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary btn-sm" CommandName="Previous"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary btn-sm" CommandName="Next"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary btn-sm" CommandName="Last"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Label ID="lblPageText1" runat="server" CssClass="label" Font-Size="X-Small"
                    Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Font-Size="X-Small"
                    Visible="False" BackColor="Transparent"></asp:Label>
                &nbsp;<asp:Label ID="lblPageText2" runat="server" CssClass="label" Font-Size="X-Small"
                    Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Font-Size="X-Small"
                    Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
            </div>


            </div></div></div></div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ibtnExport" />
            <%--           <asp:PostBackTrigger ControlID="btnPDF"  />
            --%>
        </Triggers>
    </asp:UpdatePanel>



</asp:Content>
