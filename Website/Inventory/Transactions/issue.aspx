<%@ Page Language="vb" AutoEventWireup="false" CodeFile="issue.aspx.vb" Inherits="WebInventory_issue"
    MasterPageFile="~/MasterPage.master" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction" style="padding-top: 20px;">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Issue Note</h4>
                <p class="hashoo-page-subtitle">Manage inventory issue transactions</p>
            </div>

            <!-- Required Fields Notice -->
            <div class="row mb-2">
                <div class="col-12 text-end">
                    <span class="text-muted" style="font-size: 14px;"><span style="color: #dc3545;">*</span> Fields marked with asterisk are mandatory</span>
                </div>
            </div>

            <!-- Main Form Card -->
            <div class="row mb-3">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                <ContentTemplate>
                                    <!-- Success/Error Message -->
                                    <div id="dvMsgRow" runat="server" visible="false" style="display: none;">
                                        <div class="alert alert-info" role="alert" style="border-radius: 8px; padding: 15px 20px; margin-bottom: 25px;">
                                            <asp:Image ID="imgError" runat="server" Style="margin-right: 10px;" />
                                            <asp:Label ID="lblerror" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                    <asp:HiddenField ID="hdnIssuanceDepart" runat="server" />
                                    <asp:HiddenField ID="hdnOriginDepart" runat="server" />
                                    <asp:HiddenField ID="hdnReceiptID" runat="server" />
                                    <asp:HiddenField ID="hdnProperty_ID" runat="server" />
                                </ContentTemplate>
                            </asp:UpdatePanel>

                            <!-- Issue ID Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                        <asp:Label ID="lblTransactionId" runat="server" Text="Issue ID"></asp:Label>
                                    </label>
                                    <asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                        <ContentTemplate>
                                            <asp:TextBox ID="txtTransactionID" runat="server" ReadOnly="true" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvTransactionID" runat="server" CssClass="error"
                                                EnableClientScript="False" ControlToValidate="txtTransactionID" Display="Dynamic"
                                                ErrorMessage="Transaction ID is required!">*</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revTransactionID" runat="server" CssClass="error"
                                                EnableClientScript="False" ControlToValidate="txtTransactionID" Display="Dynamic"
                                                ErrorMessage="Only Numeric values allowed in Transaction ID!" ValidationExpression="\d+">*</asp:RegularExpressionValidator>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                        Transaction Type <span class="text-danger">*</span>
                                    </label>
                                    <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlDocumentID" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlDocumentID_SelectedIndexChanged" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvDocumentID" runat="server" CssClass="error" ControlToValidate="ddlDocumentID"
                                                Display="Dynamic" ErrorMessage="Document is required!">*</asp:RequiredFieldValidator>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Issue Date Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                        Issue Date <span class="text-danger">*</span>
                                    </label>
                                    <asp:UpdatePanel ID="Ajaxpanel16" runat="server">
                                        <ContentTemplate>
                                            <asp:HiddenField ID="hdnIssueDate" runat="server" Value="" />
                                            <asp:HiddenField ID="hdnIssueTime" runat="server" Value="" />
                                            <div style="display: flex; align-items: center; width: 90%;">
                                                <asp:TextBox ID="txtIssueDate" runat="server" CssClass="hashoo-form-control" Style="flex: 1;" MaxLength="10"></asp:TextBox>
                                                <asp:Image ID="imgIssueDate" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Style="cursor: pointer; margin-left: 8px;" />
                                            </div>
                                            <ajaxToolkit:CalendarExtender ID="ceIssueDate" CssClass="MyCalendar" runat="server"
                                                TargetControlID="txtIssueDate" Format="dd/MM/yyyy" PopupButtonID="imgIssueDate">
                                            </ajaxToolkit:CalendarExtender>
                                            <asp:RegularExpressionValidator ID="revIssueDate" runat="server" ValidationGroup="Save" CssClass="error"
                                                ControlToValidate="txtIssueDate" Display="Dynamic" ErrorMessage="Issue date is required as dd/mm/yyyy!"
                                                ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>
                                            <asp:RequiredFieldValidator ID="rfvIssueDate" runat="server" ValidationGroup="Save" CssClass="error" EnableClientScript="False"
                                                ControlToValidate="txtIssueDate" Display="Dynamic" ErrorMessage="Issue Date is required!">*</asp:RequiredFieldValidator>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lbtnReceiptRef" runat="server" Text="Receipt ID" Visible="false"></asp:Label>
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="Ajaxpanel20" runat="server">
                                        <ContentTemplate>
                                            <asp:TextBox ID="txtReceiptRef" runat="server" Text="0" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Hidden Fields Row -->
                            <div class="row mb-3">
                                <div class="col-12">
                                    <asp:UpdatePanel ID="Ajaxpanel13" runat="server">
                                        <ContentTemplate>
                                            <div style="display: none">
                                                <asp:TextBox ID="txtMRRRef" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtWarehouseID" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtIssue_Org_Type" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtRequired_For_ID" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtRequiredName" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtMealPeriod_ID" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                                <asp:TextBox ID="txtMealType_ID" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control"></asp:TextBox>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Issue Type and Store Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel17" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblIssueType" runat="server" Text="Issue Type" Visible="false" />
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlIssueTypeID" runat="server" AutoPostBack="True" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel12" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblWarehouse" runat="server" Text="Store" Visible="false" />
                                                <span id="spnWarehouse" visible="false" runat="server" class="text-danger">*</span>
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="Ajaxpanel9" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlWarehouseID" runat="server" Visible="false" Enabled="false" AutoPostBack="true" OnSelectedIndexChanged="ddlWarehouseID_SelectedIndexChanged" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvWarehouseID" runat="server" CssClass="error"
                                                ControlToValidate="ddlWarehouseID" ValidationGroup="Search" Display="Dynamic" ErrorMessage="Store is required!"
                                                Enabled="False"></asp:RequiredFieldValidator>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Origin Department and Segment Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel22" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblOriginDepart" runat="server" Visible="false" />
                                                <span id="spnOriginDepart" visible="false" runat="server" class="text-danger">*</span>
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="UpdatePanel23" runat="server">
                                        <ContentTemplate>
                                            <asp:TextBox ID="txtOriginDepart" runat="server" AutoPostBack="true" OnTextChanged="txtOriginDepart_TextChanged" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvOriginDepart" runat="server" CssClass="error"
                                                ControlToValidate="txtOriginDepart" Display="Dynamic" ValidationGroup="Search" ErrorMessage="From Department is required!"
                                                Enabled="False"></asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="aceOriginDepart" runat="server" ServiceMethod="GetOriginDepartList"
                                                TargetControlID="txtOriginDepart" CompletionListElementID="Div3" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOriginDepart">
                                            </asp:AutoCompleteExtender>
                                            <div id="Div3"></div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel18" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblMealPeriod" runat="server" Text="Segment" Visible="false" Enabled="false" />
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="UpdatePanel19" runat="server">
                                        <ContentTemplate>
                                            <div style="display: flex; gap: 10px; width: 90%;">
                                                <asp:DropDownList ID="ddlMealPeriod" runat="server" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="flex: 1;">
                                                </asp:DropDownList>
                                                <asp:DropDownList ID="ddlMealType" runat="server" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="flex: 1;">
                                                </asp:DropDownList>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Issuance Department Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel13" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblIssuanceDepart" runat="server" Visible="false" />
                                                <span id="spnIssuanceDepart" visible="false" runat="server" class="text-danger">*</span>
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="UpdatePanel21" runat="server">
                                        <ContentTemplate>
                                            <asp:TextBox ID="txtIssuanceDepart" runat="server" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvIssuanceDepart" runat="server" CssClass="error"
                                                ControlToValidate="txtIssuanceDepart" Display="Dynamic" ValidationGroup="Search" ErrorMessage="Issue To is required."
                                                Enabled="False"></asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="aceIssuanceDepart" runat="server" ServiceMethod="GetIssuanceDepartList"
                                                TargetControlID="txtIssuanceDepart" CompletionListElementID="Div2" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedIssuanceDepart">
                                            </asp:AutoCompleteExtender>
                                            <div id="Div2"></div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <!-- Empty column for alignment -->
                                </div>
                            </div>

                            <!-- Receipt ID and Expenditure Type Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel25" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblReceiptID" runat="server" Text="Receipt ID" Visible="false" />
                                                <span id="spnReceiptID" visible="false" runat="server" class="text-danger">*</span>
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="UpdatePanel26" runat="server">
                                        <ContentTemplate>
                                            <asp:TextBox ID="txtReceiptID" runat="server" AutoPostBack="true" OnTextChanged="txtReceiptID_TextChanged" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvreceiptID" runat="server" CssClass="error"
                                                ControlToValidate="txtReceiptID" Display="Dynamic" ValidationGroup="Search" ErrorMessage="Receipt ID is required."
                                                Enabled="False"></asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="sceReceiptID" runat="server" ServiceMethod="GetReceiptList"
                                                TargetControlID="txtReceiptID" CompletionListElementID="Div4" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedReceiptList">
                                            </asp:AutoCompleteExtender>
                                            <div id="Div4"></div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel14" runat="server">
                                        <ContentTemplate>
                                            <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">
                                                <asp:Label ID="lblExpenseTupe" runat="server" Text="Expenditure Type" Visible="false" />
                                            </label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <asp:UpdatePanel ID="UpdatePanel24" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlExpenseType" runat="server" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                            <!-- Site Dropdown Row -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <asp:UpdatePanel ID="UpdatePanel15" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlSite" runat="server" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;">
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>


            <asp:UpdatePanel ID="UpdatePanel16" runat="server">
                <ContentTemplate>
                    <ajaxToolkit:CollapsiblePanelExtender ID="CollapsiblePanelExtender1" runat="server"
                        CollapseControlID="pnlCollapsible_SourceDetail" ExpandControlID="pnlCollapsible_SourceDetail"
                        TargetControlID="pnlSourceDetail" ImageControlID="ImgSourceDetail" Enabled="true"
                        ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                        Collapsed="False" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                    </ajaxToolkit:CollapsiblePanelExtender>

                    <!-- Issue Request Detail Section -->
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="hashoo-card">
                                <div class="hashoo-card-header" style="cursor: pointer; background-color: #f8f9fa; border-bottom: 1px solid #dee2e6; padding: 12px 20px;">
                                    <asp:Panel ID="pnlCollapsible_SourceDetail" runat="server" CssClass="d-flex align-items-center">
                                        <asp:Image ID="ImgSourceDetail" runat="server" ImageAlign="AbsMiddle" Style="margin-right: 10px;" />
                                        <span style="font-weight: 600; color: #495057;">Issue Request Detail</span>
                                    </asp:Panel>
                                </div>
                                <asp:Panel ID="pnlSourceDetail" runat="server">
                                    <div class="hashoo-card-body">
                                        <div id="DivHiddenIssueRequest" style="margin-bottom: 15px; max-height: 400px; overflow-y: auto; overflow-x: hidden; border: 1px solid #dee2e6; border-radius: 4px;">
                                            <asp:GridView ID="gvIssueRequestSourceDetail" runat="server" ShowFooter="True" AutoGenerateColumns="false"
                                                AutoGenerateSelectButton="false" DataKeyNames="Transaction_ID" AllowPaging="false" SkinID="WithOutPaging"
                                                CssClass="table table-hover hashoo-grid mb-0" GridLines="None">
                                                <HeaderStyle CssClass="hashoo-grid-header" />
                                                <RowStyle CssClass="hashoo-grid-row" />
                                                <AlternatingRowStyle CssClass="hashoo-grid-alt-row" />
                                                <Columns>
                                                    <asp:TemplateField HeaderText="Select">
                                                        <ItemTemplate>
                                                            <asp:RadioButton ID="rbtselect" runat="server" onclick="CheckOtherIsCheckedByGVID(this);" Checked='<%# Eval("Checked")%>'></asp:RadioButton>
                                                            <div style="display: none;">
                                                                <table>
                                                                    <asp:Label ID="lblTransaction_ID" Text='<%# Eval("Transaction_ID")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblWarehouse_ID" Text='<%# Eval("Warehouse_ID")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblRequired_For_Type" Text='<%# Eval("Required_For_Type")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblRequired_For_ID" Text='<%# Eval("Required_For_ID")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblRequiredName" Text='<%# Eval("RequiredName")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblMealPeriod_ID" Text='<%# Eval("Meal_Period_ID")%>' runat="server"></asp:Label>
                                                                    <asp:Label ID="lblMealType_ID" Text='<%# Eval("Meal_Type_ID")%>' runat="server"></asp:Label>
                                                                </table>
                                                            </div>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="IR ID">
                                                        <ItemTemplate>
                                                            <a href='<%# "mrrBS.aspx?OperationMode=Edit&SentTo="+ User.Identity.Name +"&IRRID=" + DataBinder.Eval(Container.DataItem,"Issue_Request_ID").ToString %>'
                                                                onclick='<%# "javascript:GetItem(this," + DataBinder.Eval(Container.DataItem, "Transaction_ID").ToString() + ");" %>' target="_blank">
                                                                <%# DataBinder.Eval(Container.DataItem, "Transaction_ID").ToString%>
                                                            </a>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Property">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Branch_Name")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Department">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Name")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Prepared By">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Make_ID")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Prepared Date">
                                                        <ItemTemplate>
                                                            <%#String.Format("{0:dd/MM/yyyy hh:mm tt}", Container.DataItem("Make_Date"))%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Created Date" Visible="false">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Make_Date")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>


                                                    <asp:TemplateField HeaderText="Store">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Warehouse_Name")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Warehouse_ID" Visible="false">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Warehouse_ID")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Required For Type" Visible="false">
                                                        <ItemTemplate>
                                                            <%#Container.DataItem("Required_For_Type")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                        <!-- Add Item Button for Issue Request -->
                                        <div class="text-center" style="padding: 10px 0 15px 0;">
                                            <asp:UpdatePanel ID="UpdatePanel20" runat="server">
                                                <ContentTemplate>
                                                    <asp:Button ID="btnLoadItems" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item"
                                                        Visible="false" Style="min-width: 120px; padding: 8px 20px;"></asp:Button>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
            <asp:UpdatePanel ID="UpdatePanel134" runat="server">
                <ContentTemplate>

                    <div style="display: none">
                        <asp:TextBox ID="txtOpeningStock" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                        <asp:TextBox ID="txtStockQty" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Item Search Section -->
            <asp:UpdatePanel ID="UpdatePanel143" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">
                                    <!-- Item Search Row 1 -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <asp:HiddenField ID="hdnItemSearch" runat="server" />
                                            <label class="form-label fw-bold text-dark" style="display: inline-block; margin-right: 10px;">
                                                <asp:Label ID="lblAddItem" Visible="false" runat="server" Text="Search Item"></asp:Label>
                                            </label>
                                            <span id="spnItemSearch" visible="false" runat="server" class="text-danger">*</span>
                                            <asp:TextBox ID="txtItemSearch" Visible="false" AutoPostBack="true" placeholder="Search by Item Name" runat="server" CssClass="hashoo-form-control" Style="width: 500px; display: inline-block; margin: 0 10px;" OnTextChanged="txtItemSearch_TextChanged"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvItemSearch" runat="server" CssClass="error"
                                                ControlToValidate="txtItemSearch" Display="Dynamic" ValidationGroup="Search" ErrorMessage="Item Search is required."
                                                Enabled="False"></asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="aceItemSearch" runat="server" ServiceMethod="GetItemName"
                                                TargetControlID="txtItemSearch" CompletionListElementID="DivItemSearch" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="500" UseContextKey="false" OnClientItemSelected="SelectedItemCode">
                                            </asp:AutoCompleteExtender>
                                            <div id="DivItemSearch"></div>
                                            <asp:Button ID="btnSearchItem" OnClick="btnSearchItem_Click" Visible="false" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item" Style="padding: 8px 20px; display: inline-block;" />
                                        </div>
                                    </div>

                                    <!-- Item Search Row 2 (PR Search) -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <asp:HiddenField ID="hdnItemPRSearch" runat="server" />
                                            <label class="form-label fw-bold text-dark" style="display: inline-block; margin-right: 10px;">
                                                <asp:Label ID="lblAddPRItem" Visible="false" runat="server" Text="Search Item"></asp:Label>
                                            </label>
                                            <span id="Span1" visible="false" runat="server" class="text-danger">*</span>
                                            <asp:TextBox ID="txtItemPRSearch" Visible="false" AutoPostBack="true" placeholder="Search by Item Name" runat="server" CssClass="hashoo-form-control" Style="width: 500px; display: inline-block; margin: 0 10px;" OnTextChanged="txtItemPRSearch_TextChanged"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvItemPRSearch" runat="server" CssClass="error"
                                                ControlToValidate="txtItemPRSearch" Display="Dynamic" ValidationGroup="Search" ErrorMessage="Item Search is required."
                                                Enabled="False">
                                            </asp:RequiredFieldValidator>
                                            <asp:AutoCompleteExtender ID="aceItemPRSearch" runat="server" ServiceMethod="GetPRItemName"
                                                TargetControlID="txtItemPRSearch" CompletionListElementID="DivItemPRSearch" CompletionInterval="0"
                                                EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                CompletionSetCount="500" UseContextKey="false" OnClientItemSelected="SelectedItemPRCode">
                                            </asp:AutoCompleteExtender>
                                            <div id="DivItemPRSearch"></div>
                                            <asp:Button ID="btnSearchPRItem" OnClick="btnSearchPRItem_Click" Visible="false" runat="server" CssClass="hashoo-btn hashoo-btn-primary" Text="Add Item" Style="padding: 8px 20px; display: inline-block;" />
                                        </div>
                                    </div>

                                    <!-- Stock Information Row -->
                                    <div class="row mb-3">
                                        <div class="col-12">
                                            <div style="display: flex; align-items: center; gap: 20px; flex-wrap: wrap;">
                                                <div>
                                                    <label class="form-label text-dark" style="display: inline-block; margin-right: 5px;">
                                                        <asp:Label ID="lblOpeningQty" Visible="false" runat="server" Text="Opening Qty "></asp:Label>
                                                    </label>
                                                    <asp:Label ID="lblnopqty" Visible="true" runat="server" Font-Bold="true" Style="display: inline-block; min-width: 75px;"></asp:Label>
                                                </div>
                                                <div>
                                                    <label class="form-label text-dark" style="display: inline-block; margin-right: 5px;">
                                                        <asp:Label ID="lblStockQty" Visible="false" runat="server" Text="Issued Qty "></asp:Label>
                                                    </label>
                                                    <asp:Label ID="lblnQty" Visible="true" runat="server" Font-Bold="true" Style="display: inline-block; min-width: 75px;"></asp:Label>
                                                </div>
                                                <div>
                                                    <asp:Label ID="lblRecQty" Visible="false" runat="server"></asp:Label>
                                                    <asp:Label ID="lblTolRecQty" Visible="true" runat="server" Font-Bold="true" Style="display: inline-block; min-width: 75px;"></asp:Label>
                                                </div>
                                                <div>
                                                    <label class="form-label text-dark" style="display: inline-block; margin-right: 5px;">
                                                        <asp:Label ID="lblMeasurementType" Visible="false" runat="server" Text="UoM "></asp:Label>
                                                    </label>
                                                    <asp:Label ID="lblUoM" Visible="true" runat="server" Font-Bold="true" Style="display: inline-block; min-width: 100px;"></asp:Label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Transfer Quantity Row -->
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-dark" style="display: inline-block; margin-right: 10px;">
                                                <asp:Label ID="lbltranfQty" Visible="false" Text="Transfer Qty" runat="server"></asp:Label>
                                            </label>
                                            <asp:TextBox ID="txtTransfertqty" Visible="false" runat="server" CssClass="hashoo-form-control" Style="width: 200px; display: inline-block;"></asp:TextBox>
                                            <asp:FilteredTextBoxExtender ID="fteTransfertqty" runat="server" TargetControlID="txtTransfertqty"
                                                FilterType="Custom" ValidChars=".0123456789" />
                                        </div>
                                    </div>

                                    <%--<div class="row mb-3">
                                    <div class="col-12">
                                        <asp:Label ID="lblPRStockQty" Visible="false" runat="server" Text="Stock Qty "></asp:Label>
                                        <asp:Label ID="lblPRQty" Visible="false" runat="server" Font-Bold="true" Width="75px"></asp:Label>
                                        <asp:Label ID="lblPRUOM" Visible="false" runat="server" Text="UoM "></asp:Label>
                                        <asp:Label ID="lblPRUOMName" Visible="false" runat="server" Font-Bold="true" Width="100px"></asp:Label>
                                    </div>
                                </div>
                                <div class="row mb-3">
                                    <div class="col-12">
                                        <asp:Label ID="lblIssuePRQty" Visible="false" Text="Issue Qty" runat="server"></asp:Label>
                                        <asp:TextBox ID="txtIssuePRQuantity" Width="100px" Visible="false" SkinID="text-small" runat="server"></asp:TextBox>
                                        <asp:FilteredTextBoxExtender ID="ftePRIssueQty" runat="server" TargetControlID="txtIssuePRQuantity"
                                            FilterType="Custom" ValidChars=".0123456789" />
                                    </div>
                                </div>--%>
                                </div>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Add Item Button -->
            <div class="row mb-3">
                <div class="col-12 text-center">
                    <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                        <ContentTemplate>
                            <asp:Button ID="btnAddItem" AccessKey="I" runat="server" CssClass="hashoo-btn hashoo-btn-success" Text="Add Item" Style="min-width: 150px; padding: 10px 30px;"></asp:Button>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>

            <!-- Issue Detail Tabs -->
            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body" style="padding: 0;">
                                    <asp:TabContainer ID="TabIssue" runat="server" ActiveTabIndex="0" ScrollBars="Auto"
                                        CssClass="yui">
                                        <asp:TabPanel runat="server" ID="tabIssueDetail" HeaderText="Issue Detail">
                                            <ContentTemplate>
                                                <asp:DataGrid ID="dgIssueDetail" runat="server" PageSize="25" AutoGenerateColumns="False"
                                                    DataKeyField="UniqueID" ShowFooter="True">
                                                    <Columns>

                                                        <asp:TemplateColumn>

                                                            <ItemTemplate>
                                                                <asp:LinkButton ID="btnDel" Text="Delete" runat="server" CommandName="Delete"></asp:LinkButton>
                                                            </ItemTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="S.No.">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("SNo")%>
                                                            </ItemTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Item ID">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Item_ID") %>
                                                            </ItemTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Item / Article Name">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Item Name") %>
                                                            </ItemTemplate>

                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Description">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Description") %>
                                                            </ItemTemplate>

                                                            <EditItemTemplate>
                                                                <asp:TextBox ID="Edit_Description" MaxLength="255" runat="server" Text='<%# Container.DataItem("Description")%>'></asp:TextBox>
                                                            </EditItemTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Serial No.">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Serial_No") %>
                                                            </ItemTemplate>

                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Stock in Hand">
                                                            <ItemTemplate>
                                                                <center>
                                                <%# String.Format("{0:0.##}", Container.DataItem("Available_Quantity"))%>
                                            </center>
                                                            </ItemTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Issue Qty">
                                                            <ItemTemplate>
                                                                <%# String.Format("{0:0.##}", Container.DataItem("Quantity"))%>
                                                                <%#  Container.DataItem("Measurement_Type") %>
                                                            </ItemTemplate>

                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Unit Price">
                                                            <ItemTemplate>
                                                                <%#String.Format("{0:N2}", Container.DataItem("UnitPrice"))%>
                                                            </ItemTemplate>
                                                            <%--<FooterTemplate>
                                            <asp:TextBox ID="Add_UnitPrice" runat="server" Text="0.00" MaxLength="10" SkinID="small-textboxNumeric"></asp:TextBox>
                                            <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2Add_UnitPrice" runat="server"
                                                TargetControlID="Add_UnitPrice" FilterType="Custom" ValidChars=".0123456789" />
                                        </FooterTemplate>--%>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Total Price">
                                                            <ItemTemplate>
                                                                <%# String.Format("{0:N2}", Container.DataItem("Total_Value"))%>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <b><%# String.Format("{0:N2}", ViewState("IssueTotal"))%></b>
                                                            </FooterTemplate>
                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Nature" Visible="false">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Nature") %>
                                                            </ItemTemplate>


                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Status" Visible="false">
                                                            <ItemTemplate>
                                                                <%#  Container.DataItem("Status") %>
                                                            </ItemTemplate>

                                                        </asp:TemplateColumn>
                                                        <asp:TemplateColumn HeaderText="Type" Visible="false">
                                                            <ItemTemplate>
                                                                <%#Container.DataItem("Type")%>
                                                            </ItemTemplate>

                                                            <EditItemTemplate>
                                                                <asp:DropDownList runat="server" ID="Edit_Type" DataValueField="Type_ID" SkinID="WithOutJquery"
                                                                    DataTextField="Type" DataSource='<%#fillddlItemType()%>' SelectedValue='<%# Container.DataItem("Type")%>' />
                                                            </EditItemTemplate>
                                                        </asp:TemplateColumn>
                                                    </Columns>
                                                </asp:DataGrid>
                                            </ContentTemplate>
                                        </asp:TabPanel>
                                        <asp:TabPanel runat="server" ID="tabMRRDetail" HeaderText="IR Detail">
                                            <ContentTemplate>
                                                <asp:ListView ID="lvIssueTemplate" runat="server">
                                                    <LayoutTemplate>
                                                        <table id="Table2" runat="server" border="0" width="100%">
                                                            <tr id="Tr1" runat="server">
                                                                <td id="Td1" runat="server">
                                                                    <table id="itemPlaceholderContainer" runat="server" cellspacing="0" cellpadding="5"
                                                                        width="100%">
                                                                        <tr id="Tr2" runat="server" class="Header-Class">
                                                                            <th></th>
                                                                            <th>S. No.
                                                                            </th>
                                                                            <th>Item ID
                                                                            </th>
                                                                            <th style="width: 150px">Item / Article Name
                                                                            </th>
                                                                            <th>Request Quantity
                                                                            </th>

                                                                        </tr>
                                                                        <tr id="itemPlaceholder" runat="server">
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </LayoutTemplate>
                                                    <ItemTemplate>
                                                        <tr class='<%# iif(Container.DataItemIndex Mod 2=0,"Row-Class","Alternet-Row-Class") %>'>
                                                            <td>
                                                                <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Detail" CommandArgument='<%# eval("ID") %>' />
                                                            </td>
                                                            <td>
                                                                <%#Eval("SNO")%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblItemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                            </td>
                                                            <td>
                                                                <%#Eval("Name")%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblMRRQuantity" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Quantity"))%>'></asp:Label>
                                                                <%#Eval("Measurement_Type")%>
                                                            </td>

                                                        </tr>
                                                    </ItemTemplate>
                                                    <EditItemTemplate>
                                                        <tr class="Alternet-Row-Class">
                                                            <td></td>
                                                            <td>
                                                                <%#Eval("SNO")%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblItemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                            </td>
                                                            <td>
                                                                <%#Eval("Name")%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblMRRQuantity" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Quantity"))%>'></asp:Label>
                                                            </td>

                                                        </tr>
                                                        <tr class="rowstyle">
                                                            <td colspan="9">
                                                                <table class="tbl-content-cms">
                                                                    <tr>
                                                                        <td colspan="4"></td>
                                                                    </tr>
                                                                    <tr>
                                                            </td>
                                                            <td width="100px"></td>

                                                        </tr>

                                                        <tr>
                                                            <td>Available Quantity in Stock
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblCurrentBalanceQuantity" runat="server" Text="0"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>Remaining Quantity as per IR
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblQuantityRequired" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Quantity"))%>'
                                                                    CssClass="textBoxRight" Width="95px"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>Issue Quantity
                                                            </td>
                                                            <td>
                                                                <asp:TextBox ID="txtIssueQuantity" MaxLength="10" runat="server" Text="0" SkinID="small-textboxNumeric" />

                                                                <asp:RegularExpressionValidator ID="revItemQuantityEdit" runat="server" CssClass="error" ValidationGroup="lvIssueTemplate" ErrorMessage="Quantity can't have more than 2 decimal places"
                                                                    ControlToValidate="txtIssueQuantity" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>
                                                                <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtIssueQuantity"
                                                                    FilterType="Custom" ValidChars=".0123456789" />
                                                            </td>

                                                            <td rowspan="6">
                                                                <div style="width: 400px; height: 150px; overflow-x: hidden; overflow-y: auto; border: solid 0px #CCCCCC;">
                                                                    <asp:GridView ID="gvSerials" runat="server" AutoGenerateColumns="false">
                                                                        <Columns>
                                                                            <asp:TemplateField>
                                                                                <ItemTemplate>
                                                                                    <asp:CheckBox runat="server" ID="chkSerial" OnCheckedChanged="chkSerial_CheckedChanged"
                                                                                        AutoPostBack="true" />
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>

                                                                            <asp:TemplateField HeaderText="Serial No.">
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblSerialNo" runat="server" Text='<%# Eval("Serial_No") %>'></asp:Label>
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>

                                                                        </Columns>
                                                                    </asp:GridView>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td></td>
                                                            <td>
                                                                <asp:TextBox ID="txtUnitPrice" Visible="false" runat="server" MaxLength="10" Text="0.00"></asp:TextBox>
                                                                <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender1txtUnitPrice" runat="server"
                                                                    TargetControlID="txtUnitPrice" FilterType="Custom" ValidChars=".0123456789" />
                                                                <br />
                                                                <asp:Label ID="lblQuantityError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td></td>
                                                            <td colspan="4">
                                                                <asp:Button ID="UpdateButton" runat="server" CommandName="Update" CommandArgument='<%#  Eval("Item_ID") %>'
                                                                    Text="Add" />
                                                                <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" CausesValidation="false"
                                                                    Text="Cancel" />
                                                            </td>
                                                        </tr>
                                                        </table> </td> </tr>
                                                    </EditItemTemplate>
                                                </asp:ListView>
                                            </ContentTemplate>
                                        </asp:TabPanel>

                                        <asp:TabPanel runat="server" Visible="false" HeaderText="Costing" ID="tabPanelFinancialSummary">
                                            <ContentTemplate>
                                                <asp:ListView ID="lvFinancialSummary" runat="server" Visible="false">
                                                    <LayoutTemplate>
                                                        <table id="Table2" runat="server" border="0" width="100%">
                                                            <tr id="Tr1" runat="server">
                                                                <td id="Td1" runat="server">
                                                                    <table id="itemPlaceholderContainer" runat="server" class="tablestyle" cellspacing="0"
                                                                        width="100%">
                                                                        <tr id="Tr2" runat="server" class="Header-Class">
                                                                            <th></th>
                                                                            <th style="width: 60px">Item ID
                                                                            </th>
                                                                            <th style="width: 200px">Item / Article Name
                                                                            </th>
                                                                            <th>Issue Quantity
                                                                            </th>

                                                                            <th>Unit Price
                                                                            </th>
                                                                        </tr>
                                                                        <tr id="itemPlaceholder" runat="server">
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </LayoutTemplate>
                                                    <ItemTemplate>
                                                        <tr class='<%# iif(Container.DataItemIndex Mod 2=0,"Row-Class","Alternet-Row-Class") %>'>
                                                            <td>
                                                                <asp:Button ID="btnAdd" runat="server" CommandName="AddItem" Text="Update" CommandArgument='<%# eval("Item_ID") %>' />
                                                            </td>
                                                            <td>
                                                                <%#Eval("Item_ID")%>
                                                            </td>
                                                            <td>
                                                                <%#Eval("Name")%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblIssueQuantity" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Issue_Quantity"))%>'></asp:Label>
                                                            </td>
                                                            </td>
                                         
                                        <td>
                                            <asp:TextBox ID="txtUnitPriceCosting" SkinID="small-textboxNumeric" runat="server"
                                                Text="0.00"></asp:TextBox>
                                            <asp:FilteredTextBoxExtender ID="FilteredTextBoxExtender2txtUnitPriceCosting" runat="server"
                                                TargetControlID="txtUnitPriceCosting" FilterType="Custom" ValidChars=".0123456789" />
                                        </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <EmptyItemTemplate>
                                                        There is no item in the Receipt list
                                                    </EmptyItemTemplate>
                                                </asp:ListView>
                                            </ContentTemplate>
                                        </asp:TabPanel>

                                    </asp:TabContainer>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>

            <!-- Average Price Update Button -->
            <div class="row mb-3">
                <div class="col-12 text-center">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <asp:Button ID="btnAvgUnitPrice" AccessKey="A" runat="server" CssClass="hashoo-btn hashoo-btn-info" Text="Update Average Price"
                                Style="min-width: 180px; padding: 10px 30px;"></asp:Button>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>

            <!-- Approval Section -->
            <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_Signatories"
                ExpandControlID="pnlCollapsible_Signatories" TargetControlID="pnlSignatories"
                ImageControlID="pnlCollapsible_Signatories_Image1" Enabled="true" ExpandDirection="Vertical"
                ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
            </ajaxToolkit:CollapsiblePanelExtender>

            <div class="row mb-3">
                <div class="col-12">
                    <div class="hashoo-card">
                        <div class="hashoo-card-header" style="cursor: pointer; background-color: #f8f9fa; border-bottom: 1px solid #dee2e6; padding: 12px 20px;">
                            <asp:Panel ID="pnlCollapsible_Signatories" runat="server" CssClass="d-flex align-items-center">
                                <asp:Image ID="pnlCollapsible_Signatories_Image1" runat="server" ImageAlign="AbsMiddle" Style="margin-right: 10px;" />
                                <span style="font-weight: 600; color: #495057;">Approval</span>
                            </asp:Panel>
                        </div>
                        <asp:Panel ID="pnlSignatories" runat="server">
                            <div class="hashoo-card-body">
                                <!-- Prepared By Row -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">Prepared By</label>
                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtPreparedBy" runat="server" MaxLength="30" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">Prepared Date</label>
                                        <asp:UpdatePanel ID="UpdatePanel410" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtPreparedDate" runat="server" MaxLength="10" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator
                                                ID="revPreparedDate" runat="server" CssClass="error" EnableClientScript="False"
                                                ControlToValidate="txtPreparedDate" Display="Dynamic" ErrorMessage="Date is required as dd/mm/yyyy!"
                                                ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>--%>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Received By Row -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtReceivedBy" runat="server" MaxLength="30" ReadOnly="True" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                    <div class="col-md-6">
                                        <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtReceivedDate" runat="server" MaxLength="10" ReadOnly="True" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                                <asp:CheckBox ID="chkReceivedByApproved" runat="server" Text="Approved" Visible="false" CssClass="form-check-input" Style="margin-top: 10px;"></asp:CheckBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Checked By Row -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">Checked By</label>
                                        <asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtCheckedBy" runat="server" MaxLength="30" ReadOnly="True" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">Checked Date</label>
                                        <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtCheckedDate" runat="server" MaxLength="10" ReadOnly="True" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                                <asp:UpdatePanel ID="UpdatePanel46" runat="server">
                                                    <ContentTemplate>
                                                        <asp:CheckBox ID="chkClosed" Enabled="false" Visible="false" Text="Close IR" runat="server" CssClass="form-check-input" Style="margin-top: 10px;"></asp:CheckBox>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                                <div style="display: none">
                                                    <asp:CheckBox ID="chkCheckedByApproved" Checked="true" runat="server" Text="Approved"></asp:CheckBox>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Approve2 By Row -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <asp:UpdatePanel ID="UpdatePanel10" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtApprove2By" runat="server" MaxLength="30" ReadOnly="True" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                    <div class="col-md-6">
                                        <asp:UpdatePanel ID="UpdatePanel11" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtApprove2Date" runat="server" MaxLength="10" ReadOnly="True" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                                <asp:CheckBox ID="chkApprove2ByApproved" runat="server" Text="Approved" Visible="false" CssClass="form-check-input" Style="margin-top: 10px;"></asp:CheckBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Send To Row -->
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <asp:UpdatePanel ID="Ajaxpanel4" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtSendTo" runat="server" AutoPostBack="True" Visible="false" CssClass="hashoo-form-control" Style="width: 90%; display: block;"></asp:TextBox>
                                                <asp:AutoCompleteExtender ID="aceAB" TargetControlID="txtSendTo" ServiceMethod="GetEmployeeList"
                                                    CompletionListElementID="AutoCompleteMyElement2" CompletionInterval="0" EnableCaching="True"
                                                    MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                    CompletionListCssClass="CompletionListCssClass" CompletionListItemCssClass="CompletionListItemCssClass"
                                                    CompletionSetCount="1000" OnClientItemSelected="IAmSelectedSendTo" runat="server"
                                                    UseContextKey="True">
                                                </asp:AutoCompleteExtender>
                                                <div id="Div1"></div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Sending Reason Row -->
                                <div class="row mb-3">
                                    <div class="col-12">
                                        <asp:UpdatePanel ID="Ajaxpanel21" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtSendingReason" runat="server" TextMode="MultiLine" Rows="1" ReadOnly="True" Visible="false" CssClass="hashoo-form-control" Style="width: 100%;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Comments Row -->
                                <div class="row mb-3">
                                    <div class="col-12">
                                        <label class="form-label fw-bold text-dark" style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;">Comments</label>
                                        <asp:UpdatePanel ID="Ajaxpanel22" runat="server">
                                            <ContentTemplate>
                                                <asp:TextBox ID="txtSendingReasonEdit" runat="server" TextMode="MultiLine" Rows="3" CssClass="hashoo-form-control" Style="width: 100%;"></asp:TextBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Validation Summary Row -->
                                <div class="row mb-3">
                                    <div class="col-12 text-center">
                                        <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                            <ContentTemplate>
                                                <asp:ValidationSummary ID="vsIssue" ShowSummary="false" runat="server" CssClass="error"
                                                    ShowMessageBox="True"></asp:ValidationSummary>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>

                                <!-- Action Buttons Row -->
                                <div class="row">
                                    <div class="col-12 text-center" style="padding: 20px 0;">

                                        <asp:UpdatePanel ID="Ajaxpanel18" runat="server">
                                            <ContentTemplate>

                                                <asp:Button
                                                    ID="btnSave"
                                                    AccessKey="S"
                                                    runat="server"
                                                    CssClass="hashoo-btn hashoo-btn-primary"
                                                    Text="Save"
                                                    Style="min-width: 160px; height: 45px; padding: 10px 30px; margin: 0 5px; font-size: 15px !important; font-weight: 600 !important; line-height: 23px !important; display: inline-block; text-align: center; vertical-align: middle; white-space: nowrap; box-sizing: border-box;"></asp:Button>

                                            </ContentTemplate>
                                        </asp:UpdatePanel>

                                    </div>
                                </div>

                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>

        </div>
        <!-- /.hashoo-container -->
    </div>
    <!-- /.hashoo-main-content -->

    <%-- </script>--%>
    <script language="javascript" type="text/javascript">
        function NavigatePage() {
            window.location.href = 'javascript:history.go(-1)';
        }
        function NewPage() {
            var queryString;
            queryString = window.location.toString() + "/phforminprocess.jsp?PHFRef=" + document.forms["frmReceipt"].item["ddlPHFRef"]

            window.open(queryString, '', 'left=215,top=190,height=500,width=400,resizable=no,scrollbars');
        }

        function IAmSelected(source, eventArgs) {

            document.getElementById('ctl00_BodyContentPlaceHolder_dgIssueDetail_ctl03_hdnItemCode').value = eventArgs.get_value();

        }
        function ServiceSelected(source, eventArgs) {


            document.getElementById('ctl00_BodyContentPlaceHolder_hdnServiceCode').value = eventArgs.get_value();

        }

    </script>
    <script type="text/javascript">
        function IAmSelectedSendTo(source, eventArgs) {
            source._element.value = source._element.value.substring(source._element.value.indexOf('|', 0) + 2);
        }



        function onclickChkTrunsactionID(s, e) {

            var GetHideValue = $("#<%=txtMRRRef.ClientID%>").val();
            var GetWarehouseID = $("#<%=txtWarehouseID.ClientID%>").val();
            var GettxtIssue_Org_Type = $("#<%=txtIssue_Org_Type.ClientID%>").val();
            var lblRequired_For_ID = $("#<%=txtRequired_For_ID.ClientID%>").val();
            var lblReq_Name = $("#<%=txtRequiredName.ClientID%>").val();
            var lblMealPeriod_ID = $("#<%=txtMealPeriod_ID.ClientID%>").val();
            var lblMealType_ID = $("#<%=txtMealType_ID.ClientID%>").val();
            if (s.checked == true) {
                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                var warehouse_ID = s.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
                var org_Type = s.parentNode.parentNode.getElementsByTagName("span")[2].innerHTML;
                var tRequired_For_ID = s.parentNode.parentNode.getElementsByTagName("span")[3].innerHTML;
                var tRequired_For_Name = s.parentNode.parentNode.getElementsByTagName("span")[4].innerHTML;
                var Meal_Period_ID = s.parentNode.parentNode.getElementsByTagName("span")[5].innerHTML;
                var Meal_Type_ID = s.parentNode.parentNode.getElementsByTagName("span")[6].innerHTML;
                if (GetHideValue != "") {

                    $("#<%=txtMRRRef.ClientID%>").val(GetSelectedValue);
                    $("#<%=txtWarehouseID.ClientID%>").val(warehouse_ID);
                    $("#<%=txtIssue_Org_Type.ClientID%>").val(org_Type);
                    $("#<%=txtRequired_For_ID.ClientID%>").val(tRequired_For_ID);
                    $("#<%=txtRequiredName.ClientID%>").val(tRequired_For_Name);
                    $("#<%=txtMealPeriod_ID.ClientID%>").val(Meal_Period_ID);
                    $("#<%=txtMealType_ID.ClientID%>").val(Meal_Type_ID);
                }
                else {
                    $("#<%=txtMRRRef.ClientID%>").val(GetSelectedValue)
                    $("#<%=txtWarehouseID.ClientID%>").val(warehouse_ID);
                    $("#<%=txtIssue_Org_Type.ClientID%>").val(org_Type);
                    $("#<%=txtRequired_For_ID.ClientID%>").val(tRequired_For_ID);
                    $("#<%=txtRequiredName.ClientID%>").val(tRequired_For_Name);
                    $("#<%=txtMealPeriod_ID.ClientID%>").val(Meal_Period_ID);
                    $("#<%=txtMealType_ID.ClientID%>").val(Meal_Type_ID);
                }
            }
            else if (s.checked == false) {

                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                var warehouse_ID = s.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
                var org_Type = s.parentNode.parentNode.getElementsByTagName("span")[2].innerHTML;
                var lblRequiredID = s.parentNode.parentNode.getElementsByTagName("span")[3].innerHTML;
                var tRequired_For_Name = s.parentNode.parentNode.getElementsByTagName("span")[4].innerHTML;
                var Meal_Period_ID = s.parentNode.parentNode.getElementsByTagName("span")[5].innerHTML;
                var Meal_Type_ID = s.parentNode.parentNode.getElementsByTagName("span")[6].innerHTML;

                var RemoveValue = GetHideValue.replace(GetSelectedValue, '');
                $("#<%=txtMRRRef.ClientID%>").val(RemoveValue)

                var RemoveValue1 = GetWarehouseID.replace(warehouse_ID, '');
                $("#<%=txtWarehouseID.ClientID%>").val(RemoveValue1)

                var RemoveValue2 = GettxtIssue_Org_Type.replace(org_Type, '');
                $("#<%=txtIssue_Org_Type.ClientID%>").val(RemoveValue2)

                var RemoveValue3 = lblRequired_For_ID.replace(lblRequiredID, '');
                $("#<%=txtRequired_For_ID.ClientID%>").val(RemoveValue3)

                var RemoveValue4 = lblReq_Name.replace(tRequired_For_Name, '');
                $("#<%=txtRequiredName.ClientID%>").val(RemoveValue4)

                var RemoveValue5 = lblMealPeriod_ID.replace(Meal_Period_ID, '');
                $("#<%=txtMealPeriod_ID.ClientID%>").val(RemoveValue5)

                var RemoveValue6 = lblMealType_ID.replace(Meal_Type_ID, '');
                $("#<%=txtMealType_ID.ClientID%>").val(RemoveValue6)
            }
    }

    </script>

    <script language="javascript" type="text/javascript">

        function CheckOtherIsCheckedByGVID(rb) {

            var isChecked = rb.checked;
            var row = rb.parentNode.parentNode;

            var currentRdbID = rb.id;
            parent = document.getElementById("<%= gvIssueRequestSourceDetail.ClientID%>");
            var items = parent.getElementsByTagName('input');

            for (i = 0; i < items.length; i++) {
                if (items[i].id != currentRdbID && items[i].type == "radio") {
                    if (items[i].checked) {
                        items[i].checked = false;
                    }
                }
            }
            onclickChkTrunsactionID(rb)
        }

        function SelectedIssuanceDepart(source, eventArgs) {

            var name = source._element.value;
            $("#<%=txtIssuanceDepart.ClientID%>").val(name.trim())
            $("#<%=hdnIssuanceDepart.ClientID%>").val(eventArgs._value)
        }

        function SelectedOriginDepart(source, eventArgs) {

            var name = source._element.value;

            $("#<%=txtOriginDepart.ClientID%>").val(name.trim())
            $("#<%=hdnOriginDepart.ClientID%>").val(eventArgs._value)
        }


        function SelectedReceiptList(source, eventArgs) {

            var name = source._element.value;

            $("#<%=txtReceiptID.ClientID%>").val(name.trim())
            $("#<%=hdnReceiptID.ClientID%>").val(eventArgs._value)
        }


        function SelectedItemCode(source, eventArgs) {

            var evalue = eventArgs.get_value();

            $("#<%=hdnItemSearch.ClientID%>").val(evalue)

        }

        function SelectedItemPRCode(source, eventArgs) {

            var evalue = eventArgs.get_value();

            $("#<%=hdnItemPRSearch.ClientID%>").val(evalue)

        }


    </script>

</asp:Content>

<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">

    <style type="text/css">
        /* Main Content Alignment */
        .hashoo-main-content {
            padding: 20px 25px !important;
        }

        .hashoo-container {
            width: 100% !important;
            max-width: 1400px !important;
            margin: 0 auto !important;
        }

        /* Consistent Card Alignment */
        .hashoo-main-content .hashoo-card {
            width: 100%;
            margin-bottom: 20px;
            border-radius: 5px;
            box-sizing: border-box;
        }

        .hashoo-main-content .hashoo-card-body {
            padding: 25px !important;
        }

        /* Form Labels */
        .hashoo-main-content .form-label {
            display: block !important;
            font-size: 14px !important;
            font-weight: 600 !important;
            color: #343a40 !important;
            margin-bottom: 8px !important;
        }

        /* All Form Controls */
        .hashoo-main-content .hashoo-form-control {
            width: 100% !important;
            min-height: 38px;
            font-size: 14px !important;
            box-sizing: border-box;
            border-radius: 4px;
        }

        /* Form Row Spacing */
        .hashoo-main-content .row {
            margin-bottom: 15px;
        }

        /* Item Search Width */
        .hashoo-main-content input[id*="txtItemSearch"],
        .hashoo-main-content input[id*="txtItemPRSearch"] {
            width: 350px !important;
            max-width: 100%;
        }

        /* All Buttons */
        .hashoo-main-content .hashoo-btn {
            min-height: 38px !important;
            padding: 9px 24px !important;
            font-size: 14px !important;
            font-weight: 600 !important;
            line-height: 20px !important;
            letter-spacing: 0.2px;
            border-radius: 5px !important;
            display: inline-block;
            text-align: center;
            cursor: pointer;
        }

        /* Add Item Button */
        .hashoo-main-content input[id*="btnAddItem"],
        .hashoo-main-content input[id*="btnLoadItems"],
        .hashoo-main-content input[id*="btnSearchItem"],
        .hashoo-main-content input[id*="btnSearchPRItem"] {
            min-width: 120px !important;
            min-height: 40px !important;
            padding: 9px 22px !important;
            font-size: 14px !important;
            font-weight: 600 !important;
        }

        /* Primary Button */
        .hashoo-main-content .hashoo-btn-primary {
            background-color: #0d6efd;
            color: #ffffff !important;
        }

        /* Success Button */
        .hashoo-main-content .hashoo-btn-success {
            background-color: #198754;
            color: #ffffff !important;
        }

        /* Info Button */
        .hashoo-main-content .hashoo-btn-info {
            background-color: #0dcaf0;
            color: #ffffff !important;
        }

        /* Button Hover */
        .hashoo-main-content .hashoo-btn:hover {
            opacity: 0.9;
        }

        /* Section Headers */
        .hashoo-main-content .hashoo-card-header {
            min-height: 42px;
            display: flex;
            align-items: center;
        }

        /* Grid Alignment */
        .hashoo-main-content .hashoo-grid {
            width: 100%;
            font-size: 13px;
        }

            .hashoo-main-content .hashoo-grid th,
            .hashoo-main-content .hashoo-grid td {
                padding: 10px !important;
                vertical-align: middle !important;
            }

        /* Center Action Buttons */
        .hashoo-main-content .text-center {
            text-align: center !important;
        }

        /* Responsive Alignment */
        @media (max-width: 768px) {

            .hashoo-main-content {
                padding: 15px 10px !important;
            }

                .hashoo-main-content .hashoo-card-body {
                    padding: 15px !important;
                }

                .hashoo-main-content .hashoo-form-control {
                    width: 100% !important;
                }

                .hashoo-main-content input[id*="txtItemSearch"],
                .hashoo-main-content input[id*="txtItemPRSearch"] {
                    width: 100% !important;
                    margin: 8px 0 !important;
                }
        }
    </style>

</asp:Content>
