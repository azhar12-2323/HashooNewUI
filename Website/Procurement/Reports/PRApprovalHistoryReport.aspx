<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="PRApprovalHistoryReport.aspx.cs" Inherits="PRApprovalHistoryReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />
    <style type="text/css">
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label { display: block !important; margin: 0 0 6px 0 !important; font-size: 13px !important; font-weight: 600 !important; color: #212529 !important; }
        .prr-page .form-control { display: block !important; width: 100% !important; height: 32px !important; padding: 4px 10px !important; font-size: 12px !important; border: 1px solid #ced4da !important; border-radius: 3px !important; box-sizing: border-box !important; background: #fff !important; }
        html body form .prr-page table.prr-date-table, .prr-page table.prr-date-table { width: 100% !important; border-collapse: collapse !important; border: 0 !important; table-layout: fixed !important; margin: 0 !important; }
        html body form .prr-page table.prr-date-table td, .prr-page table.prr-date-table td { border: 0 !important; padding: 0 !important; vertical-align: middle !important; background: transparent !important; }
        .prr-page table.prr-date-table td.prr-date-icon { width: 28px !important; padding-left: 6px !important; }
        html body form .prr-page table.prr-date-table input { width: 100% !important; display: block !important; box-sizing: border-box !important; }
        html body form .prr-page table.prr-date-table img { width: 22px !important; height: 22px !important; cursor: pointer !important; display: inline-block !important; }
        .prr-actions { display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap; }
        @media (max-width: 992px) { .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; } }
        @media (max-width: 576px) { .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; } }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-main-content prr-page">
                <div class="hashoo-container">
                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Purchase Request Approval History Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Purchase Request Approval History Report</p>
                    </div>

                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>
                    <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                    <asp:HiddenField ID="hdnItems" runat="server" />
                    <asp:HiddenField ID="hdnSentTo" runat="server" />
                    <asp:HiddenField ID="hdnCategory" runat="server" />

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Approved By <span class="error">*</span></label>
                                        <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetEmployeeList"
                                            TargetControlID="txtPreparedBy" CompletionListElementID="Div1" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedEmployeeID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div1"></div>
                                        <asp:RequiredFieldValidator ID="rfvApprovedBy" runat="server" ControlToValidate="txtPreparedBy" CssClass="error" EnableClientScript="True" ErrorMessage="Approved By is Required.">
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date</label>
                                        <table class="prr-date-table no-hashoo-style">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date</label>
                                        <table class="prr-date-table no-hashoo-style">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                        </ajaxToolkit:CalendarExtender>
                                    </div>
                                </div>
                            </div>
                            <div class="text-center" style="margin-top: 10px;">
                                <div class="prr-actions">
                                    <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="hashoo-btn hashoo-btn-primary" />
                                    <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                        Width="90px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card" style="border: 1px solid #ddd;">
                        <div class="card-body" style="padding: 15px; overflow-x: auto;">
                            <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal" EnableTheming="false"
                                CssClass="table table-bordered">
                                <Columns>
                                    <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PR ID">
                                        <ItemTemplate>
                                            <a href='<%# "/Procurement/Transaction/AdministrativeMaterialRequest.aspx?OperationMode=Edit&AMRID="+ DataBinder.Eval(Container.DataItem,"Administrative_Material_Requisition_ID") %>'
                                                onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID")%>);"
                                                target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                    <asp:BoundField DataField="Request_For_Department" HeaderText="Request For Department"></asp:BoundField>
                                    <asp:BoundField DataField="Amount" HeaderText="Total Price" DataFormatString="{0:#,##0.##}"></asp:BoundField>
                                    <asp:BoundField DataField="Status_ID" HeaderText="Approval Status"></asp:BoundField>
                                    <asp:BoundField DataField="Approval_Name" HeaderText="Approved By"></asp:BoundField>
                                    <asp:BoundField DataField="Approval_Date" HeaderText="Approval Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                </Columns>
                                <EmptyDataRowStyle CssClass="emptyrow" />
                                <HeaderStyle CssClass="headerstyle2" />
                                <FooterStyle CssClass="footerstyle"></FooterStyle>
                                <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                            </asp:GridView>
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
        function SelectedEmployeeID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtPreparedBy.ClientID%>").val(name[2].trim())
            $("#<%=hdnPreparedBy.ClientID%>").val(name[2].trim())
        }
    </script>
</asp:Content>
