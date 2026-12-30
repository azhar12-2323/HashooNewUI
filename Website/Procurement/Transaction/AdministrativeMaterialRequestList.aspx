<%@ Page Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="AdministrativeMaterialRequestList.aspx.vb" Inherits="AdministrativeMaterialRequestList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Self-contained styling: no external CSS / Bootstrap needed. Everything is scoped under .pr-ui -->
    <style>
        .pr-ui, .pr-ui * { box-sizing: border-box; }
        .pr-ui { font-family: "Segoe UI", Roboto, Arial, sans-serif !important; font-size: 14px; color: #212529; padding: 16px 20px; }

        /* ---- grid ---- */
        .pr-ui .row { display: flex; flex-wrap: wrap; margin-left: -12px; margin-right: -12px; }
        .pr-ui .row > [class*="col-"] { flex: 0 0 100%; max-width: 100%; padding-left: 12px; padding-right: 12px; }
        .pr-ui .row > .col-12 { flex: 0 0 100%; max-width: 100%; }
        @media (min-width: 768px) {
            .pr-ui .row > .col-md-4 { flex: 0 0 33.3333%; max-width: 33.3333%; }
            .pr-ui .row > .col-md-6 { flex: 0 0 50%; max-width: 50%; }
            .pr-ui .row > .col-md-12 { flex: 0 0 100%; max-width: 100%; }
        }
        @media (min-width: 992px) { .pr-ui .row > .col-lg-11 { flex: 0 0 91.6667%; max-width: 91.6667%; } }
        @media (min-width: 1200px) { .pr-ui .row > .col-xl-10 { flex: 0 0 83.3333%; max-width: 83.3333%; } }
        .pr-ui .mx-auto { margin-left: auto; margin-right: auto; }

        /* ---- utilities ---- */
        .pr-ui .mb-0 { margin-bottom: 0 !important; }
        .pr-ui .mb-3 { margin-bottom: 16px !important; }
        .pr-ui .mb-4 { margin-bottom: 24px !important; }
        .pr-ui .mt-4 { margin-top: 24px !important; }
        .pr-ui .me-2 { margin-right: 8px !important; }
        .pr-ui .ms-3 { margin-left: 16px !important; }
        .pr-ui .mx-1 { margin-left: 4px !important; margin-right: 4px !important; }
        .pr-ui .d-flex { display: flex; }
        .pr-ui .gap-2 { gap: 8px; }
        .pr-ui .justify-content-center { justify-content: center; }
        .pr-ui .align-items-center { align-items: center; }
        .pr-ui .text-center { text-align: center; }
        .pr-ui .text-primary { color: #0b6fd6 !important; }
        .pr-ui .text-dark { color: #212529 !important; }
        .pr-ui .text-muted { color: #6c757d !important; }
        .pr-ui .p-4 { padding: 24px; }
        .pr-ui .fw-bold { font-weight: 600; }
        .pr-ui .form-label { font-weight: 600; }
        .pr-ui .error { color: #dc3545; font-size: 12px; }

        /* ---- page header (left aligned, like the new list design) ---- */
        .pr-ui .hashoo-page-header { margin: 0 0 14px 0; text-align: left; }
        .pr-ui .hashoo-page-title { font-size: 22px !important; font-weight: 700 !important; color: #333 !important; margin: 0 0 4px 0 !important; line-height: 1.3 !important; font-family: inherit !important; }
        .pr-ui .hashoo-page-subtitle { font-size: 12px !important; color: #6c757d !important; margin: 0 !important; }

        /* ---- cards ---- */
        .pr-ui .hashoo-card { background: #fff; border: 1px solid #e6e9ee; border-radius: 8px; box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08); margin-bottom: 16px; }
        .pr-ui .hashoo-card-body { padding: 24px; }
        .pr-ui .pr-label { margin-bottom: 8px; font-size: 14px; color: #212529 !important; font-weight: 600 !important; display: block; }

        /* ---- inputs ---- */
        .pr-ui .hashoo-form-control {
            display: block; width: 100%; height: 34px !important; padding: 6px 12px !important;
            border: 1px solid #ced4da !important; border-radius: 4px !important; background-color: #fff;
            color: #212529 !important; font-size: 13px !important; font-family: inherit; line-height: 1.4; box-shadow: none !important;
        }
        .pr-ui select.hashoo-form-control {
            -webkit-appearance: none; -moz-appearance: none; appearance: none; padding-right: 32px !important;
            background-image: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' fill='none' stroke='%23333' stroke-width='2'/%3E%3C/svg%3E");
            background-repeat: no-repeat; background-position: right 10px center;
        }
        .pr-ui .hashoo-form-control:focus { border-color: #0b6fd6 !important; outline: 0; box-shadow: 0 0 0 2px rgba(11, 111, 214, 0.15) !important; }
        .pr-ui .hashoo-form-control:disabled, .pr-ui .hashoo-form-control[readonly] { background-color: #e9ecef !important; }

        /* ---- buttons: blue gradient pill (Search, New, First, Previous, Next, Last) ---- */
        /* ID-based selectors are included so the theme skin / other CSS cannot override them */
        html body .pr-ui .hashoo-btn,
        html body .pr-ui input[type="submit"][id$="btnSearch"],
        html body .pr-ui input[type="submit"][id$="btnCreate"],
        html body .pr-ui input[type="submit"][id$="btnFirst"],
        html body .pr-ui input[type="submit"][id$="btnPrevious"],
        html body .pr-ui input[type="submit"][id$="btnNext"],
        html body .pr-ui input[type="submit"][id$="btnLast"] {
            display: inline-block !important;
            background: linear-gradient(180deg, #1e90ff 0%, #0a6fdc 55%, #0058c2 100%) !important;
            background-color: #0a6fdc !important;
            color: #ffffff !important;
            border: none !important;
            border-radius: 20px !important;
            padding: 0 12px !important;
            margin-top: 0 !important;
            margin-bottom: 0 !important;
            min-width: 100px !important;
            font-family: inherit !important;
            font-size: 13px !important;
            font-weight: 700 !important;
            line-height: 18px !important;
            text-decoration: none !important;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.15);
            box-shadow: 0 2px 4px rgba(0, 88, 194, 0.25) !important;
            height: 36px !important;
            min-height: 36px !important;
            max-height: 36px !important;
            box-sizing: border-box !important;
            max-width: 100px !important;
            flex-shrink: 0 !important;
            width: 100px !important;
            opacity: 1 !important;
            cursor: pointer;
            transition: background 0.15s ease, box-shadow 0.15s ease;
        }

        html body .pr-ui .hashoo-btn:hover,
        html body .pr-ui input[type="submit"][id$="btnSearch"]:hover,
        html body .pr-ui input[type="submit"][id$="btnCreate"]:hover,
        html body .pr-ui input[type="submit"][id$="btnFirst"]:hover,
        html body .pr-ui input[type="submit"][id$="btnPrevious"]:hover,
        html body .pr-ui input[type="submit"][id$="btnNext"]:hover,
        html body .pr-ui input[type="submit"][id$="btnLast"]:hover {
            background: linear-gradient(180deg, #1580ee 0%, #0860c4 55%, #004aa6 100%) !important;
            color: #ffffff !important;
            box-shadow: 0 3px 6px rgba(0, 88, 194, 0.35) !important;
            filter: none;
        }

        .pr-ui .row.mb-3 > .col-12.text-center:has(input[id$="btnSearch"]) { display: flex !important; justify-content: center !important; align-items: center !important; gap: 26px !important; }

        /* ---- Advance Search bar ---- */
        .pr-ui .pr-adv-header { cursor: pointer; padding: 10px 14px; background: #f8f9fa; border-radius: 5px; margin-bottom: 10px; }
        .pr-ui .pr-adv-header p { margin: 0 !important; font-size: 13px; font-weight: 600; color: #212529; }

        /* ---- results grid ---- */
        .pr-ui .table { width: 100%; border-collapse: collapse; margin: 0; }
        .pr-ui .table th, .pr-ui .table td { border: 1px solid #dee2e6; padding: 8px 10px; text-align: left; vertical-align: middle; font-size: 13px; }
        .pr-ui .table th { text-align: center; font-weight: 600; }
        .pr-ui .table-hover tbody tr:hover td { background: #f5f8fc; }
        .pr-ui .hashoo-table-wrapper { background: #fff; }
        .pr-ui .pr-paging { margin: 16px 0 8px 0; }
        .pr-ui .pr-paging .label { font-size: 14px; }
    </style>

    <script type="text/javascript">
        function GetItem(link, Id) {
            var row = link.parentNode.parentNode;
            row.style.cssText = 'background-color:#C0C0C0 !important';
        }

        function PreparedBy(source, eventArgs) {
            var myhdnField = document.getElementById('<%= hdnPreparedBy.ClientID%>');
            myhdnField.value = source._element.value.substring(0, source._element.value.indexOf('|', 0));
            var txtBoxValue = source._element.value.split('|');
            source._element.value = txtBoxValue[2].trim();
        }
    </script>

    <div class="hashoo-main-content pr-ui">
        <div class="hashoo-container">

            <asp:UpdatePanel ID="updtProcurmentRequestList" runat="server">
                <ContentTemplate>

                    <!-- Page header -->
                    <div class="row">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-page-header">
                                <h4 class="hashoo-page-title">Purchase Request List</h4>
                                <p class="hashoo-page-subtitle">Search and manage purchase requests</p>
                            </div>
                        </div>
                    </div>

                    <!-- ===================== Search filters card ===================== -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <asp:Label ID="lblAppOrDisApp" runat="server"> </asp:Label>

                                    <div id="dvPRSearchList" runat="server">

                                        <div style="margin-bottom: 10px;">
                                            <asp:Label ID="lblerror" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                        </div>

                                        <!-- Status / PR ID -->
                                        <div class="row mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label pr-label">Status</label>
                                                <asp:DropDownList ID="ddlStatus" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 80%; display: block;">
                                                    <asp:ListItem Text="Pending Your Action" Selected="true"></asp:ListItem>
                                                    <asp:ListItem Text="Pending Next Level Action"></asp:ListItem>
                                                    <asp:ListItem Text="PO Generated"></asp:ListItem>
                                                    <asp:ListItem Text="Cancelled"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label pr-label">PR ID</label>
                                                <asp:TextBox ID="txtAMRTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter PR ID" Style="width: 80%; display: block;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <!-- Advance search (collapsible) -->
                                        <div class="row mb-3">
                                            <div class="col-12">
                                                <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_signatories"
                                                    ExpandControlID="pnlCollapsible_signatories" TargetControlID="pnlSignatories"
                                                    ImageControlID="imgSignatories" Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                                    Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                                </ajaxToolkit:CollapsiblePanelExtender>
                                                <asp:Panel ID="pnlCollapsible_signatories" runat="server" CssClass="pr-adv-header">
                                                    <p class="p">
                                                        <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" />
                                                        Advance Search
                                                    </p>
                                                </asp:Panel>
                                                <asp:Panel ID="pnlSignatories" runat="server">

                                                    <!-- Row 1: PO ID, From Date, Supplier -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">PO ID</label>
                                                            <asp:TextBox ID="txtPOTransactionID" runat="server" CssClass="hashoo-form-control" placeholder="Enter PO ID" Style="width: 90%; display: block;"></asp:TextBox>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">From Date</label>
                                                            <div style="position: relative; width: 90%;">
                                                                <asp:TextBox ID="txtFromDate" runat="server" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" Style="width: 100%; padding-right: 40px !important;"></asp:TextBox>
                                                                <asp:Image ID="Image3" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender4" runat="server" TargetControlID="txtFromDate"
                                                                    Format="dd/MM/yyyy" PopupButtonID="Image3">
                                                                </ajaxToolkit:CalendarExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Supplier</label>
                                                            <asp:TextBox ID="txtSupplier" runat="server" CssClass="hashoo-form-control" placeholder="Search supplier" Style="width: 90%; display: block;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" ServiceMethod="GetSupplier"
                                                                TargetControlID="txtSupplier" CompletionListElementID="AutoCompleteMySupplier" CompletionInterval="0"
                                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30" UseContextKey="True">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="AutoCompleteMySupplier"></div>
                                                        </div>
                                                    </div>

                                                    <!-- Row 2: Trans Status, To Date -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Trans Status</label>
                                                            <asp:DropDownList ID="ddlTransactionStatus" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            </asp:DropDownList>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">To Date</label>
                                                            <div style="position: relative; width: 90%;">
                                                                <asp:TextBox ID="txtToDate" runat="server" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" Style="width: 100%; padding-right: 40px !important;"></asp:TextBox>
                                                                <asp:Image ID="Image1" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtToDate"
                                                                    Format="dd/MM/yyyy" PopupButtonID="Image1">
                                                                </ajaxToolkit:CalendarExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:TextBox ID="txtSentTo" Visible="false" runat="server"></asp:TextBox>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>

                                                    <!-- Row 3: Prepared By, Required Date, Item -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Prepared By</label>
                                                            <asp:TextBox ID="txtPreparedBy" runat="server" CssClass="hashoo-form-control" placeholder="Search employee" Style="width: 90%; display: block;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="acePreparedBy" runat="server" ServiceMethod="GetPreparedBy"
                                                                TargetControlID="txtPreparedBy" CompletionListElementID="AutoCompleteMyElement2" CompletionInterval="0"
                                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30" UseContextKey="True" OnClientItemSelected="PreparedBy">
                                                            </asp:AutoCompleteExtender>
                                                            <asp:HiddenField ClientIDMode="Static" ID="hdnPreparedBy" runat="server"></asp:HiddenField>
                                                            <div id="AutoCompleteMyElement2"></div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Required Date</label>
                                                            <div style="position: relative; width: 90%;">
                                                                <asp:TextBox ID="txtRequiredDate" runat="server" CssClass="hashoo-form-control" placeholder="dd/MM/yyyy" Style="width: 100%; padding-right: 40px !important;"></asp:TextBox>
                                                                <asp:Image ID="ImageRequiredDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer;" />
                                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender2" runat="server" TargetControlID="txtRequiredDate"
                                                                    Format="dd/MM/yyyy" PopupButtonID="ImageRequiredDate">
                                                                </ajaxToolkit:CalendarExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Item / Article Name</label>
                                                            <asp:TextBox ID="txtItem" runat="server" CssClass="hashoo-form-control" placeholder="Search item" Style="width: 90%; display: block;"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server" ServiceMethod="GetItemList"
                                                                TargetControlID="txtItem" CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0"
                                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                                CompletionSetCount="30" UseContextKey="True">
                                                            </asp:AutoCompleteExtender>
                                                            <div id="AutoCompleteMyElement"></div>
                                                        </div>
                                                    </div>

                                                    <!-- Row 4: Purpose, Property, Department -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Purpose</label>
                                                            <asp:DropDownList ID="ddlPurpose" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            </asp:DropDownList>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Property</label>
                                                            <asp:DropDownList ID="ddlProperty" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            </asp:DropDownList>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Department</label>
                                                            <asp:DropDownList ID="ddlRFDepartment" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                    <!-- Row 5: Item Type, PR Amount -->
                                                    <div class="row mb-4">
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Item Type</label>
                                                            <asp:UpdatePanel ID="UpdatePanel36" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlExpenditureType" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                                                    </asp:DropDownList>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <label class="form-label pr-label">Purchase Request Amount</label>
                                                            <div style="display: flex; gap: 10px; width: 90%;">
                                                                <asp:TextBox ID="txtAMRTotalAmount" runat="server" CssClass="hashoo-form-control" placeholder="Amount" Style="flex: 1;"></asp:TextBox>
                                                                <asp:FilteredTextBoxExtender ID="ftbeAMRTotalAmount" runat="server" TargetControlID="txtAMRTotalAmount"
                                                                    FilterType="Custom" ValidChars="1234567890." />
                                                                <asp:DropDownList ID="ddlAMRTotalAmtExpression" SkinID="WithOutJquery" runat="server" CssClass="hashoo-form-control" Style="width: 80px;">
                                                                    <asp:ListItem Text="All" Value="0"></asp:ListItem>
                                                                    <asp:ListItem Text="=" Value="="></asp:ListItem>
                                                                    <asp:ListItem Text=">" Value=">"></asp:ListItem>
                                                                    <asp:ListItem Text="<" Value="<"></asp:ListItem>
                                                                    <asp:ListItem Text=">=" Value=">="></asp:ListItem>
                                                                    <asp:ListItem Text="<=" Value="<="></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <asp:DropDownList ID="ddlOutsourceService" Visible="false" runat="server" SkinID="WithOutJquery" CssClass="hashoo-form-control">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                </asp:Panel>
                                            </div>
                                        </div>

                                    </div>

                                    <!-- Action buttons -->
                                    <div class="row mb-3">
                                        <div class="col-12 text-center">
                                            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="hashoo-btn hashoo-btn-primary"></asp:Button>
                                            <asp:Button ID="btnCreate" runat="server" Text="New" OnClick="btnCreate_Click" CssClass="hashoo-btn hashoo-btn-primary"></asp:Button>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- ===================== Results card ===================== -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto;">
                                        <asp:GridView ID="gvList" runat="server" Width="150%" DataKeyNames="Transaction_ID, Order For ID" AutoGenerateColumns="False"
                                            EmptyDataText="No Data Found!" OnRowDataBound="gvList_RowDataBound"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PR ID">
                                                    <ItemTemplate>
                                                        <a href='<%# "AdministrativeMaterialRequest.aspx?OperationMode=Edit&SentTo=" & DataBinder.Eval(Container.DataItem, "Sent_To_UserName") & "&AMRID=" & DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID") %>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID")%>);"
                                                            target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Branch_Name" HeaderText="Property" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="DeptName" HeaderText="Department" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Comment" HeaderText="Subject" HeaderStyle-Wrap="false" ItemStyle-Width="15%" ItemStyle-Wrap="true"></asp:BoundField>
                                                <asp:BoundField DataField="Catalogue" HeaderText="Catalogue" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Budgeted" HeaderText="Budgeted" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="AMR_Type_Name" HeaderText="PR Type" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Expenditure Type" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Category_Name" HeaderText="Major Group Category" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Prepared_by_ID" HeaderText="Prepared By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Prepared_Date" HeaderText="Prepared Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Sent_To" HeaderText="Sent To" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Send_Date" HeaderText="Sent Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Sent_By" HeaderText="Sent By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:TemplateField HeaderText="Total Price" HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <%#Container.DataItem("Currency") %>
                                                        <%#String.Format("{0:#,##0.##}", Container.DataItem("Total_Price")) %>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:BoundField DataField="Is_Closed_By" HeaderText="Closed By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Is_Closed_Date" HeaderText="Closed Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:BoundField DataField="Status_Name" HeaderText="Status" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <ItemTemplate>
                                                        <a href='<%# "AdministrativeMaterialRequest.aspx?OperationMode=Edit&SentTo=" & DataBinder.Eval(Container.DataItem, "Sent_To_ID") & "&AMRID=" & DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID") %>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Administrative_Material_Requisition_ID")%>);"
                                                            target="_parent">View</a>
                                                    </ItemTemplate>
                                                    <ItemTemplate>
                                                        <%--<asp:LinkButton ID="btnOrderForHistory" runat="server" CommandArgument='<%#Eval("Order For ID")%>' OnCommand="btnOrderForHistory_Command" Text="History">
                                                        </asp:LinkButton>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </div>

                                    <!-- Pagination -->
                                    <div class="d-flex justify-content-center align-items-center gap-2 pr-paging">
                                        <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="First"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Previous"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Next"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary" CommandName="Last"
                                            OnCommand="ChangePage" Visible="False" />
                                        <span class="ms-3 d-flex align-items-center text-dark">
                                            <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                BorderColor="Transparent"> Page </asp:Label>
                                            <asp:Label ID="lblCurrentPage" runat="server" CssClass="label mx-1 text-primary" Visible="False" BackColor="Transparent"
                                                BorderColor="Transparent"></asp:Label>
                                            <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                                BorderColor="Transparent"> of </asp:Label>
                                            <asp:Label ID="lbltotalPages" runat="server" CssClass="label mx-1 text-primary" Visible="False" BackColor="Transparent"
                                                BorderColor="Transparent"></asp:Label>
                                        </span>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Hidden controls -->
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <asp:DropDownList ID="ddlDepartment" Visible="false" runat="server" SkinID="WithOutJquery">
                    </asp:DropDownList>
                    <asp:DropDownList ID="ddlApproved" Visible="false" runat="server" SkinID="WithOutJquery">
                        <asp:ListItem Text="All" Value="" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                        <asp:ListItem Text="No" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                </ContentTemplate>
            </asp:UpdatePanel>

        </div>
    </div>

</asp:Content>