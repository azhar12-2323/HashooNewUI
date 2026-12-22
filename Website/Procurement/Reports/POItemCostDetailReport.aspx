<%@ Page Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" CodeFile="POItemCostDetailReport.aspx.vb" Inherits="POItemCostDetailReport" Theme="Main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <link href='<%= ResolveUrl("~/Assets/css/hashoo-forms-standard.css") %>' rel="stylesheet" type="text/css" />

    <style type="text/css">
        .prr-page .row { display: flex !important; flex-wrap: wrap !important; margin: 0 -10px !important; }
        .prr-page .col-md-4 { width: 33.333% !important; max-width: 33.333% !important; flex: 0 0 33.333% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .col-md-12 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; padding: 0 10px !important; box-sizing: border-box !important; }
        .prr-page .form-group { margin-bottom: 14px !important; }
        .prr-page .form-group > label { display: block !important; margin: 0 0 6px 0 !important; font-size: 13px !important; font-weight: 600 !important; color: #212529 !important; }
        .prr-page .form-group > div { width: 100% !important; }
        .prr-page .form-control { display: block !important; width: 100% !important; max-width: 100% !important; height: 32px !important; padding: 4px 10px !important; font-size: 12px !important; border: 1px solid #ced4da !important; border-radius: 3px !important; box-sizing: border-box !important; background: #fff !important; }
        .prr-actions { display: inline-flex; align-items: center; justify-content: center; gap: 12px; flex-wrap: wrap; }
        .prr-actions > div { display: inline-flex !important; align-items: center !important; margin: 0 !important; }
        .prr-page .prr-actions input[type="image"] { display: inline-block !important; vertical-align: middle !important; margin: 0 !important; }
        .prr-page .text-center { text-align: center !important; }
        .prr-page .hashoo-table-wrapper { width: 100%; overflow-x: auto; }
        .prr-page .hashoo-table-wrapper .table th, .prr-page .hashoo-table-wrapper .table td { white-space: nowrap; font-size: 12px; vertical-align: middle; }
        .prr-page .error { color: #dc3545; font-size: 12px; }
        @media (max-width: 992px) { .prr-page .col-md-4 { width: 50% !important; max-width: 50% !important; flex: 0 0 50% !important; } }
        @media (max-width: 576px) { .prr-page .col-md-4 { width: 100% !important; max-width: 100% !important; flex: 0 0 100% !important; } }
    </style>

    <asp:UpdateProgress ID="UpdateProgress1" runat="server">
        <ProgressTemplate>
            <div class="UpdateProgress1" id="Div1">
                <asp:Image ID="imgLoadingbar" runat="server" ImageUrl="~/images/ajax-loader.gif" /><br />
                Processing...
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <div class="hashoo-main-content prr-page">
        <div class="hashoo-container">

            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Price History Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Price History Report</p>
            </div>

            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <asp:Label ID="lblerror" runat="server" CssClass="error no-hashoo-style" Visible="false"></asp:Label>
                    <asp:HiddenField ID="hdnSupplierId" runat="server" />
                </ContentTemplate>
            </asp:UpdatePanel>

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
                                <label>Item ID</label>
                                <asp:UpdatePanel ID="Ajaxpanel18" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtItem" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                            ServiceMethod="GetItemList" TargetControlID="txtItem"
                                            CompletionListElementID="AutoCompleteMyElement"
                                            CompletionInterval="0" EnableCaching="True"
                                            MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass"
                                            CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30"
                                            UseContextKey="True"
                                            OnClientItemSelected="SelectedItemID">
                                        </asp:AutoCompleteExtender>
                                        <div id="AutoCompleteMyElement"></div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>PO ID</label>
                                <asp:UpdatePanel ID="UpdatePanel129" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtPOTransactionID" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceTransactionID" runat="server" ServiceMethod="GetPOList"
                                            TargetControlID="txtPOTransactionID" CompletionListElementID="Div4" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedTransactionID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div4"></div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Supplier</label>
                                <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtSupplier" runat="server" CssClass="form-control" EnableTheming="false"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSupplier" runat="server" ServiceMethod="GetSupplierList"
                                            TargetControlID="txtSupplier" CompletionListElementID="Div3" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedSupplierID">
                                        </asp:AutoCompleteExtender>
                                        <div id="Div3"></div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>

                    <div style="display: none;">
                        <asp:UpdatePanel ID="UpdatePanel126" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-control" EnableTheming="false">
                                    <asp:ListItem Text="Item" Selected="true" Value="1"></asp:ListItem>
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>

                    <div class="row">
                        <div class="col-md-12 text-center">
                            <div class="prr-actions">
                                <asp:UpdatePanel ID="UpdatePanel13" runat="server">
                                    <ContentTemplate>
                                        <asp:Button ID="btnSearch" runat="server" CssClass="hashoo-btn hashoo-btn-primary" EnableTheming="false" Text="Search" OnClick="btnSearch_Click"></asp:Button>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" EnableTheming="false"
                                    ImageUrl="~/App_Themes/Main/img/excel2.jpg" Width="80" Height="23" Style="display: inline-block; vertical-align: middle;" AccessKey="E" />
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
                        <asp:UpdatePanel ID="UpdatePanel17" runat="server">
                            <ContentTemplate>
                                <asp:GridView ID="gvList" runat="server" Width="100%" EnableTheming="false"
                                    DataKeyNames="Transaction_ID" CssClass="table table-striped table-bordered table-hover"
                                    AutoGenerateColumns="False" EmptyDataText="No Data Found!" ShowFooter="true" GridLines="None">
                                    <Columns>
                                        <asp:BoundField DataField="SNO" HeaderText="S.No."></asp:BoundField>
                                        <asp:BoundField DataField="Transaction_ID" HeaderText="PO ID"></asp:BoundField>
                                        <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                        <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Prepared_Date" HeaderText="PO Date"></asp:BoundField>
                                        <asp:BoundField DataField="Item_ID" HeaderText="Item ID" />
                                        <asp:BoundField DataField="Name" HeaderText="Item / Article Name"></asp:BoundField>
                                        <asp:BoundField DataField="Unit_Price" HeaderText="Unit Price" HtmlEncode="False" DataFormatString="{0:N}"></asp:BoundField>
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="thead-dark" />
                                </asp:GridView>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script type="text/javascript">
        function SelectedSupplierID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtSupplier.ClientID%>").val(name[1].trim())
            $("#<%=hdnSupplierId.ClientID%>").val(name[0].trim())
        }

        function SelectedTransactionID(source, eventArgs) {
            $("#<%=txtPOTransactionID.ClientID%>").val(source._element.value)
        }

        function SelectedItemID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItem.ClientID%>").val(name[1].trim())
        }
    </script>

</asp:Content>
