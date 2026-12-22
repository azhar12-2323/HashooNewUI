<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="PurchaseRegisterReport.aspx.cs" Inherits="Procurement_Reports_PurchaseRegisterReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .col-md-12 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label { display: block !important; margin: 0 0 6px 0 !important; font-size: 13px !important; font-weight: 600 !important; color: #212529 !important; }
        .prr-page .form-control { display: block !important; width: 100% !important; max-width: 100% !important; height: 32px !important; padding: 4px 10px !important; font-size: 12px !important; border: 1px solid #ced4da !important; border-radius: 3px !important; box-sizing: border-box !important; background: #fff !important; }
        html body form .prr-page table.prr-date-table, .prr-page table.prr-date-table { width: 100% !important; max-width: 100% !important; border-collapse: collapse !important; border: 0 !important; table-layout: fixed !important; display: table !important; margin: 0 !important; }
        html body form .prr-page table.prr-date-table tr, .prr-page table.prr-date-table tr { display: table-row !important; }
        html body form .prr-page table.prr-date-table td, .prr-page table.prr-date-table td { display: table-cell !important; vertical-align: middle !important; border: 0 !important; padding: 0 !important; background: transparent !important; }
        .prr-page table.prr-date-table td.prr-date-input { width: auto !important; }
        .prr-page table.prr-date-table td.prr-date-icon { width: 28px !important; padding-left: 6px !important; white-space: nowrap !important; }
        html body form .prr-page table.prr-date-table input { width: 100% !important; max-width: 100% !important; min-width: 0 !important; display: block !important; margin: 0 !important; box-sizing: border-box !important; }
        html body form .prr-page table.prr-date-table img, .prr-page table.prr-date-table img { width: 22px !important; height: 22px !important; cursor: pointer !important; display: inline-block !important; vertical-align: middle !important; margin: 0 !important; float: none !important; position: static !important; }
        .prr-actions { display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap; }
        .prr-page .prr-actions input[type="image"] { display: inline-block !important; vertical-align: middle !important; margin: 0 !important; }
        .prr-pager { display: flex; justify-content: center; align-items: center; flex-wrap: wrap; gap: 8px; margin-top: 16px; margin-bottom: 40px; }
        .prr-page .text-center { text-align: center !important; }
        .prr-page .hashoo-table-wrapper { width: 100%; overflow-x: auto; }
        .prr-page .hashoo-table-wrapper .table th, .prr-page .hashoo-table-wrapper .table td { white-space: nowrap; font-size: 12px; vertical-align: middle; }
        .prr-page .error { color: #dc3545; font-size: 12px; }
        @media (max-width: 992px) { .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; } }
        @media (max-width: 576px) { .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; } }
    </style>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-main-content prr-page">
                <div class="hashoo-container">

                    <div class="hashoo-page-header">
                        <h4 class="hashoo-page-title">Purchase Register Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate Purchase Register Report</p>
                    </div>

                    <asp:Label ID="LblError" runat="server" CssClass="error no-hashoo-style" Style="color: Red;"></asp:Label>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-primary" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                                <i class="fa fa-filter"></i> Filter Criteria
                            </h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceFromDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" CssClass="error" ErrorMessage="From Date is required." ControlToValidate="txtFromDate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date</label>
                                        <table class="prr-date-table no-hashoo-style" cellpadding="0" cellspacing="0" border="0">
                                            <tr>
                                                <td class="prr-date-input">
                                                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control no-hashoo-style" MaxLength="10" EnableTheming="false" placeholder="dd/MM/yyyy"></asp:TextBox>
                                                </td>
                                                <td class="prr-date-icon">
                                                    <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" AlternateText="Calendar" />
                                                </td>
                                            </tr>
                                        </table>
                                        <ajaxToolkit:CalendarExtender ID="ceToDate" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" CssClass="error" ErrorMessage=" To Date is required." ControlToValidate="txtToDate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Supplier</label>
                                        <asp:TextBox ID="txtSupplier" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSupplier" runat="server" ServiceMethod="GetSupplierList"
                                            TargetControlID="txtSupplier" CompletionListElementID="Div5" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSupplierID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div5"></div>
                                        <asp:HiddenField ID="hdnSupplier" runat="server" />
                                    </div>
                                </div>
                            </div>
                            <%-- Legacy fields kept for control-tree parity with original aspx (active UI uses ddlStore/ddlProperty) --%>
                            <div style="display:none;">
                                <asp:TextBox ID="txtStore" runat="server"></asp:TextBox>
                                <div id="Div6"></div>
                                <asp:HiddenField ID="hdnStore" runat="server" />
                                <asp:TextBox ID="txtProperty" runat="server"></asp:TextBox>
                                <div id="Div7"></div>
                                <asp:HiddenField ID="hdnProperty" runat="server" />
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Store</label>
                                        <asp:DropDownList ID="ddlStore" runat="server" CssClass="form-control" EnableTheming="false" OnSelectedIndexChanged="ddlStore_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" EnableTheming="false" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-12 text-center">
                                    <div class="prr-actions">
                                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" OnClick="btnSearch_Click" />
                                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80px" Height="23px" ToolTip="Excel" OnClick="btnExcel_Click" Style="display: inline-block; vertical-align: middle;" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                        <div class="card-header bg-info" style="padding: 10px 15px;">
                            <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;">
                                <i class="fa fa-list"></i> Report List
                            </h2>
                        </div>
                        <div class="card-body" style="padding: 20px;">
                            <div class="hashoo-table-wrapper table-responsive">
                                <asp:GridView ID="gvReport" runat="server" Width="250%" EmptyDataText="No Data Found!" ShowFooter="False" AutoGenerateColumns="False" GridLines="None" EnableTheming="false" CssClass="table table-striped table-bordered table-hover">
                                    <Columns>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier Name"></asp:BoundField>
                                        <asp:BoundField DataField="Store" HeaderText="Store"></asp:BoundField>
                                        <asp:BoundField DataField="Delivery Note" HeaderText="Delivery Note"></asp:BoundField>
                                        <asp:BoundField DataField="Delivery_Date" HeaderText="Delivery Date"></asp:BoundField>
                                        <asp:BoundField DataField="Order Date" HeaderText="Order Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Article No" HeaderText="Article No"></asp:BoundField>
                                        <asp:BoundField DataField="Article" HeaderText="Article"></asp:BoundField>
                                        <asp:BoundField DataField="Unit" HeaderText="Unit"></asp:BoundField>
                                        <asp:BoundField DataField="QTY" HeaderText="QTY"></asp:BoundField>
                                        <asp:BoundField DataField="Price" HeaderText="Price"></asp:BoundField>
                                        <asp:BoundField DataField="Total Price" HeaderText="Total Price"></asp:BoundField>
                                        <asp:BoundField DataField="Order No" HeaderText="Order No."></asp:BoundField>
                                        <asp:BoundField DataField="Request No" HeaderText="Request No."></asp:BoundField>
                                        <asp:BoundField DataField="User" HeaderText="User"></asp:BoundField>
                                        <asp:BoundField DataField="Last Purchase Price" HeaderText="Last Purchase Price" Visible="false"></asp:BoundField>
                                        <asp:BoundField DataField="Last Receiving Date" HeaderText="Last Receiving Date" Visible="false"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" />
                                </asp:GridView>
                            </div>
                            <div class="prr-pager">
                                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" EnableTheming="false" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                <asp:Label ID="lblPageText1" runat="server" Visible="False"> Page </asp:Label>
                                <asp:Label ID="lblCurrentPage" runat="server" Visible="False"></asp:Label>
                                <asp:Label ID="lblPageText2" runat="server" Visible="False"> of </asp:Label>
                                <asp:Label ID="lbltotalPages" runat="server" Visible="False"></asp:Label>
                            </div>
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
        function SelectedSupplierID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSupplier.ClientID%>").val(name[1].trim())
            $("#<%=hdnSupplier.ClientID%>").val(name[0].trim())
        }

        function fixPrrDateLayout() {
            var tables = document.querySelectorAll('.prr-date-table');
            for (var i = 0; i < tables.length; i++) {
                var t = tables[i];
                t.style.setProperty('display', 'table', 'important');
                t.style.setProperty('width', '100%', 'important');
                t.style.setProperty('border-collapse', 'collapse', 'important');
                t.style.setProperty('table-layout', 'fixed', 'important');
                var cells = t.getElementsByTagName('td');
                for (var c = 0; c < cells.length; c++) {
                    cells[c].style.setProperty('display', 'table-cell', 'important');
                    cells[c].style.setProperty('vertical-align', 'middle', 'important');
                }
                if (cells.length > 1) {
                    cells[1].style.setProperty('width', '28px', 'important');
                    cells[1].style.setProperty('padding-left', '6px', 'important');
                }
                var inputs = t.getElementsByTagName('input');
                for (var n = 0; n < inputs.length; n++) {
                    inputs[n].classList.add('no-hashoo-style');
                    inputs[n].classList.remove('hashoo-form-control');
                    inputs[n].style.setProperty('width', '100%', 'important');
                    inputs[n].style.setProperty('display', 'block', 'important');
                    inputs[n].style.setProperty('box-sizing', 'border-box', 'important');
                }
                var imgs = t.getElementsByTagName('img');
                for (var m = 0; m < imgs.length; m++) {
                    imgs[m].style.setProperty('display', 'inline-block', 'important');
                    imgs[m].style.setProperty('width', '22px', 'important');
                    imgs[m].style.setProperty('height', '22px', 'important');
                    imgs[m].style.setProperty('cursor', 'pointer', 'important');
                }
            }
        }
        if (window.addEventListener) {
            window.addEventListener('load', fixPrrDateLayout);
            document.addEventListener('DOMContentLoaded', fixPrrDateLayout);
        }
        if (typeof (Sys) !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(fixPrrDateLayout);
        }
        setTimeout(fixPrrDateLayout, 0);
        setTimeout(fixPrrDateLayout, 300);
    </script>
</asp:Content>
