<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false"
    CodeFile="CatalogReport.aspx.cs" Inherits="CatalogReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Page-local styles: self-contained (no Bootstrap / theme dependency), scoped with the cr- prefix -->
    <style type="text/css">
        .cr-card { background: #fff; border: 1px solid #ddd; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,.08); overflow: hidden; margin-bottom: 40px; }
        .cr-card-header { padding: 10px 15px; background: #0d6efd; }
        .cr-card-header.cr-info { background: #0dcaf0; }
        .cr-card .cr-card-title { margin: 0 !important; padding: 0 !important; border: 0 !important; background: none !important; color: #fff !important; font-size: 18px !important; font-weight: 700 !important; line-height: 1.2 !important; text-transform: none !important; }
        .cr-card-body { padding: 40px 41px 44px 41px; }
        .cr-card-body.cr-grid-body { padding: 20px; min-height: 84px; box-sizing: border-box; }

        .cr-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); column-gap: 31px; }
        .cr-field { margin: 0 0 16px 0; min-width: 0; }

        .cr-card .cr-label { display: block !important; float: none !important; width: auto !important; margin: 0 0 8px 0 !important; padding: 0 !important; background: none !important; text-align: left !important; font-size: 16px !important; font-weight: 600 !important; line-height: 24px !important; color: #212529 !important; }

        .cr-card .cr-input { display: block !important; float: none !important; width: 100% !important; max-width: none !important; box-sizing: border-box !important; height: 40px !important; margin: 0 !important; padding: 6px 18px !important; font-size: 15px !important; line-height: 1.5 !important; color: #212529 !important; background: #fff !important; border: 1px solid #ced4da !important; border-radius: 4px !important; box-shadow: none !important; }
        .cr-card select.cr-input { padding: 6px 12px !important; -webkit-appearance: menulist !important; appearance: auto !important; }
        .cr-card .cr-input::placeholder { color: #9aa0a6; opacity: 1; }
        .cr-card .cr-input:focus { outline: 0; border-color: #86b7fe !important; box-shadow: 0 0 0 .2rem rgba(13,110,253,.15) !important; }

        .cr-card .cr-cal { display: block; margin: 4px 0 0 0; cursor: pointer; }

        .cr-actions { text-align: center; margin-top: 14px; }
        .cr-card .cr-btn { display: inline-block !important; width: auto !important; min-width: 0 !important; height: auto !important; margin: 0 !important; padding: 8px 32px !important; border: 0 !important; border-radius: 50px !important; font-size: 14px !important; font-weight: 700 !important; line-height: 1.4 !important; color: #fff !important; background: linear-gradient(180deg, #1a73f0, #0a58ca) !important; box-shadow: none !important; text-shadow: none !important; cursor: pointer; vertical-align: middle; }
        .cr-card .cr-btn:hover { background: #0a58ca !important; }
        .cr-card .cr-excel { margin-left: 10px !important; vertical-align: middle; border: 0 !important; background: none !important; padding: 0 !important; }

        .cr-msg { margin: 0 0 16px 0; padding: 10px 15px; border: 1px solid #f1aeb5; border-radius: 6px; background: #f8d7da; }

        .cr-scroll { width: 100%; overflow-x: auto; }
        .cr-card table.cr-table { width: 100%; margin: 0; border-collapse: collapse; font-size: 14px; color: #000; }
        .cr-card table.cr-table th { padding: 8px 12px; background: #495057 !important; color: #fff !important; border: 1px solid #dee2e6; font-size: 13px; font-weight: 700; text-align: left; white-space: nowrap; }
        .cr-card table.cr-table td { padding: 8px 12px; border: 1px solid #dee2e6; white-space: nowrap; color: #000; }
        .cr-card table.cr-table tr:nth-child(even) td { background: #f8f9fa; }
        .cr-card table.cr-table tr:hover td { background: #eef3fb; }
        .cr-card table.cr-table .emptyrow td { text-align: center; color: #6c757d; padding: 16px; background: #fff; }

        @media (max-width: 900px) { .cr-grid { grid-template-columns: 1fr; } }
    </style>

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Catalogue Report</h4>
                <p class="hashoo-page-subtitle">Search and generate catalogue reports</p>
            </div>

            <asp:UpdatePanel runat="server">
                <ContentTemplate>
                    <asp:HiddenField ID="hdnMCID" runat="server" />
                    <asp:HiddenField ID="hdnItemID" runat="server" />

                    <!-- Message Panel (LblError always renders, same as original; box is hidden by JS while empty) -->
                    <asp:UpdatePanel ID="msgPanel" runat="server">
                        <ContentTemplate>
                            <div id="dvMsg" runat="server" class="cr-msg" style="display: none;">
                                <asp:Image ID="imgError" runat="server" Visible="false" />
                                <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>

                    <!-- Filter Card -->
                    <div class="cr-card">
                        <div class="cr-card-header">
                            <h2 class="cr-card-title"><i class="fa fa-filter"></i>Filter Criteria</h2>
                        </div>
                        <div class="cr-card-body">

                            <div class="cr-grid">

                                <!-- Row 1 -->
                                <div class="cr-field">
                                    <label class="cr-label">Property</label>
                                    <asp:DropDownList ID="ddlProperty" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Catalogue Title</label>
                                    <asp:TextBox ID="txtCatalog" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="acCatalog" runat="server" ServiceMethod="GetCRCCodeList"
                                        TargetControlID="txtCatalog" CompletionListElementID="Div1" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div1">
                                    </div>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Supplier</label>
                                    <asp:DropDownList ID="ddlSupplierID" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                    </asp:DropDownList>
                                </div>

                                <!-- Row 2 -->
                                <div class="cr-field">
                                    <label class="cr-label">Effective Date From</label>
                                    <asp:TextBox ID="txtEffectiveFrom" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="imgEffecctiveFrom" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="ceEffecctiveFrom" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtEffectiveFrom" Format="dd/MM/yyyy" PopupButtonID="imgEffecctiveFrom">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Validity Date From</label>
                                    <asp:TextBox ID="txtValidityFrom" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="imgValidityFrom" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="ceValidityFrom" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtValidityFrom" Format="dd/MM/yyyy" PopupButtonID="imgValidityFrom">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Quotation Ref.</label>
                                    <asp:TextBox ID="txtQuotationRef" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                </div>

                                <!-- Row 3 -->
                                <div class="cr-field">
                                    <label class="cr-label">Effective Date To</label>
                                    <asp:TextBox ID="txtEffectiveTo" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="imgEffecctiveTo" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="CalEffecctiveTo" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtEffectiveTo" Format="dd/MM/yyyy" PopupButtonID="imgEffecctiveTo">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Validity Date To</label>
                                    <asp:TextBox ID="txtValidityTo" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="imgValidityTo" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="ceValidityTo" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtValidityTo" Format="dd/MM/yyyy" PopupButtonID="imgValidityTo">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Master Catalogue ID</label>
                                    <asp:TextBox ID="txtBPOID" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceItems" runat="server" ServiceMethod="GetMCIDList"
                                        TargetControlID="txtBPOID" CompletionListElementID="Div2" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedMCID">
                                    </asp:AutoCompleteExtender>
                                    <div id="Div2">
                                    </div>
                                </div>

                                <!-- Row 4 -->
                                <div class="cr-field">
                                    <label class="cr-label">Catalogue Active</label>
                                    <asp:DropDownList ID="ddlCatalogueActive" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                        <asp:ListItem Text="--All--" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Yes" Value="1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="No" Value="0"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Item/Article Name</label>
                                    <asp:TextBox ID="txtItemArticle" runat="server" CssClass="cr-input" EnableTheming="false"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceItemArticle" runat="server" ServiceMethod="GetItemsList"
                                        TargetControlID="txtItemArticle" CompletionListElementID="DivItemArticle" CompletionInterval="0"
                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true"
                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                        CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                    </asp:AutoCompleteExtender>
                                    <div id="DivItemArticle">
                                    </div>
                                </div>

                                <div class="cr-field">
                                    <label class="cr-label">Expired/Valid</label>
                                    <asp:DropDownList ID="ddlExpiredValid" runat="server" CssClass="cr-input" SkinID="WithOutJquery" EnableTheming="false">
                                        <asp:ListItem Text="--All--"></asp:ListItem>
                                        <asp:ListItem Text="Expired"></asp:ListItem>
                                        <asp:ListItem Text="Valid" Selected="True"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <!-- Row 5 -->
                                <div class="cr-field">
                                    <label class="cr-label">Date</label>
                                    <asp:TextBox ID="txtValidityDate" runat="server" CssClass="cr-input" EnableTheming="false" MaxLength="10" placeholder="dd/MM/yyyy"
                                        ReadOnly="false"></asp:TextBox>
                                    <asp:Image ID="img_ValidityDate" runat="server" CssClass="cr-cal" EnableTheming="false" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtValidityDate" Format="dd/MM/yyyy" PopupButtonID="img_ValidityDate">
                                    </ajaxToolkit:CalendarExtender>
                                </div>

                            </div>

                            <!-- Buttons -->
                            <div class="cr-actions">
                                <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" CssClass="cr-btn" EnableTheming="false" OnClick="btnSearch_Click" />
                                <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                    Width="80px" Height="23px" OnClick="btnExcel_Click" ToolTip="Excel" CssClass="cr-excel" EnableTheming="false" />
                            </div>

                        </div>
                    </div>

                    <!-- Grid Card -->
                    <div class="cr-card">
                        <div class="cr-card-header cr-info">
                            <h2 class="cr-card-title"><i class="fa fa-list"></i>Catalogue Report</h2>
                        </div>
                        <div class="cr-card-body cr-grid-body">
                            <div class="cr-scroll">
                                <asp:GridView ID="gvReport" runat="server" Width="100%" EmptyDataText="No Data Found!"
                                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal"
                                    CssClass="cr-table" EnableTheming="false">
                                    <Columns>
                                        <asp:BoundField DataField="Branch_Name" HeaderText="Property" HeaderStyle-Width="15%"></asp:BoundField>
                                        <asp:BoundField DataField="Catalog_Title" HeaderText="Catalogue Title"></asp:BoundField>
                                        <asp:BoundField DataField="BPO ID" HeaderText="Master Catalogue ID"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                        <asp:BoundField DataField="Quotation Ref" HeaderText="Quotation Ref"></asp:BoundField>
                                        <asp:BoundField DataField="Effective_Date" HeaderText="Effective Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Validity_Date" HeaderText="Validity Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Expiry" HeaderText="Expired/Valid"></asp:BoundField>
                                        <asp:BoundField DataField="ItemID" HeaderText="Article ID"></asp:BoundField>
                                        <asp:BoundField DataField="Name" HeaderText="Item / Article"></asp:BoundField>
                                        <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                        <asp:BoundField DataField="Measurement_type" HeaderText="UOM"></asp:BoundField>
                                        <asp:BoundField DataField="Unit_Price" HeaderText="Unit Price" DataFormatString="{0:###,###.##}"></asp:BoundField>
                                        <asp:BoundField DataField="CatalogActive" HeaderText="Catalogue Active"></asp:BoundField>
                                        <asp:BoundField DataField="Active" HeaderText="Item Acitve"></asp:BoundField>
                                        <asp:BoundField DataField="Expenditure_type_Name" HeaderText="Expenditure Type"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Store_Item" HeaderText="Stock Item"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Perishable" HeaderText="Is Perishable"></asp:BoundField>
                                        <asp:BoundField DataField="Is_Serialized" HeaderText="Is Serialized"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_By_ID" HeaderText="Prepared by"></asp:BoundField>
                                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                        <asp:BoundField DataField="Modified_By_ID" HeaderText="Modified by"></asp:BoundField>
                                        <asp:BoundField DataField="Modified_Date" HeaderText="Modified Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                </asp:GridView>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnExcel" />
                </Triggers>
            </asp:UpdatePanel>

            <script type="text/javascript">

                function SelectedMCID(source, eventArgs) {

                    var evalue = eventArgs.get_value();
                    var DepCode = document.getElementById('<% = hdnMCID.ClientID%>');
                    DepCode.value = evalue;

                    var name = source._element.value.split(' - ');
                    $("#hdnMCID").val(DepCode.value);
                    source._element.value = name[1].trim();
                }

                function SelectedItemID(source, eventArgs) {

                    var evalue = eventArgs.get_value();
                    var DepCode = document.getElementById('<% = hdnItemID.ClientID%>');
                    DepCode.value = evalue;

                    var name = source._element.value.split(' - ');
                    $("#hdnItemID").val(DepCode.value);
                    source._element.value = name[1].trim();
                }

                /* UI only: show the message box only when LblError has text (runs on load and after every partial postback) */
                function toggleMsgBox() {
                    var box = document.getElementById('<%= dvMsg.ClientID %>');
                    var lbl = document.getElementById('<%= LblError.ClientID %>');
                    if (box) {
                        var txt = lbl ? (lbl.innerText || lbl.textContent || '') : '';
                        box.style.display = txt.replace(/\s/g, '') !== '' ? '' : 'none';
                    }
                }
                Sys.Application.add_load(toggleMsgBox);

            </script>
        </div>
    </div>
</asp:Content>
