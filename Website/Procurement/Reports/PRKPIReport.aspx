<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="PRKPIReport.aspx.cs" Inherits="Procurement_Reports_PRKPIReport" %>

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
                        <h4 class="hashoo-page-title">PR KPI Report</h4>
                        <p class="hashoo-page-subtitle">Search and generate PR KPI Report</p>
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
                                        <label>Property</label>
                                        <asp:DropDownList ID="ddlProperty" runat="server" CssClass="form-control" EnableTheming="false">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Catalogue/NonCatalogue</label>
                                        <asp:DropDownList ID="ddlCatNonCat" runat="server" CssClass="form-control" EnableTheming="false">
                                            <asp:ListItem Text="--All--" Value="-1"></asp:ListItem>
                                            <asp:ListItem Text="Catalogue" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="Non-Catalogue" Value="0"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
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
                            </div>
                            <div class="row">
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
                            </div>
                            <div class="row">
                                <div class="col-md-12 text-center">
                                    <div class="prr-actions">
                                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" OnClick="btnSearch_Click" runat="server" Text="View" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" />
                                        <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80px" Height="23px" ToolTip="Excel" Style="display: inline-block; vertical-align: middle;" />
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
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PR ID">
                                            <ItemTemplate>
                                                <a href='<%# "../Transaction/AdministrativeMaterialRequest.aspx?OperationMode=Edit&SentTo="+ DataBinder.Eval(Container.DataItem,"Sent_To") +"&AMRID="+ DataBinder.Eval(Container.DataItem,"Administrative_Material_Requisition_ID") %>'
                                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID")%>);"
                                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "PR_ID")%>
                                                </a>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="PR_Type" HeaderText="PR Type"></asp:BoundField>
                                        <asp:BoundField DataField="Catalogue/NonCatalogue" HeaderText="Catalogue/NonCatalogue"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_By_ID" HeaderText="Prepared By"></asp:BoundField>
                                        <asp:BoundField DataField="PR_Date" HeaderText="PR Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="PR Life Cycle Days" HeaderText="PR Life Cycle Days"></asp:BoundField>
                                        <asp:BoundField DataField="PR Till PO Days" HeaderText="PR Till PO Days"></asp:BoundField>
                                        <asp:BoundField DataField="Approved1_By_ID" HeaderText="Approved1 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved1_Date" HeaderText="Approved1 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="First_Approval" HeaderText="First Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved2_By_ID" HeaderText="Approved2 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved2_Date" HeaderText="Approved2 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Second_Approval" HeaderText="Second Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved3_By_ID" HeaderText="Approved3 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved3_Date" HeaderText="Approved3 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Third_Approval" HeaderText="Third Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved4_By_ID" HeaderText="Approved4 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved4_Date" HeaderText="Approved4 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Fourth_Approval" HeaderText="Fourth Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved5_By_ID" HeaderText="Approved5 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved5_Date" HeaderText="Approved5 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Fifth_Approval" HeaderText="Fifth Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved6_By_ID" HeaderText="Approved6 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved6_Date" HeaderText="Approved6 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Six_Approval" HeaderText="Sixth Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved7_By_ID" HeaderText="Approved7 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved7_Date" HeaderText="Approved7 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Seven_Approval" HeaderText="Seventh Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved8_By_ID" HeaderText="Approved8 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved8_Date" HeaderText="Approved8 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Eight_Approval" HeaderText="Eight Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved9_By_ID" HeaderText="Approved9 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved9_Date" HeaderText="Approved9 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Ninth_Approval" HeaderText="Ninth Approval" DataFormatString="{0:N0}"></asp:BoundField>
                                        <asp:BoundField DataField="Approved10_By_ID" HeaderText="Approved10 By"></asp:BoundField>
                                        <asp:BoundField DataField="Approved10_Date" HeaderText="Approved10 Date" DataFormatString="{0:dd/MM/yyyy hh:mm:tt}"></asp:BoundField>
                                        <asp:BoundField DataField="Tenth_Approval" HeaderText="Tenth Approval" DataFormatString="{0:N0}"></asp:BoundField>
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
