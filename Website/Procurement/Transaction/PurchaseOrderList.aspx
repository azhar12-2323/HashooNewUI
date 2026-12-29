<%@ Page Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" EnableViewStateMac="true"
    CodeFile="PurchaseOrderList.aspx.vb" Inherits="PurchaseOrderList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Centralized page styling used by the reference UI -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <style type="text/css">
        /* Search and New buttons styled to match the supplied reference screenshot */
        .po-list-actions {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            width: 100%;
            margin: 20px auto 12px;
            text-align: center;
        }

        .po-list-actions .po-list-action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 88px;
            min-width: 88px;
            height: 32px;
            padding: 0 !important;
            margin: 0 !important;
            border: 0 !important;
            border-radius: 18px !important;
            background: linear-gradient(110deg, #0785F5 0%, #0758B8 100%) !important;
            color: #ffffff !important;
            font-size: 12px !important;
            font-weight: 600 !important;
            line-height: 32px !important;
            text-align: center !important;
            text-decoration: none !important;
            cursor: pointer;
            box-shadow: 0 2px 5px rgba(0, 75, 160, 0.18) !important;
            transition: background .15s ease, box-shadow .15s ease;
        }

        .po-list-actions .po-list-action-btn:hover,
        .po-list-actions .po-list-action-btn:focus {
            background: linear-gradient(110deg, #0878E0 0%, #064FA8 100%) !important;
            color: #ffffff !important;
            outline: none;
            box-shadow: 0 3px 7px rgba(0, 75, 160, 0.24) !important;
        }

        .po-list-actions .po-list-action-btn:active {
            background: linear-gradient(110deg, #066BCB 0%, #064895 100%) !important;
        }
    </style>


    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Purchase Order List</h4>
                <p class="hashoo-page-subtitle">Search and manage purchase orders</p>
            </div>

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

            <!-- Search Filters -->
            <asp:UpdatePanel ID="updtProcurmentRequestList" runat="server">
                <ContentTemplate>
                    <div id="dvPOSearchList" runat="server">
                        <div class="row mb-3">
                            <div class="col-lg-11 col-xl-10 mx-auto">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">

                                        <!-- Existing error message controls retained -->
                                        <div id="dvError" runat="server" class="alert alert-danger"
                                            style="border-radius:8px; padding:15px 20px; margin-bottom:25px;" visible="false">
                                            <asp:Image ID="imgMaster" runat="server" ImageAlign="AbsMiddle"
                                                ImageUrl="~/App_Themes/Main/img/error.png" style="margin-right:10px;" />
                                            <asp:Label ID="lblerror" runat="server" CssClass="error"></asp:Label>
                                        </div>

                                        <!-- Basic Search -->
                                        <div class="row mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label fw-bold text-dark"
                                                    style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700; display:block;">
                                                    Status
                                                </label>
                                                <asp:DropDownList ID="ddlStatus" runat="server" EnableTheming="false"
                                                    CssClass="hashoo-form-control" style="width:80%; display:block;">
                                                    <asp:ListItem Text="Pending Your Action" Selected="true"></asp:ListItem>
                                                    <asp:ListItem Text="Delivered"></asp:ListItem>
                                                    <asp:ListItem Text="Pending Next Level Action"></asp:ListItem>
                                                    <asp:ListItem Text="Cancelled"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label fw-bold text-dark"
                                                    style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700; display:block;">
                                                    PO ID
                                                </label>
                                                <asp:TextBox ID="txtPOTransactionID" runat="server"
                                                    CssClass="hashoo-form-control" placeholder="Enter PO ID"
                                                    style="width:80%; display:block;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <!-- Advanced Search -->
                                        <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server"
                                            CollapseControlID="pnlCollapsible_signatories"
                                            ExpandControlID="pnlCollapsible_signatories"
                                            TargetControlID="pnlSignatories"
                                            ImageControlID="imgSignatories" Enabled="true"
                                            ExpandDirection="Vertical"
                                            ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                                            Collapsed="true"
                                            CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                                        </ajaxToolkit:CollapsiblePanelExtender>

                                        <asp:Panel ID="pnlCollapsible_signatories" runat="server"
                                            CssClass="collapsible-header"
                                            style="cursor:pointer; padding:10px; background:#f8f9fa; border-radius:5px; margin-bottom:10px;">
                                            <p class="p mb-0" style="font-size:14px; font-weight:700; color:#212529;">
                                                <asp:Image ID="imgSignatories" runat="server" ImageAlign="AbsMiddle" />
                                                Advance Search
                                            </p>
                                        </asp:Panel>

                                        <asp:Panel ID="pnlSignatories" runat="server">

                                            <!-- Row 1 -->
                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">PR ID</label>
                                                    <asp:TextBox ID="txtMPRTransactionID" runat="server"
                                                        CssClass="hashoo-form-control" placeholder="Enter PR ID"
                                                        style="width:90%; display:block;"></asp:TextBox>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">From Date</label>
                                                    <div style="position:relative; width:90%;">
                                                        <asp:TextBox ID="txtFromDate" runat="server"
                                                            SkinID="small-textbox" CssClass="hashoo-form-control"
                                                            placeholder="dd/MM/yyyy"
                                                            style="width:100%; padding-right:40px;"></asp:TextBox>
                                                        <asp:Image ID="Image3" runat="server"
                                                            ImageUrl="~/App_Themes/Main/img/Calender.png"
                                                            style="position:absolute; right:10px; top:50%; transform:translateY(-50%); cursor:pointer;" />
                                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender4"
                                                            CssClass="MyCalendar" runat="server"
                                                            TargetControlID="txtFromDate" Format="dd/MM/yyyy"
                                                            PopupButtonID="Image3">
                                                        </ajaxToolkit:CalendarExtender>
                                                    </div>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Supplier</label>
                                                    <asp:TextBox ID="txtSupplier" runat="server"
                                                        CssClass="hashoo-form-control" placeholder="Search supplier"
                                                        style="width:90%; display:block;"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server"
                                                        ServiceMethod="GetSupplier" TargetControlID="txtSupplier"
                                                        CompletionListElementID="AutoCompleteMySupplier"
                                                        CompletionInterval="0" EnableCaching="True"
                                                        MinimumPrefixLength="1" FirstRowSelected="true"
                                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass"
                                                        CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="True">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="AutoCompleteMySupplier"></div>
                                                </div>
                                            </div>

                                            <!-- Row 2 -->
                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Trans Status</label>
                                                    <asp:DropDownList ID="ddlTransactionStatus" runat="server"
                                                        SkinID="WithOutJquery" CssClass="hashoo-form-control"
                                                        style="width:90%; display:block;">
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">To Date</label>
                                                    <div style="position:relative; width:90%;">
                                                        <asp:TextBox ID="txtToDate" runat="server"
                                                            SkinID="small-textbox" CssClass="hashoo-form-control"
                                                            placeholder="dd/MM/yyyy"
                                                            style="width:100%; padding-right:40px;"></asp:TextBox>
                                                        <asp:Image ID="Image1" runat="server"
                                                            ImageUrl="~/App_Themes/Main/img/Calender.png"
                                                            style="position:absolute; right:10px; top:50%; transform:translateY(-50%); cursor:pointer;" />
                                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1"
                                                            CssClass="MyCalendar" runat="server"
                                                            TargetControlID="txtToDate" Format="dd/MM/yyyy"
                                                            PopupButtonID="Image1">
                                                        </ajaxToolkit:CalendarExtender>
                                                    </div>
                                                </div>
                                                <div class="col-md-4">
                                                    <asp:TextBox ID="txtSentTo" Visible="false" runat="server"></asp:TextBox>
                                                </div>
                                            </div>

                                            <!-- Row 3 -->
                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Prepared By</label>
                                                    <asp:TextBox ID="txtPreparedBy" runat="server"
                                                        CssClass="hashoo-form-control" placeholder="Search employee"
                                                        style="width:90%; display:block;"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="acePreparedBy" runat="server"
                                                        ServiceMethod="GetPreparedBy" TargetControlID="txtPreparedBy"
                                                        CompletionListElementID="AutoCompleteMyElement2"
                                                        CompletionInterval="0" EnableCaching="True"
                                                        MinimumPrefixLength="1" FirstRowSelected="true"
                                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass"
                                                        CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="True"
                                                        OnClientItemSelected="PreparedBy">
                                                    </asp:AutoCompleteExtender>
                                                    <asp:HiddenField ClientIDMode="Static" ID="hdnPreparedBy"
                                                        runat="server"></asp:HiddenField>
                                                    <div id="AutoCompleteMyElement2"></div>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Delivery Date</label>
                                                    <div style="position:relative; width:90%;">
                                                        <asp:TextBox ID="txtDeliveryDate" runat="server"
                                                            SkinID="small-textbox" CssClass="hashoo-form-control"
                                                            placeholder="dd/MM/yyyy"
                                                            style="width:100%; padding-right:40px;"></asp:TextBox>
                                                        <asp:Image ID="Image2" runat="server"
                                                            ImageUrl="~/App_Themes/Main/img/Calender.png"
                                                            style="position:absolute; right:10px; top:50%; transform:translateY(-50%); cursor:pointer;" />
                                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender2"
                                                            CssClass="MyCalendar" runat="server"
                                                            TargetControlID="txtDeliveryDate" Format="dd/MM/yyyy"
                                                            PopupButtonID="Image2">
                                                        </ajaxToolkit:CalendarExtender>
                                                    </div>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Item / Article Name</label>
                                                    <asp:TextBox ID="txtItem" runat="server"
                                                        CssClass="hashoo-form-control" placeholder="Search item"
                                                        style="width:90%; display:block;"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender"
                                                        runat="server" TargetControlID="txtItem"
                                                        ServiceMethod="GetItemList"
                                                        CompletionListElementID="AutoCompleteMyElement"
                                                        CompletionInterval="0" EnableCaching="True"
                                                        MinimumPrefixLength="1" FirstRowSelected="true"
                                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass"
                                                        CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30" UseContextKey="True">
                                                    </asp:AutoCompleteExtender>
                                                    <div id="AutoCompleteMyElement"></div>
                                                </div>
                                            </div>

                                            <!-- Row 4 -->
                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Property</label>
                                                    <asp:DropDownList ID="ddlProperty" runat="server"
                                                        SkinID="WithOutJquery" CssClass="hashoo-form-control"
                                                        style="width:90%; display:block;">
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">Item Type</label>
                                                    <asp:UpdatePanel ID="UpdatePanel36" runat="server">
                                                        <ContentTemplate>
                                                            <asp:DropDownList ID="ddlExpenditureType" runat="server"
                                                                SkinID="WithOutJquery" CssClass="hashoo-form-control"
                                                                style="width:90%; display:block;">
                                                            </asp:DropDownList>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark"
                                                        style="margin-bottom:10px; font-size:14px; color:#212529; font-weight:700;">PO Amount</label>
                                                    <div style="display:flex; gap:10px; width:90%;">
                                                        <asp:TextBox ID="txtPOTotalAmount" runat="server"
                                                            SkinID="small-textboxNumeric"
                                                            CssClass="hashoo-form-control" placeholder="Amount"
                                                            style="flex:1;"></asp:TextBox>
                                                        <asp:FilteredTextBoxExtender ID="ftbeAMRTotalAmount"
                                                            runat="server" TargetControlID="txtPOTotalAmount"
                                                            FilterType="Custom" ValidChars="1234567890." />
                                                        <asp:DropDownList ID="ddlPOTotalAmtExpression" runat="server"
                                                            SkinID="WithOutJquery" CssClass="hashoo-form-control"
                                                            style="width:80px;">
                                                            <asp:ListItem Text="All" Value="0"></asp:ListItem>
                                                            <asp:ListItem Text="=" Value="="></asp:ListItem>
                                                            <asp:ListItem Text=">" Value=">"></asp:ListItem>
                                                            <asp:ListItem Text="<" Value="<"></asp:ListItem>
                                                            <asp:ListItem Text=">=" Value=">="></asp:ListItem>
                                                            <asp:ListItem Text="<=" Value="<="></asp:ListItem>
                                                        </asp:DropDownList>
                                                        <asp:FilteredTextBoxExtender ID="ftbtxtPOTotalAmount"
                                                            runat="server" ValidChars="0123456789."
                                                            FilterMode="ValidChars"
                                                            TargetControlID="txtPOTotalAmount" />
                                                    </div>
                                                </div>
                                            </div>

                                        </asp:Panel>

                                        <!-- Search / New buttons -->
                                        <div class="po-list-actions">
                                            <asp:Button ID="btnSearch" runat="server" Text="Search"
                                                OnClick="btnSearch_Click"
                                                CssClass="po-list-action-btn" style="background:linear-gradient(110deg, #0785F5 0%, #0758B8 100%) !important; color:#ffffff !important; border:0 !important; border-radius:18px !important; width:88px !important; min-width:88px !important; height:32px !important; padding:0 !important; margin:0 !important; font-size:12px !important; font-weight:600 !important; line-height:32px !important; text-align:center !important; box-shadow:0 2px 5px rgba(0,75,160,0.18) !important; cursor:pointer;"></asp:Button>
                                            <asp:Button ID="btnCreate" OnClick="btnCreate_Click"
                                                runat="server" Text="New"
                                                CssClass="po-list-action-btn" style="background:linear-gradient(110deg, #0785F5 0%, #0758B8 100%) !important; color:#ffffff !important; border:0 !important; border-radius:18px !important; width:88px !important; min-width:88px !important; height:32px !important; padding:0 !important; margin:0 !important; font-size:12px !important; font-weight:600 !important; line-height:32px !important; text-align:center !important; box-shadow:0 2px 5px rgba(0,75,160,0.18) !important; cursor:pointer;"></asp:Button>
                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Results Grid: original UpdatePanel and all GridView fields retained -->
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <div class="hashoo-table-wrapper"
                                        style="width:100%; overflow-x:auto; max-height:600px; overflow-y:auto; border:1px solid #dee2e6; border-radius:4px;">
                                        <asp:GridView ID="gvList" runat="server" Width="150%"
                                            DataKeyNames="Transaction_ID" AutoGenerateColumns="False"
                                            EmptyDataText="No Data Found!"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0"
                                            style="white-space:nowrap; min-width:100%; color:#000000 !important; font-size:14px;">
                                            <HeaderStyle CssClass="table-primary" BackColor="#495057"
                                                ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                            <RowStyle CssClass="table-row" />
                                            <AlternatingRowStyle CssClass="table-alt-row" />
                                            <Columns>

                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PO ID">
                                                    <ItemTemplate>
                                                        <a href='<%# "PurchaseOrder.aspx?OperationMode=Edit&SentTo=" & DataBinder.Eval(Container.DataItem, "POSentTo") & "&POID=" & DataBinder.Eval(Container.DataItem, "Purchase_Order_ID")%>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Purchase_Order_ID")%>);"
                                                            target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:BoundField DataField="Branch_Name" HeaderText="Property" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Comment" HeaderText="Subject" HeaderStyle-Wrap="false" ItemStyle-Width="15%" ItemStyle-Wrap="true"></asp:BoundField>
                                                <asp:BoundField DataField="Prepared_by_ID" HeaderText="Prepared By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Prepared_Date" HeaderText="Prepared Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy}" DataField="Delivery_Date" HeaderText="Delivery Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                                <asp:TemplateField HeaderText="Total Price" HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                    <FooterTemplate>
                                                        <%#String.Format("{0:#,##0.##}", ViewState("TotalAmount"))%>
                                                    </FooterTemplate>
                                                    <ItemTemplate>
                                                        <%#Container.DataItem("Currency") %>
                                                        <%#String.Format("{0:#,##0.##}", Container.DataItem("Total_Amount"))%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:BoundField DataField="Sent_By" HeaderText="Sent By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" DataField="Send_Date" HeaderText="Sent Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="IsSupplierApproved" HeaderText="Acceptance" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="SupplierApprovedDate" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" HeaderText="Acceptance Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Is_Closed_By" HeaderText="Closed By" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>
                                                <asp:BoundField DataField="Is_Closed_Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}" HeaderText="Closed Date" HeaderStyle-Wrap="false" ItemStyle-Wrap="false"></asp:BoundField>

                                            </Columns>
                                        </asp:GridView>
                                    </div>

                                    <!-- Accrued Button -->
                                    <div align="center" style="margin:0 auto;">
                                        <asp:Button ID="btnAccrued" runat="server" Text="Save Accruel"
                                            Visible="false" CssClass="hashoo-btn hashoo-btn-primary" />
                                    </div>

                                    <!-- Pagination -->
                                    <div class="d-flex justify-content-center mt-4 gap-2"
                                        style="margin-bottom:20px;">
                                        <asp:Button ID="btnFirst" runat="server" Text="First"
                                            CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="First" OnCommand="ChangePage"
                                            Visible="False" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="Previous"
                                            CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Previous" OnCommand="ChangePage"
                                            Visible="False" />
                                        <asp:Button ID="btnNext" runat="server" Text="Next"
                                            CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Next" OnCommand="ChangePage"
                                            Visible="False" />
                                        <asp:Button ID="btnLast" runat="server" Text="Last"
                                            CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Last" OnCommand="ChangePage"
                                            Visible="False" />
                                        <span class="ms-3 d-flex align-items-center text-dark fw-medium"
                                            style="font-size:16px;">
                                            <asp:Label ID="lblPageText1" runat="server" Visible="False"> Page </asp:Label>
                                            <asp:Label ID="lblCurrentPage" runat="server"
                                                CssClass="mx-1 text-primary" Visible="False"></asp:Label>
                                            <asp:Label ID="lblPageText2" runat="server" Visible="False"> of </asp:Label>
                                            <asp:Label ID="lbltotalPages" runat="server"
                                                CssClass="mx-1 text-primary" Visible="False"></asp:Label>
                                        </span>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

        </div>
    </div>

</asp:Content>
