<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true" CodeFile="GatePass.aspx.cs" Inherits="Inventory_Transactions_GatePass" %>
<script runat="server">
    // These extenders crash the page script when their panel is not rendered, which stops
    // the autocompletes from being created. Enable each only with its panel.
    protected override void OnPreRender(EventArgs e)
    {
        mpClone.Enabled = PanelGPClone.Visible;
        cpeApprovals.Enabled = pnlCollapsible_Approvals.Visible;
        base.OnPreRender(e);
    }
</script>
<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <script src="../../Assets/js/autocomplete-fix.js" type="text/javascript"></script>
    <div class="hashoo-main-content gp-page">
        <div class="hashoo-container gp-container">
    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
        <ContentTemplate>
            <div class="gp-page-header">
                <h4 class="gp-page-title">Gate Pass</h4>
                <p class="gp-page-subtitle">Fields marked with <span class="gp-required">*</span> are mandatory</p>
            </div>

            <div class="gp-content">
                <table class="gp-main-form">
                    <tbody>
                        <tr class="gp-message-row">
                            <td colspan="4">

                                <asp:UpdatePanel ID="updpnl_PrintGP" runat="server">
                                    <ContentTemplate>
                                        <asp:LinkButton ID="lbtnRef" runat="server" Visible="false" OnClick="lbtnRef_Click">Print GP </asp:LinkButton>
                                    </ContentTemplate>
                                </asp:UpdatePanel>

                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <asp:Label ID="lblerror" runat="server" ForeColor="red"></asp:Label>
                                        <asp:HiddenField ID="hdnCompanyId" runat="server" />
                                        <asp:HiddenField ID="hdnIsEditable" runat="server" Value="0" />
                                        <asp:HiddenField ID="hdnIsClosed" runat="server" Value="0" />
                                        <asp:HiddenField ID="hdnCreatedById" runat="server" Value="0" />
                                        <asp:HiddenField ID="isLastSentToLogedInUser" runat="server" Value="0" />
                                        <asp:HiddenField ID="hdnActive" runat="server" Value="1" />
                                        <asp:HiddenField ID="hdnItemOut" runat="server" />
                                        <asp:HiddenField ID="hdnDepartmentId" runat="server" />
                                        <asp:HiddenField ID="hdnIsHOD" runat="server" Value="0" />
                                        <asp:HiddenField ID="hdnRequestForDepartment" runat="server" />
                                        <asp:HiddenField ID="hdnCloneGatePass" Value="0" runat="server" />
                                        <asp:TextBox ID="txthdnGPID" runat="server" Style="display: none;" Visible="false" ></asp:TextBox>
                                        <%--<asp:HiddenField ID="hdnReadyForCheckOut" runat="server" />--%>
                                        <%--<asp:HiddenField ID="hdnIsUserReadyForCheckOut" runat="server" />--%>
                                        <%--                                   <asp:HiddenField ID="hdnForCheckIn" runat="server" />
                                        <asp:HiddenField ID="hdnPartialCheckIn" runat="server" />--%>
                                        <asp:HiddenField ID="hdnLoggedInUserReasonId" runat="server" />
                                        <asp:TextBox ID="txtTransaction_ID" runat="server" Visible="false"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>

                        <tr class="gp-clone-row">
                            <td></td>
                            <td></td>
                            <td></td>
                            <td></td>
                            <td></td>
                            <td class="tdLeft">

                                <div style="display: none">
                                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
                                </div>

                                <asp:Button ID="btnGPTemplateClone" Visible="false" runat="server" CssClass="button" Text="Clone GP" ValidationGroup="Save" UseSubmitBehavior="false" CausesValidation="false" OnClick="btnGPTemplateClone_Click" />

                                <div id="CloID" style="height: 10px;">

                                    <ajaxToolkit:ModalPopupExtender ID="mpClone" runat="server" PopupControlID="PanelGPClone" BehaviorID="GPCloneBehavior"
                                        TargetControlID="btnGPTemplateClone" OkControlID="btnGPTemplateClone" BackgroundCssClass="Background_AZ">
                                    </ajaxToolkit:ModalPopupExtender>

                                    <asp:Panel ID="PanelGPClone" runat="server" CssClass="Popup_PRAZ">

                                        <div class="Item-Dailog-content-header">
                                            <div style="width: 146px !important">
                                                <p>
                                                    Item Search  
                                                </p>
                                            </div>
                                            <div style="display: block;">
                                                <div class="AHSearchWrapper" style="margin: -30px -2px -3px 90px; width: 520px">

                                                    <asp:TextBox
                                                        ID="txtGPItemSearch"
                                                        runat="server"
                                                        SkinID="ah-textbox-dashboard"
                                                        placeholder="Search by Item / Article Name"
                                                        MaxLength="100"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="aceSearchByItemonGPClone" runat="server" ServiceMethod="GetItemsByCategoryId"
                                                        TargetControlID="txtGPItemSearch" CompletionListElementID="DivClone" CompletionInterval="0"
                                                        EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                                    </asp:AutoCompleteExtender>
                                                    <asp:Button
                                                        ID="btnPrCloneSearch"
                                                        runat="server"
                                                        SkinID="ah-btn-dashboard"
                                                        Text="Search" OnClick="btnGPCloneSearch_Click" />

                                                </div>
                                                <div id="DivClone" style="width: 290px !important;">
                                                </div>
                                            </div>

                                            <span style="font-size: 12px; float: left; margin-top: -66px;">
                                                <asp:Label ID="lblErrorClone" runat="server" CssClass="error"></asp:Label>
                                            </span>

                                            <span id="ahPrClone">
                                                <i class="fa fa-times-circle" style="font-size: 24px; float: right; margin-top: -70px;" onclick="GPcancelClick();return false;" aria-hidden="true"></i>
                                            </span>
                                        </div>

                                        <div style="margin-left: 533px; margin-bottom: 20px;">
                                            <asp:Button ID="btnClone" runat="server" Text="Select" OnClick="btnClone_Click" />
                                        </div>

                                        <div style="width: 563px; height: 400px; overflow-y: scroll; position: relative; left: 40px; margin-top: 0;">
                                            <asp:GridView ID="gvGPClone" EmptyDataText="No GP is available." DataKeyNames="Gatepass_ID" AutoGenerateColumns="false" runat="server" SkinID="WithOutPaging">
                                                <Columns>

                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:RadioButton ID="rbdGPIds" ClientIDMode="Static" AutoPostBack="true" GroupName="Fruits" runat="server" OnCheckedChanged="rbdGPIds_CheckedChanged" Checked='<%# Convert.ToBoolean(DataBinder.Eval(Container.DataItem,"Status_ID")) %>' onchange='<%# "SelectedGPID(" + DataBinder.Eval(Container.DataItem,"Gatepass_ID") + ")"%>' />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField HeaderText="Transaction ID" DataField="Transaction_ID" />
                                                    <asp:BoundField HeaderText="Returnable/Non-Returnable" DataField="Returnable" />
                                                    <asp:BoundField HeaderText="Gatepass Reason" DataField="Gatepass_Reason" />
                                                    <asp:BoundField HeaderText="Issue Type" DataField="IssueType" />
                                                    <asp:BoundField HeaderText="Gatepass Instructions" DataField="Gatepass_Instructions" />


                                                </Columns>
                                                <EmptyDataRowStyle CssClass="emptyrow" />
                                                <HeaderStyle CssClass="headerstyle2" />
                                                <FooterStyle CssClass="footerstyle"></FooterStyle>
                                                <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                                <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>

                                            </asp:GridView>
                                        </div>

                                    </asp:Panel>
                                </div>
                            </td>
                        </tr>

                        <tr class="gp-id-row">
                            <td class="tdRight">
                                <asp:HiddenField ID="hdnItemID" runat="server" />
                                <%--Issue Request ID <span class="error">*</span>--%>
                                <asp:Label ID="lblGatePassID" Visible="false" Text="Gate Pass ID" runat="server"> </asp:Label>
                            </td>
                            <td class="tdLeft">
                                <asp:UpdatePanel ID="Ajaxpanel2" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtTransactionID" Visible="false" runat="server" ReadOnly="true"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvTransactionID" runat="server" CssClass="error"
                                            ErrorMessage="Transaction ID is required!" ControlToValidate="txtTransactionID"
                                            EnableClientScript="False">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                        <tr class="gp-paired-row">

                            <td class="tdRight">HO / Property
                            </td>
                            <td class="tdLeft">
                                <asp:Label ID="lblProperty" runat="server"> </asp:Label>
                                <div style="display: none">
                                    <asp:Label ID="lblPropertyID" runat="server"> </asp:Label>
                                </div>
                            </td>

                            <td class="tdRight">Gate Pass Date <span class="error">*</span>
                            </td>
                            <td class="tdLeft">
                                <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtGatePassDate" runat="server" MaxLength="10" ReadOnly="True" SkinID="small-textbox"></asp:TextBox>

                                        <asp:RegularExpressionValidator ID="revMRRDate" runat="server" CssClass="error" ErrorMessage="Gatepass date is required as dd/mm/yyyy!"
                                            ControlToValidate="txtGatePassDate" EnableClientScript="False" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator>
                                        <asp:RequiredFieldValidator
                                            ID="rfvMRRDate" runat="server" CssClass="error" ErrorMessage="Gatepass Date is required!"
                                            ControlToValidate="txtGatePassDate" EnableClientScript="False">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>

                        </tr>
                        <tr class="gp-paired-row">

                            <td class="tdRight">Request by Department
                            </td>
                            <td class="tdLeft">
                                <asp:Label ID="lblDepartment" runat="server"> </asp:Label>
                                <div style="display: none">
                                    <asp:Label ID="lblDepartmentID" runat="server"> </asp:Label>
                                </div>
                            </td>

                            <td class="tdRight">Issue Type <span class="error">*</span>
                            </td>
                            <td class="tdLeft">
                                <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlRFTypeID" OnSelectedIndexChanged="ddlRFTypeID_SelectedIndexChanged" runat="server" AutoPostBack="True" Enabled="true">
                                            <asp:ListItem Text="--Select--" Value="" Selected="True"></asp:ListItem>
                                            <asp:ListItem Text="Supplier" Value="S"></asp:ListItem>
                                            <asp:ListItem Text="Property" Value="B"></asp:ListItem>
                                            <asp:ListItem Text="Other" Value="O"></asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvRFTypeID" runat="server" InitialValue="-1" ValidationGroup="Save" CssClass="error" ErrorMessage="Issue Type is required."
                                            ControlToValidate="ddlRFTypeID"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>

                        </tr>
                        <tr class="gp-paired-row">

                            <td class="tdRight">Request For Department <span class="error">*</span></td>
                            <td class="tdLeft">
                                <asp:TextBox ID="txtRequestForDepartment" runat="server"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvRequestForDepartment" runat="server" ControlToValidate="txtRequestForDepartment"
                                    ErrorMessage="Request For Department is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save">
                                </asp:RequiredFieldValidator>

                                <asp:AutoCompleteExtender ID="aceRequestForDepartment" runat="server" ServiceMethod="GetDepartmentList"
                                    TargetControlID="txtRequestForDepartment" CompletionListElementID="DivRFD" CompletionInterval="0"
                                    EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                    CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedDepartmentValue">
                                </asp:AutoCompleteExtender>
                                <div id="DivRFD">
                                </div>
                            </td>

                            <td class="tdRight">Return Type <span class="error">*</span>
                            </td>
                            <td class="tdLeft">

                                <asp:RadioButtonList ID="rblIsReturnable" RepeatDirection="Horizontal" RepeatLayout="Flow" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblIsReturnable_SelectedIndexChanged">
                                    <asp:ListItem Text="Returnable" Value="1" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="Non-Returnable" Value="0"></asp:ListItem>
                                </asp:RadioButtonList>

                                <asp:RequiredFieldValidator runat="server" ID="rfvReturnType" Display="Dynamic" ControlToValidate="rblIsReturnable" ErrorMessage="Return type is required."
                                    ValidationGroup="Save"></asp:RequiredFieldValidator>
                            </td>


                        </tr>
                        <tr class="gp-paired-row">

                            <td class="tdRight">Issue To <span class="error">*</span>
                            </td>
                            <td class="tdLeft">
                                <asp:HiddenField ID="hdnIssueToID" runat="server" />
                                <asp:TextBox ID="txtIssueTo" runat="server" AutoPostBack="true" OnTextChanged="txtIssueTo_TextChanged" MaxLength="50" TabIndex="10"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvIssueTo" runat="server" ControlToValidate="txtIssueTo"
                                    ErrorMessage="Issue To is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save">
                                </asp:RequiredFieldValidator>
                                <asp:AutoCompleteExtender ID="aceIssueTo" runat="server" ServiceMethod="GetEmployeeORSupplierList"
                                    TargetControlID="txtIssueTo" CompletionListElementID="Div" CompletionInterval="0"
                                    EnableCaching="False" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                    CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                    CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedValue">
                                </asp:AutoCompleteExtender>
                                <div id="Div">
                                </div>
                            </td>

                            <td class="tdRight">Reason <span class="error">*</span>
                            </td>

                            <td class="tdLeft">
                                <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlReason" runat="server" Enabled="true">
                                            <asp:ListItem Text="--Select--" Value="" Selected="True"></asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvReasons" runat="server" CssClass="error" ValidationGroup="Save" ErrorMessage="Reason is required."
                                            ControlToValidate="ddlReason"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>


                        </tr>
                        <tr class="gp-paired-row">
                            <td class="tdRight">Gate Pass Instructions 
                            </td>

                            <td class="tdLeft">
                                <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtGatePassInstructions" runat="server" Width="300px" TextMode="MultiLine" Rows="1" MaxLength="1000"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>

                            <td class="tdRight">
                                <asp:Label ID="lblExpectedReturndate" runat="server" Visible="true"> Expected Return Date <span class="error">*</span></asp:Label>
                            </td>

                            <td class="tdLeft">
                                <asp:TextBox ID="txtExpectedReturndate" Enabled="false" Visible="true" runat="server" SkinID="small-textbox" MaxLength="10"></asp:TextBox>
                                <asp:Image ID="imgExpectedReturndate" Visible="true" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                <ajaxToolkit:CalendarExtender ID="cxExpectedReturndate" CssClass="MyCalendar" runat="server"
                                    TargetControlID="txtExpectedReturndate" Format="dd/MM/yyyy" PopupButtonID="imgExpectedReturndate">
                                </ajaxToolkit:CalendarExtender>
                                <asp:RequiredFieldValidator ID="rfvExpectedReturndate" runat="server" ControlToValidate="txtExpectedReturndate"
                                    ErrorMessage="Expected date is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save">
                                </asp:RequiredFieldValidator>
                            </td>


                        </tr>

                        <tr class="gp-paired-row">

                            <td></td>
                            <td></td>

                            <td class="tdRight">
                                <asp:Label ID="lblActualreturndate" Visible="false" runat="server"> Actual Return Date <span class="error">*</span></asp:Label>
                            </td>
                            <td class="tdLeft">
                                <asp:TextBox ID="txtActualReturnDate" Visible="false" runat="server" SkinID="small-textbox" MaxLength="10"></asp:TextBox>
                                <asp:Image ID="imgActualReturnDate" Visible="false" runat="server" ImageUrl="~/App_Themes/Main/img/calender.png" Width="20" Height="20" />
                                <ajaxToolkit:CalendarExtender ID="cxActualReturnDate" CssClass="MyCalendar" runat="server"
                                    TargetControlID="txtActualReturnDate" Format="dd/MM/yyyy" PopupButtonID="imgActualReturnDate">
                                </ajaxToolkit:CalendarExtender>
                                <asp:RequiredFieldValidator ID="rfvActualReturnDate" runat="server" ControlToValidate="txtActualReturnDate"
                                    ErrorMessage="Actual date is required." CssClass="error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save" Enabled="false">
                                </asp:RequiredFieldValidator>
                            </td>

                        </tr>

                        <tr class="gp-paired-row">
                            <td></td>
                            <td></td>
                            <td class="tdRight">
                                <asp:Label ID="isClosed" runat="server" Text="Closed" Visible="false"> </asp:Label>
                            </td>
                            <td>
                                <asp:UpdatePanel ID="UpdatePanel35" runat="server">
                                    <ContentTemplate>
                                        <asp:CheckBox ID="chkIsClosed" runat="server" Enabled="false" Visible="false"></asp:CheckBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <br />

                <div style="display: none;">
                    <ajaxToolkit:CollapsiblePanelExtender ID="cpeSourceDetails" runat="server" CollapseControlID="pnlCollapsible_SourceDetails"
                        ExpandControlID="pnlCollapsible_SourceDetails" TargetControlID="pnlSourceDetails"
                        ImageControlID="pnlCollapsible_SourceDetails_Image1" Enabled="true" ExpandDirection="Vertical"
                        ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                        CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                    </ajaxToolkit:CollapsiblePanelExtender>
                    <asp:Panel ID="pnlCollapsible_SourceDetails" runat="server" CssClass="collapsible-header">
                        <p class="p" style="cursor: pointer;">
                            <asp:Image ID="pnlCollapsible_SourceDetails_Image1" runat="server" ImageAlign="AbsMiddle" />
                            Issue Detail

                        </p>
                    </asp:Panel>
                    <asp:Panel ID="pnlSourceDetails" runat="server">
                        <div class="gridscroll" style="overflow-x: hidden;">
                            <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                <ContentTemplate>
                                    <asp:GridView ID="gvSourceDetail" runat="server" Width="100%" ShowFooter="true" AutoGenerateSelectButton="false"
                                        AutoGenerateColumns="false" AutoGenerateDeleteButton="false" OnRowDeleting="gvSourceDetail_RowDeleting"
                                        OnRowCommand="gvSourceDetail_RowCommand" ItemCommand="gvSourceDetail_ItemCommand">
                                        <Columns>

                                            <asp:TemplateField>
                                                <FooterTemplate>
                                                    <asp:LinkButton ID="btnAddItem" Text="Add" runat="server" CommandName="Add" ValidationGroup="gvSourceDetail"></asp:LinkButton>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnDelItem" runat="server" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issue Note ID">
                                                <FooterTemplate>
                                                    <asp:TextBox ID="txtIssueID" runat="server" AutoPostBack="true" OnTextChanged="txtIssueID_TextChanged"></asp:TextBox>
                                                    <asp:AutoCompleteExtender ID="txtIssueID_AutoCompleteExtender" runat="server"
                                                        ServiceMethod="GetIssueIDList" TargetControlID="txtIssueID"
                                                        CompletionListElementID="AutoCompleteMyElement3"
                                                        CompletionInterval="0" EnableCaching="True"
                                                        MinimumPrefixLength="1" FirstRowSelected="true"
                                                        CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                        CompletionListItemCssClass="CompletionListItemCssClass"
                                                        CompletionListCssClass="CompletionListCssClass"
                                                        CompletionSetCount="30"
                                                        UseContextKey="true">
                                                    </asp:AutoCompleteExtender>
                                                    <asp:RequiredFieldValidator ID="rfvIssueID" ValidationGroup="gvSourceDetail" runat="server" CssClass="error" ErrorMessage="Issue ID is required."
                                                        ControlToValidate="txtIssueID">*</asp:RequiredFieldValidator>
                                                    <div id="AutoCompleteMyElement3">
                                                    </div>

                                                </FooterTemplate>

                                                <ItemTemplate>
                                                    <a href='<%# "/Inventory/Transactions/Issue.aspx?OperationMode=Edit&SentTo=" + "&TransactionID="+ DataBinder.Eval(Container.DataItem,"Issue_Name") %>'
                                                        onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Issue_ID")%>);"
                                                        target="_parent"><%# DataBinder.Eval(Container.DataItem, "Issue_Name")%>
                                                        <asp:Label ID="lblIssueID" Visible="false" runat="server" Text='<%#Eval("Issue_Name")%>'></asp:Label>
                                                    </a>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issue To">
                                                <FooterTemplate>
                                                    <asp:Label ID="lblIssueTo" runat="server" Text='<%#Eval("Required_For")%>'></asp:Label>
                                                    <asp:Label Visible="false" ID="lblIssueID" runat="server"></asp:Label>
                                                </FooterTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblIssueTo" runat="server" Text='<%#Eval("Required_For")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
                                    <asp:HiddenField ID="hdnIssueID" runat="server" Value="" />
                                    <asp:HiddenField ID="hdnIssueTo" runat="server" Value="" />
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </asp:Panel>

                    <table class="tbl-content-cms" cellpadding="0" cellspacing="0" width="100%">
                        <tr>
                            <td align="center">
                                <asp:Button ID="btnAddItem" AccessKey="I" runat="server" Visible="false" CssClass="Button" Text="Load Item" OnClick="btnAddItem_Click"></asp:Button>
                            </td>
                        </tr>
                    </table>

                </div>

                <div id="divHistory">

                    <ajaxToolkit:CollapsiblePanelExtender ID="cpeHistory" runat="server" CollapseControlID="pnlCollapsible_HistoryItemDetails"
                        ExpandControlID="pnlCollapsible_HistoryItemDetails" TargetControlID="pnlHistoryItemDetails"
                        ImageControlID="pnlCollapsible_HistoryItemDetails_Image1" Enabled="true" ExpandDirection="Vertical"
                        ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                        CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                    </ajaxToolkit:CollapsiblePanelExtender>

                    <asp:Panel ID="pnlCollapsible_HistoryItemDetails" Visible="false" runat="server" CssClass="collapsible-header">
                        <p class="p" style="cursor: pointer;">
                            <asp:Image ID="pnlCollapsible_HistoryItemDetails_Image1" runat="server" ImageAlign="AbsMiddle" />
                            History Item/Article Detail

                        </p>
                    </asp:Panel>

                    <asp:Panel ID="pnlHistoryItemDetails" Visible="false" runat="server">
                        <div class="gridscroll" style="overflow-x: hidden;">
                            <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                <ContentTemplate>
                                    <asp:GridView ID="gvHistory" runat="server" Width="100%" ShowFooter="False" SkinID="WithOutPaging" AllowPaging="false" AutoGenerateColumns="False">
                                        <Columns>

                                            <asp:TemplateField HeaderText="Item/Article ID">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Item/Article Name">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblItemName" runat="server" Text='<%#Eval("Item_Name")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Description">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDescription" runat="server" Text='<%#Eval("Description")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Serial No." Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSerialNo" runat="server" Text='<%#Eval("Serial_No")%>'></asp:Label>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issue Quantity" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblQuantity" CssClass="hiddencol" runat="server" Text='<%#Eval(String.Format("{0:0.##}","IssueQuantity")) %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issue Note" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblIs_IN" runat="server" Text='<%#Eval("Is_IN")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Issue Note ID" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblIN_ID" runat="server" Text='<%#Eval("IN_ID")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Quantity">
                                                <ItemTemplate>
                                                    <asp:Label ID="txtItemQuantityEdit" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Quantity")) %>' SkinID="text-small" AutoPostBack="true" OnTextChanged="txtItemQuantityEdit_TextChanged"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="UoM">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMeasurementType" runat="server" Text='<%#Eval("Measurement_Type")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>

                    </asp:Panel>

                </div>

                <br />

                <ajaxToolkit:CollapsiblePanelExtender ID="cpeItemDetails" runat="server" CollapseControlID="pnlCollapsible_ItemDetails"
                    ExpandControlID="pnlCollapsible_ItemDetails" TargetControlID="pnlItemDetails"
                    ImageControlID="pnlCollapsible_ItemDetails_Image1" Enabled="true" ExpandDirection="Vertical"
                    ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                    CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                </ajaxToolkit:CollapsiblePanelExtender>
                <asp:Panel ID="pnlCollapsible_ItemDetails" runat="server" CssClass="collapsible-header">
                    <p class="p" style="cursor: pointer;">
                        <asp:Image ID="pnlCollapsible_ItemDetails_Image1" runat="server" ImageAlign="AbsMiddle" />
                        Item/Article Detail

                    </p>
                </asp:Panel>
                <asp:Panel ID="pnlItemDetails" runat="server">
                    <div class="gridscroll" style="overflow-x: hidden;">
                        <asp:UpdatePanel ID="udp1233" runat="server">
                            <ContentTemplate>
                                <asp:GridView ID="gvItemDetail" runat="server" Width="100%" ShowFooter="true" AutoGenerateColumns="false"
                                    OnRowCommand="gvItemDetail_RowCommand" SkinID="WithOutPaging" OnRowDeleting="gvItemDetail_RowDeleting">
                                    <Columns>
                                        <asp:TemplateField>
                                            <FooterTemplate>
                                                <asp:LinkButton ID="btnAddItem" Text="Add" runat="server" CommandName="Add" ValidationGroup="gvItemDetail"></asp:LinkButton>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <asp:LinkButton ID="btnDelItem" runat="server" CausesValidation="false" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="S.No." Visible="false">
                                            <ItemTemplate>
                                                <%#Container.DataItemIndex+1 %>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:Label ID="lblSNo" runat="server"></asp:Label>
                                            </FooterTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Item/Article ID">
                                            <FooterTemplate>
                                                <asp:Label ID="lblItemID" runat="server"></asp:Label>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="lblItemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Item/Article Name">
                                            <ItemTemplate>
                                                <asp:Label ID="lblItemName" runat="server" Text='<%#Eval("Item_Name")%>'></asp:Label>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:TextBox ID="txtItem" runat="server" AutoPostBack="true" OnTextChanged="txtitem_TextChanged"></asp:TextBox>
                                                <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                                    ServiceMethod="GetItemList" TargetControlID="txtItem"
                                                    CompletionListElementID="AutoCompleteMyElement2"
                                                    CompletionInterval="0" EnableCaching="True"
                                                    MinimumPrefixLength="1" FirstRowSelected="true"
                                                    CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                    CompletionListItemCssClass="CompletionListItemCssClass"
                                                    CompletionListCssClass="CompletionListCssClass"
                                                    CompletionSetCount="30"
                                                    OnClientItemSelected="SelectedItem"
                                                    UseContextKey="true">
                                                </asp:AutoCompleteExtender>
                                                <asp:RequiredFieldValidator ID="rfvItem" ValidationGroup="gvItemDetail" runat="server" CssClass="error" ErrorMessage="Item is required."
                                                    ControlToValidate="txtItem">*</asp:RequiredFieldValidator>
                                                <div id="AutoCompleteMyElement2"></div>
                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Description">
                                            <ItemTemplate>
                                                <%--<asp:Label ID="lblDescription" runat="server" Text='<%#Eval("Description")%>'></asp:Label>--%>
                                                <asp:TextBox ID="txtItemDescriptionEdit" runat="server" Text='<%#Eval("Description")%>'
                                                    TextMode="MultiLine" Rows="2" Height="10px" AutoPostBack="true" OnTextChanged="txtItemDescriptionEdit_TextChanged"></asp:TextBox>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <%--<asp:Label ID="lblDescription" runat="server"></asp:Label>--%>
                                                <asp:TextBox ID="txtItemDescriptionEdit" runat="server" Text='<%#Eval("Description")%>'
                                                    TextMode="MultiLine" Rows="2" Height="10px"></asp:TextBox>
                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Serial No." Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSerialNo" runat="server" Text='<%#Eval("Serial_No")%>'></asp:Label>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:TextBox ID="txtSerialNoEdit" runat="server"></asp:TextBox>
                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Issue Quantity" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemTemplate>
                                                <%--<asp:Label ID="lblQuantity" runat="server" Text='<%#Eval(String.Format("{0:0.##}","Quantity")) %>'></asp:Label>--%>
                                                <asp:Label ID="lblQuantity" CssClass="hiddencol" runat="server" Text='<%#Eval(String.Format("{0:0.##}","IssueQuantity")) %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Quantity" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemTemplate>
                                                <asp:Label ID="lblItemQuantityEdit" CssClass="hiddencol" runat="server" Text='<%#Eval(String.Format("{0:0.##}","Quantity")) %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Issue Note" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblIs_IN" runat="server" Text='<%#Eval("Is_IN")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Issue Note ID" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblIN_ID" runat="server" Text='<%#Eval("IN_ID")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Quantity">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtItemQuantityEdit" runat="server" Text='<%# String.Format("{0:0.##}",Eval("Quantity")) %>' SkinID="text-small" AutoPostBack="true" OnTextChanged="txtItemQuantityEdit_TextChanged"></asp:TextBox>
                                                <%--<asp:TextBox ID="txtItemQuantityEdit" runat="server" SkinID="text-small">0</asp:TextBox>--%>
                                                <asp:RequiredFieldValidator ID="rfvItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="False"
                                                    ControlToValidate="txtItemQuantityEdit" CssClass="error"
                                                    ErrorMessage="Item Quantity is required!">*</asp:RequiredFieldValidator>

                                                <asp:RegularExpressionValidator ID="revtxtItemQuantityEdit" runat="server" CssClass="error" Style="display: block" ValidationGroup="gvItemDetail" ErrorMessage="Quantity can't have more than 2 decimal places."
                                                    ControlToValidate="txtItemQuantityEdit" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>

                                                <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtItemQuantityEdit"
                                                    FilterType="Custom" ValidChars=".0123456789" />

                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:TextBox ID="txtItemQuantityEdit" runat="server" Text="0" SkinID="text-small" AutoPostBack="true"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="False"
                                                    ControlToValidate="txtItemQuantityEdit" CssClass="error"
                                                    ErrorMessage="Item Quantity is required!">*</asp:RequiredFieldValidator>
                                                <asp:FilteredTextBoxExtender ID="ftetxtItemQuantityEdit" runat="server" TargetControlID="txtItemQuantityEdit"
                                                    FilterType="Custom" ValidChars=".0123456789" />

                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Received Quantity">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReceivedQuantity" runat="server" Text='<%#Eval("Pre_Receive_Quantity")%>'></asp:Label>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:Label ID="lblReceivedQuantity" runat="server" Text='<%#Eval("Pre_Receive_Quantity")%>'></asp:Label>
                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Receive Quantity">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtReceivedItemQuantityEdit" Enabled="false" runat="server" Text='<%# String.Format("{0:0.##}",Eval("ReceivedQuantity")) %>' SkinID="text-small"></asp:TextBox>
                                                <%--<asp:TextBox ID="txtItemQuantityEdit" runat="server" SkinID="text-small">0</asp:TextBox>--%>
                                                <asp:RequiredFieldValidator ID="rfvReceivedItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="False"
                                                    ControlToValidate="txtReceivedItemQuantityEdit" CssClass="error"
                                                    ErrorMessage="Received Quantity is required!">*</asp:RequiredFieldValidator>

                                                <asp:RegularExpressionValidator ID="revReceivedItemQuantityEdit" runat="server" CssClass="error" Style="display: block" ValidationGroup="gvItemDetail" ErrorMessage="Receive Quantity can't have more than 2 decimal places."
                                                    ControlToValidate="txtReceivedItemQuantityEdit" ValidationExpression="^\d+([\.\d].{1,2})?$"></asp:RegularExpressionValidator>

                                                <asp:FilteredTextBoxExtender ID="fteReceivedtxtItemQuantityEdit" runat="server" TargetControlID="txtReceivedItemQuantityEdit"
                                                    FilterType="Custom" ValidChars=".0123456789" />

                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:TextBox ID="txtReceivedItemQuantityEdit" Enabled="false" runat="server" Text="0" SkinID="text-small"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvReceivedItemQuantityEdit" ValidationGroup="gvItemDetail" runat="server" Enabled="False"
                                                    ControlToValidate="txtReceivedItemQuantityEdit" CssClass="error"
                                                    ErrorMessage="Received Quantity is required!">*</asp:RequiredFieldValidator>
                                                <asp:FilteredTextBoxExtender ID="fteReceivedtxtItemQuantityEdit" runat="server" TargetControlID="txtReceivedItemQuantityEdit"
                                                    FilterType="Custom" ValidChars=".0123456789" />

                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Balance Quantity">
                                            <ItemTemplate>
                                                <asp:Label ID="lblBalanceQuantity" runat="server" Enabled="false" Text='<%#Eval("Balance_Quantity")%>'></asp:Label>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:Label ID="lblBalanceQuantity" Enabled="false" runat="server"></asp:Label>
                                            </FooterTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="UoM">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMeasurementType" runat="server" Text='<%#Eval("Measurement_Type")%>'></asp:Label>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:Label ID="lblMeasurementType" runat="server"></asp:Label>
                                            </FooterTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                                <table>
                                    <tr>
                                        <td>
                                            <asp:Label ID="lblNoofItems" runat="server" Text="Total No. of Items: "></asp:Label>
                                        </td>
                                        <td>
                                            <strong>
                                                <asp:Label ID="lbtCountofItems" Text="0" runat="server"></asp:Label>
                                            </strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblQuantityofItems" runat="server" Text=", Total Quantity of Items: "></asp:Label>
                                        </td>
                                        <td>
                                            <strong>
                                                <asp:Label ID="lbtQuantityofItems" Text="0" runat="server"></asp:Label>
                                            </strong>
                                        </td>


                                        <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp</td>


                                        <td>
                                            <asp:Label ID="lblTotalAmount" runat="server" Text="Total Amount" Visible="false"> </asp:Label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTotalAmount" Visible="false" runat="server" onkeypress="if(isNaN(String.fromCharCode(event.keyCode))) return false;" SkinID="small-textbox" MaxLength="10"></asp:TextBox>
                                        </td>



                                    </tr>
                                </table>
                                <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>

                </asp:Panel>

                <br />

                <div class="clear">
                </div>
                <br />
                <div id="Div1">

                    <asp:CollapsiblePanelExtender ID="cepAttachmentDetail" runat="server"
                        CollapseControlID="pnlCollapsible_AttachmentDetailsHeader"
                        CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png" Enabled="True"
                        ExpandControlID="pnlCollapsible_AttachmentDetailsHeader"
                        ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                        ImageControlID="AttachmentImg"
                        TargetControlID="pnlCollapsible_AttachmentDetails">
                    </asp:CollapsiblePanelExtender>
                    <asp:Panel ID="pnlCollapsible_AttachmentDetailsHeader" runat="server" CssClass="collapsible-header">
                        <p class="p" style="cursor: pointer;">
                            <asp:Image ID="AttachmentImg" runat="server" ImageAlign="AbsMiddle" />
                            Attachment

                        </p>
                    </asp:Panel>
                    <asp:Panel ID="pnlCollapsible_AttachmentDetails" runat="server" CssClass="tbl-content-cms">
                        <asp:UpdatePanel ID="AttachmentGatePass" runat="server">
                            <ContentTemplate>
                                <asp:GridView ID="gvAttachmentDetail" runat="server" Width="100%" ShowFooter="false" SkinID="WithOutPaging" AllowPaging="false" AutoGenerateColumns="False"
                                    DataKeyNames="GatePassAttachmentId" OnRowDeleting="gvAttachmentDetail_OnRowDeleting" OnRowCommand="gvAttachmentDetail_RowCommand">
                                    <Columns>

                                        <asp:TemplateField>
                                            <FooterTemplate>
                                                <asp:LinkButton ID="btnAttachmentAdd" Text="Add" runat="server" CommandName="Add" ValidationGroup="Attachment"></asp:LinkButton>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <asp:LinkButton ID="btnAttachmentDel" CausesValidation="false" Text="Delete" runat="server" CommandName="Delete"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="ID">
                                            <ItemTemplate>
                                                <%#Eval("GatePassAttachmentId")%>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Attachment Type">
                                            <FooterTemplate>
                                                <asp:DropDownList ID="ddlAMRAttachmentTypeAdd" SkinID="WithOutJquery" ValidationGroup="Attachment" DataValueField="AttachmentTypeId"
                                                    DataTextField="AttachmentTypeName" DataSource='<%#fillddlGPAttachmentType()%>' runat="server" />
                                                <asp:RequiredFieldValidator ID="rfvAMRAttachmentTypeAdd" runat="server" EnableViewState="False"
                                                    CssClass="error" EnableClientScript="False" ControlToValidate="ddlAMRAttachmentTypeAdd"
                                                    Display="Dynamic" ErrorMessage="Attachment Type is required." Enabled="False">*</asp:RequiredFieldValidator>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <%# Eval("AttachmentTypeName") %>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Attachment">
                                            <FooterTemplate>
                                                <asp:FileUpload ID="fuAttachmentAdd" runat="server" ValidationGroup="Attachment" Width="250px" />
                                                <asp:RequiredFieldValidator ID="rfvAttachmentAdd" runat="server" EnableViewState="False"
                                                    CssClass="error" EnableClientScript="False" ControlToValidate="fuAttachmentAdd"
                                                    Display="Dynamic" ErrorMessage="Attachment is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <asp:LinkButton ID="hlAttachmentView" runat="server" CommandArgument='<%# (UserProfileInfo.GetProfile.CompanyID.ToString() == "1" ? System.Configuration.ConfigurationManager.AppSettings["ProcurementAttachPath"].ToString() + "PSL/GPAttachment/" + DataBinder.Eval(Container.DataItem, "Attachment").ToString() : System.Configuration.ConfigurationManager.AppSettings["ProcurementAttachPath"].ToString() + "HHL/GPAttachment/" + DataBinder.Eval(Container.DataItem, "Attachment").ToString())%>' OnClick="hlAttachmentView_Click">View</asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:BoundField DataField="Attachment" HeaderText="File"></asp:BoundField>

                                        <asp:TemplateField HeaderText="Description">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtAttachmentRefNoEdit" ValidationGroup="Attachment" placeholder="Attachment Description" runat="server" Text='<%# Eval("AttachmentRefNo") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <FooterTemplate>
                                                <asp:TextBox ID="txtAttachmentRefNoAdd" runat="server" placeholder="Attachment Description" ValidationGroup="Attachment"></asp:TextBox>
                                            </FooterTemplate>
                                            <ItemTemplate>
                                                <%#Eval("AttachmentRefNo")%>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>
                                </asp:GridView>
                            </ContentTemplate>
                            <Triggers>
                                <asp:PostBackTrigger ControlID="gvAttachmentDetail" />
                            </Triggers>
                        </asp:UpdatePanel>

                    </asp:Panel>

                </div>

                <div class="clear"></div>

                <ajaxToolkit:CollapsiblePanelExtender ID="cpeSignatories" runat="server" CollapseControlID="pnlCollapsible_Signatories"
                    ExpandControlID="pnlCollapsible_Signatories" TargetControlID="pnlSignatories"
                    ImageControlID="pnlCollapsible_Signatories_Image1" Enabled="true" ExpandDirection="Vertical"
                    ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png" Collapsed="false"
                    CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                </ajaxToolkit:CollapsiblePanelExtender>
                <asp:Panel ID="pnlCollapsible_Signatories" runat="server" CssClass="collapsible-header">
                    <p class="p" style="cursor: pointer;">
                        <asp:Image ID="pnlCollapsible_Signatories_Image1" runat="server" ImageAlign="AbsMiddle" />
                        Approval

                    </p>
                </asp:Panel>
                <asp:Panel ID="pnlSignatories" runat="server">
                    <table class="tbl-content-cms approvalTable">
                        <tr>
                            <td class="tdRight" style="width: 250px">Prepared By
                            </td>
                            <td style="width: 100px">

                                <asp:DropDownList ID="ddlPreparedBy" runat="server" SkinID="WithOutJquery" EnableTheming="false"
                                    CssClass="DropDown">
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvPreparedBy" runat="server" CssClass="error" ErrorMessage="Prepared By is required."
                                    ControlToValidate="ddlPreparedBy" EnableClientScript="False">*</asp:RequiredFieldValidator>
                            </td>

                            <td class="tdLeft">
                                <asp:TextBox ID="txtPreparedDate" runat="server" MaxLength="10"></asp:TextBox><asp:RegularExpressionValidator
                                    ID="revPreparedDate" runat="server" CssClass="error" ErrorMessage="Date is required as dd/mm/yyyy"
                                    ControlToValidate="txtPreparedDate" EnableClientScript="False" ValidationExpression="^(((0[1-9]|[12]\d|3[01])\/(0[13578]|1[02])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|[12]\d|30)\/(0[13456789]|1[012])\/((1[6-9]|[2-9]\d)\d{2}))|((0[1-9]|1\d|2[0-8])\/02\/((1[6-9]|[2-9]\d)\d{2}))|(29\/02\/((1[6-9]|[2-9]\d)(0[48]|[2468][048]|[13579][26])|((16|[2468][048]|[3579][26])00))))$">*</asp:RegularExpressionValidator><asp:RequiredFieldValidator
                                        ID="rfvPreparedDate" runat="server" CssClass="error" ErrorMessage="Prepared Date is required."
                                        ControlToValidate="txtPreparedDate" EnableClientScript="False">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <div id="dvApprovals" runat="server">
                            <tr>

                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy1" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>

                                    <asp:DropDownList ID="ddlCheckedBy" Visible="false" runat="server" SkinID="WithOutJquery" EnableTheming="false"
                                        CssClass="DropDown">
                                    </asp:DropDownList>
                                    <asp:Label ID="ApprovalSequence_1" Text="1" runat="server" Visible="False"></asp:Label>
                                    <asp:Label ID="lblRoutingReason" Text="1" runat="server" Visible="False"></asp:Label>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtCheckedDate" runat="server" Visible="false" MaxLength="10" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved1" runat="server"></asp:Label>
                                <tr>

                                    <td class="tdRight" style="width: 250px">
                                        <asp:Label ID="lblApprovedBy2" runat="server" Visible="False"></asp:Label>
                                    </td>
                                    <td>

                                        <asp:DropDownList ID="ddlApprovedBy" runat="server" Visible="false" SkinID="WithOutJquery" EnableTheming="false"
                                            CssClass="DropDown">
                                        </asp:DropDownList>

                                    </td>

                                    <td>
                                        <asp:TextBox ID="txtApprovedDate" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                        <asp:Label ID="lblStatusApproved2" runat="server"></asp:Label>
                                    </td>
                                </tr>
                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy3" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy3" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtApprovedDate3" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved3" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy4" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy4" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtApprovedDate4" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved4" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy5" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy5" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate5" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved5" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy6" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy6" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate6" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved6" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy7" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy7" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate7" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved7" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy8" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy8" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate8" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved8" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy9" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy9" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate9" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved9" runat="server"></asp:Label>
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblApprovedBy10" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlApprovedBy10" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtApprovedDate10" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusApproved10" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td class="tdRight" style="width: 250px">
                                    <asp:Label ID="lblDisapproved" runat="server" Visible="False"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlDisapproved" runat="server" Visible="false" SkinID="WithOutJquery" Enabled="false" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td>
                                    <asp:TextBox ID="txtDisapproved" runat="server" MaxLength="10" Visible="false" ReadOnly="True"></asp:TextBox>
                                    <asp:Label ID="lblStatusDisapproved" runat="server"></asp:Label>
                                    &nbsp;                         
                                </td>
                            </tr>

                            <tr>
                                <td class="tdRight" style="display: none">Received By Inventory
                                </td>
                                <td class="tdLeft">
                                    <asp:DropDownList ID="ddlReceivedBy" Visible="false" runat="server" SkinID="WithOutJquery" EnableTheming="false" CssClass="DropDown">
                                    </asp:DropDownList>
                                </td>

                                <td class="tdLeft">
                                    <asp:TextBox ID="txtReceivedDate" Visible="false" runat="server" MaxLength="10"></asp:TextBox>&nbsp;                        
                                </td>
                            </tr>
                        </div>
                    </table>

                    <table class="tbl-content-cms">
                        <tr>
                            <td class="tdRight" style="width: 250px">Comments / Justification
                            </td>
                            <td class="tdLeft">
                                <asp:UpdatePanel ID="Ajaxpanel19" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtSendingReasonEdit" runat="server" MaxLength="700" Width="588px" TextMode="MultiLine" Rows="1"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                        <tr>
                            <td class="tdCenter" colspan="2">
                                <asp:UpdatePanel ID="Ajaxpanel15" runat="server">
                                    <ContentTemplate>
                                        <asp:ValidationSummary ID="vsMRR" runat="server" CssClass="error" ShowSummary="false"
                                            Width="473px" ShowMessageBox="True"></asp:ValidationSummary>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="2">
                                <asp:UpdatePanel ID="Ajaxpanel16" runat="server">
                                    <ContentTemplate>
                                        <asp:Button ID="btnSave" AccessKey="S" runat="server" OnClick="btnSave_Click" ValidationGroup="Save" CssClass="button" Text="  Save  " OnClientClick="scrollOnErrors()"></asp:Button>
                                        <asp:Button ID="btnApproved" runat="server" CssClass="button" CausesValidation="true" Visible="false" EnableViewState="false" Text="Approve" OnClientClick="scrollOnErrors()" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                        <asp:Button ID="btnDisApproved" runat="server" CssClass="button" CausesValidation="true" Visible="false" EnableViewState="false" Text="Disapprove" OnClientClick="scrollOnErrors()" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                        <asp:Button ID="btnSentBack" runat="server" CssClass="button" CausesValidation="false" Visible="false" EnableViewState="false" Text="Send Back To Initiator" OnClientClick="scrollOnErrors()" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
                <br />
                <ajaxToolkit:CollapsiblePanelExtender ID="cpeApprovals" runat="server" CollapseControlID="pnlCollapsible_Approvals"
                    ExpandControlID="pnlCollapsible_Approvals" TargetControlID="pnlApprovals" ImageControlID="pnlCollapsible_Approvals_Image1"
                    Enabled="true" ExpandDirection="Vertical" ExpandedImage="~/App_Themes/Main/img/collapsible_pane_arrow_down.png"
                    Collapsed="true" CollapsedImage="~/App_Themes/Main/img/collapsible_pane_arrow_right.png">
                </ajaxToolkit:CollapsiblePanelExtender>
                <asp:Panel ID="pnlCollapsible_Approvals" Visible="false" runat="server" CssClass="collapsible-header">
                    <p class="p" style="cursor: pointer;">
                        <asp:Image ID="pnlCollapsible_Approvals_Image1" runat="server" ImageAlign="AbsMiddle" />
                        Routing

                    </p>
                </asp:Panel>
                <asp:Panel ID="pnlApprovals" runat="server">
                    <br />
                    <asp:UpdatePanel ID="UpdatePanel32" runat="server">
                        <ContentTemplate>
                            <asp:GridView ID="gvForwardSummary" Width="100%" runat="server" AutoGenerateSelectButton="false"
                                AutoGenerateColumns="false" ShowFooter="false" SkinID="WithOutPaging">
                                <Columns>
                                    <asp:BoundField DataField="User_ID" HeaderText="Sent By"></asp:BoundField>
                                    <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm:ss}" DataField="Sent_Date"
                                        HeaderText="Sent Date"></asp:BoundField>
                                    <asp:BoundField DataField="Sent_Comments" HeaderText="Comment" ControlStyle-CssClass="Charactor"></asp:BoundField>
                                </Columns>
                            </asp:GridView>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <div class="gridscroll">
                        <asp:DataGrid ID="dgMRRDetail2" runat="server" Width="100%" DataKeyField="Transaction_ID"
                            AutoGenerateColumns="False" ShowFooter="True" PageSize="25" AllowSorting="True">
                            <Columns>
                                <asp:TemplateColumn HeaderText="Issue ID">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnIssueRef" Text='<%#Eval("Transaction_ID")%>'
                                            runat="server" CommandName="Click">
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateColumn>
                                <asp:TemplateColumn HeaderText="Transaction">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnDocument" Text='<%#Eval("Document_Name")%>'
                                            runat="server" CommandName="Click">
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateColumn>
                            </Columns>
                        </asp:DataGrid>
                    </div>
                    <br />
                </asp:Panel>
            </div>

            <div class="clear">
            </div>
            <script type="text/javascript">
                function NavigatePage() {
                    window.location.href = 'javascript:history.go(-1)';
                }
                function IAmSelected(source, eventArgs) {
                    document.getElementById('ctl00_BodyContentPlaceHolder_gvItemDetail_ctl03_hdnItemCode').value = eventArgs.get_value();
                }
                function ServiceSelected(source, eventArgs) {
                    document.getElementById('ctl00_BodyContentPlaceHolder_hdnServiceCode').value = eventArgs.get_value();
                }
            </script>
        </ContentTemplate>
    </asp:UpdatePanel>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="head">
    <link href="../../Assets/css/autocomplete-fix.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .style1 {
            width: 50%;
        }

        .approvalTable td {
            padding-top: 0px;
            padding-bottom: 0px;
        }

        /* Gate Pass: Purchase Order visual theme, scoped to this page.
           All AJAX panel state, Web Forms controls and events stay unchanged. */
        .gp-page, .gp-page * { box-sizing: border-box; }
        .gp-page { font: 14px/1.5 "Segoe UI", Arial, sans-serif; color: #212529; }
        .gp-page .gp-container { min-width: 0; }
        .gp-page .gp-page-header { margin: 0 0 16px; padding: 0; text-align: left; }
        .gp-page .gp-page-title {
            margin: 0 0 4px !important; padding: 0 !important;
            font: 700 28px/1.25 "Segoe UI", Arial, sans-serif !important;
            color: #495057 !important; background: transparent !important; border: 0 !important;
        }
        .gp-page .gp-page-subtitle {
            color: #64748b !important; font-size: 14px !important; font-weight: 400 !important;
            line-height: 1.5 !important; margin: 0 !important; padding: 0 !important;
        }
        .gp-page .gp-required, .gp-page .error { color: #dc3545 !important; }
        .gp-page .gp-content { width: 100%; min-width: 0; }
        .gp-page table.gp-main-form {
            display: block !important; width: 100% !important; max-width: 100% !important;
            height: auto !important; position: static !important; margin: 0 !important;
            padding: 20px 24px !important; background: #fff !important;
            border: 1px solid #e6e9ee !important; border-radius: 8px !important;
            box-shadow: 0 1px 4px rgba(0,0,0,.07); border-spacing: 0 !important;
        }
        .gp-page table.gp-main-form > tbody { display: block !important; width: 100% !important; }
        .gp-page table.gp-main-form > tbody > tr {
            position: static !important; height: auto !important; min-height: 0 !important;
            background: transparent !important; border: 0 !important; margin: 0 0 16px !important;
        }
        .gp-page table.gp-main-form > tbody > tr > td {
            position: static !important; float: none !important; height: auto !important; min-height: 0 !important;
            min-width: 0 !important; width: auto !important; padding: 0 !important;
            text-align: left !important; border: 0 !important; background: transparent !important;
        }
        .gp-page table.gp-main-form > tbody > tr.gp-paired-row:not([style*="display: none"]):not([style*="display:none"]) {
            display: grid !important; grid-template-columns: minmax(0,1fr) minmax(0,1fr);
            grid-template-rows: auto auto; gap: 6px 30px; align-items: start;
        }
        .gp-page table.gp-main-form > tbody > tr.gp-paired-row > td:not([style*="display: none"]):not([style*="display:none"]) {
            display: block !important; max-width: 100% !important;
        }
        .gp-page .gp-paired-row > td:nth-child(1) { grid-column: 1; grid-row: 1; }
        .gp-page .gp-paired-row > td:nth-child(2) { grid-column: 1; grid-row: 2; }
        .gp-page .gp-paired-row > td:nth-child(3) { grid-column: 2; grid-row: 1; }
        .gp-page .gp-paired-row > td:nth-child(4) { grid-column: 2; grid-row: 2; }
        .gp-page table.gp-main-form > tbody > tr > td.tdRight {
            font: 600 14px/1.45 "Segoe UI", Arial, sans-serif !important;
            color: #333 !important; white-space: normal !important;
        }
        .gp-page .gp-main-form .tdLeft > div:not([style*="display: none"]):not([style*="display:none"]) { min-width: 0; max-width: 100%; }
        .gp-page table.gp-main-form > tbody > tr:is(.gp-message-row,.gp-id-row,.gp-clone-row) { display: block; margin-bottom: 8px !important; }
        .gp-page .gp-clone-row { text-align: right; }
        .gp-page #CloID { height: auto !important; }
        .gp-page .gp-main-form .gp-message-row #CloID { height: auto; }
        .gp-page .gp-main-form .gp-message-row:has([id$="lblerror"]:empty):not(:has(a, input:not([type="hidden"]):not([style*="display: none"]):not([style*="display:none"]))) { margin-bottom: 0 !important; }
        .gp-page .gp-main-form .gp-paired-row:not(:has(td > span:not(:empty), input:not([type="hidden"]):not([style*="display: none"]):not([style*="display:none"]), select, textarea, img, a)) { margin-bottom: 0 !important; }
        .gp-page input[type="text"], .gp-page input[type="password"], .gp-page select, .gp-page textarea {
            font: 400 14px/1.5 "Segoe UI", Arial, sans-serif !important;
            color: #495057 !important; background: #fff !important;
            border: 1px solid #ced4da !important; border-radius: 4px !important;
            padding: 7px 12px !important; height: 36px !important; min-height: 36px !important;
            max-width: 100% !important; margin: 0 !important; box-shadow: none !important;
            vertical-align: middle !important;
        }
        .gp-page .gp-main-form input[type="text"], .gp-page .gp-main-form select, .gp-page .gp-main-form textarea {
            width: 100% !important; position: static !important; float: none !important;
        }
        .gp-page textarea { height: auto !important; min-height: 72px !important; resize: vertical; }
        .gp-page input[readonly], .gp-page input:disabled, .gp-page select:disabled, .gp-page textarea:disabled {
            background: #e9ecef !important;
        }
        .gp-page input[type="text"]:focus, .gp-page select:focus, .gp-page textarea:focus {
            border-color: #86b7fe !important; outline: 0; box-shadow: 0 0 0 2px rgba(13,110,253,.15) !important;
        }
        .gp-page input[type="radio"], .gp-page input[type="checkbox"] { accent-color: #0a6fdc; margin: 0 6px 0 0; vertical-align: middle; }
        .gp-page .gp-main-form input[id$="txtExpectedReturndate"],
        .gp-page .gp-main-form input[id$="txtActualReturnDate"] { width: calc(100% - 34px) !important; }
        .gp-page .gp-main-form img[id$="imgExpectedReturndate"],
        .gp-page .gp-main-form img[id$="imgActualReturnDate"] { width: 20px !important; height: 20px !important; margin-left: 6px; vertical-align: middle !important; cursor: pointer; }

        /* Purchase Order blue pill buttons; keep the existing collapsible panels. */
        html body .gp-page input[type="submit"], html body .gp-page input[type="button"],
        html body .gp-page a[id$="btnAddItem"], html body .gp-page a[id$="btnDelItem"],
        html body .gp-page a[id$="btnAttachmentAdd"], html body .gp-page a[id$="btnAttachmentDel"],
        html body .gp-page .collapsible-header {
            background: linear-gradient(180deg,#1e90ff 0%,#0a6fdc 55%,#0058c2 100%) !important;
            color: #fff !important; border: 0 !important; border-radius: 20px !important;
            box-shadow: 0 2px 4px rgba(0,88,194,.25) !important;
            font: 700 12px/1.4 "Segoe UI", Arial, sans-serif !important;
            padding: 6px 16px !important; min-width: 0 !important; width: auto !important;
            height: 32px !important; min-height: 32px !important; max-height: 32px !important;
            text-decoration: none !important; text-shadow: 0 1px 1px rgba(0,0,0,.15);
            cursor: pointer; white-space: nowrap; vertical-align: middle !important;
        }
        html body .gp-page input[type="submit"]:hover, html body .gp-page input[type="button"]:hover,
        html body .gp-page a[id$="btnAddItem"]:hover, html body .gp-page a[id$="btnDelItem"]:hover,
        html body .gp-page a[id$="btnAttachmentAdd"]:hover, html body .gp-page a[id$="btnAttachmentDel"]:hover,
        html body .gp-page .collapsible-header:hover {
            background: linear-gradient(180deg,#1580ee 0%,#0860c4 55%,#004aa6 100%) !important;
            color: #fff !important;
        }
        .gp-page input[type="submit"]:disabled, .gp-page input[type="button"]:disabled { opacity: .55; cursor: not-allowed; }
        .gp-page a[id$="btnAddItem"], .gp-page a[id$="btnDelItem"],
        .gp-page a[id$="btnAttachmentAdd"], .gp-page a[id$="btnAttachmentDel"] { display: inline-block; }
        .gp-page .collapsible-header {
            display: inline-block; position: relative !important; top: auto !important; left: auto !important;
            margin: 8px 0 12px !important; overflow: visible !important; box-sizing: border-box;
        }
        .gp-page .collapsible-header > p.p {
            padding: 0 !important; margin: 0 !important; background: transparent !important;
            border: 0 !important; color: #fff !important; font: inherit !important;
            line-height: 20px !important;
        }
        .gp-page .collapsible-header > p.p img { vertical-align: middle; margin-right: 6px; }
        /* No forced height, display or overflow rules on extender target panels. */
        .gp-page .gp-content .gridscroll {
            width: 100% !important; max-width: 100% !important; overflow-x: auto !important;
            background: #fff !important; border: 1px solid #e6e9ee !important; border-radius: 6px;
        }
        .gp-page table:is([id$="gvSourceDetail"],[id$="gvHistory"],[id$="gvItemDetail"],[id$="gvAttachmentDetail"],[id$="gvForwardSummary"],[id$="dgMRRDetail2"],[id$="gvGPClone"]) {
            width: 100% !important; border-collapse: collapse !important; border-spacing: 0 !important;
            background: #fff !important; font-size: 13px !important; color: #212529 !important;
        }
        .gp-page table:is([id$="gvSourceDetail"],[id$="gvHistory"],[id$="gvItemDetail"],[id$="gvAttachmentDetail"],[id$="gvForwardSummary"],[id$="dgMRRDetail2"],[id$="gvGPClone"]) > :is(thead,tbody,tfoot) > tr > th {
            background: #495057 !important; color: #fff !important; padding: 9px 10px !important;
            font-weight: 600 !important; white-space: nowrap; border: 1px solid #dee2e6 !important;
        }
        .gp-page table:is([id$="gvSourceDetail"],[id$="gvHistory"],[id$="gvItemDetail"],[id$="gvAttachmentDetail"],[id$="gvForwardSummary"],[id$="dgMRRDetail2"],[id$="gvGPClone"]) > :is(thead,tbody,tfoot) > tr > td {
            padding: 8px 10px !important; background: #fff !important; border: 1px solid #dee2e6 !important;
            vertical-align: middle !important;
        }
        .gp-page [id$="pnlSignatories"] table.tbl-content-cms {
            width: 100% !important; background: #fff !important; border: 0 !important;
            border-collapse: separate !important; border-spacing: 0 !important;
            position: static !important; padding: 12px 20px !important; margin: 0 !important;
        }
        .gp-page [id$="pnlSignatories"] table.tbl-content-cms > tbody > tr > td {
            border: 0 !important; background: #fff !important; box-shadow: none !important;
            padding: 8px 10px !important; vertical-align: middle !important;
        }
        .gp-page [id$="pnlSignatories"] table.tbl-content-cms td.tdRight {
            font-weight: 600 !important; color: #333 !important; text-align: left !important;
        }
        .gp-page [id$="pnlSignatories"] input[type="submit"] { min-width: 96px !important; margin: 4px 6px !important; }
        .gp-page [id$="pnlCollapsible_AttachmentDetails"] { background: #fff; }
        .gp-page .hiddencol { display: none !important; }

        /* Return Type: radios and labels on one line, level with the input beside them. */
        html body .gp-page [id$="rblIsReturnable"] {
            display: flex !important; flex-wrap: wrap; align-items: center !important;
            min-height: 36px; margin: 0 !important; padding: 0 !important;
        }
        html body .gp-page [id$="rblIsReturnable"] input[type="radio"] {
            position: static !important; float: none !important; width: 16px !important; height: 16px !important;
            margin: 0 8px 0 0 !important; padding: 0 !important; flex: 0 0 16px;
        }
        html body .gp-page [id$="rblIsReturnable"] label {
            display: inline-block !important; float: none !important; width: auto !important;
            margin: 0 28px 0 0 !important; padding: 0 !important; line-height: 20px !important;
            font-weight: 400 !important; cursor: pointer;
        }

        /* Approval: label | name | date on one line; comments start under the name column. */
        html body .gp-page table.approvalTable tr,
        html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms tr:has(textarea) {
            display: flex !important; flex-wrap: nowrap; align-items: center; gap: 20px;
            padding: 6px 0 !important; margin: 0 !important; height: auto !important; min-height: 0 !important;
        }
        html body .gp-page table.approvalTable tr:not(:has(select, input[type="text"])) { display: none !important; }
        html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms tr > td {
            position: static !important; float: none !important; height: auto !important;
            padding: 0 !important; margin: 0 !important;
        }
        html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms tr > td:first-child:not([colspan]) {
            flex: 0 0 220px; width: 220px !important;
        }
        html body .gp-page table.approvalTable tr > td:nth-child(2) { flex: 0 1 260px; width: 260px !important; min-width: 0; }
        html body .gp-page table.approvalTable tr > td:nth-child(3) { flex: 0 1 220px; width: 220px !important; min-width: 0; }
        html body .gp-page [id$="pnlSignatories"] tr:has(textarea) > td:nth-child(2) { flex: 0 1 500px; width: 500px !important; min-width: 0; }
        html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms select,
        html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms input[type="text"] {
            position: static !important; display: block !important; width: 100% !important;
            height: 38px !important; margin: 0 !important;
        }
        html body .gp-page [id$="pnlSignatories"] textarea { width: 100% !important; min-height: 90px !important; }

        /* Date boxes: keep the calendar icon on the same line. */
        html body .gp-page .gp-main-form td.tdLeft:not(#_):has(> img[id*="ReturnDate" i]) { display: flex !important; flex-wrap: wrap; align-items: center; }
        html body .gp-page .gp-main-form td.tdLeft:not(#_) > input[id*="ReturnDate" i] { flex: 1 1 0; min-width: 0; width: auto !important; }
        html body .gp-page .gp-main-form td.tdLeft:not(#_) > img[id*="ReturnDate" i] { flex: 0 0 20px; margin: 0 0 0 8px !important; }
        html body .gp-page .gp-main-form td.tdLeft:not(#_) > input[id*="ReturnDate" i] ~ span { flex-basis: 100%; }

        /* Item and attachment grids: one control height so each row lines up. */
        html body .gp-page [id$="gvItemDetail"] textarea {
            width: 100% !important; min-width: 180px; height: 36px !important; min-height: 36px !important;
        }
        html body .gp-page :is([id$="gvItemDetail"],[id$="gvAttachmentDetail"]) :is(input[type="text"], select) {
            width: 100% !important; min-width: 90px;
        }
        html body .gp-page [id$="gvAttachmentDetail"] input[type="file"] { max-width: 100%; margin: 0 !important; }
        /* Let an open suggestion list extend past the grid instead of being clipped by it. */
        html body .gp-page .gp-content .gridscroll:has(.CompletionListCssClass[style*="visibility: visible"]) { overflow: visible !important; }

        /* Approval: always one line. Validator markers sit beside the box, not under it. */
        html body .gp-page table.approvalTable:not(#_) tr { flex-wrap: nowrap !important; align-items: center !important; }
        html body .gp-page table.approvalTable:not(#_) tr > td:first-child { flex: 0 1 220px !important; width: 220px !important; min-width: 70px; }
        html body .gp-page table.approvalTable:not(#_) tr > td:nth-child(2),
        html body .gp-page table.approvalTable:not(#_) tr > td:nth-child(3) { display: flex !important; flex-wrap: nowrap; align-items: center; min-width: 0; }
        html body .gp-page table.approvalTable:not(#_) tr > td > :is(select, input[type="text"]) { flex: 1 1 0; min-width: 0 !important; }

        /* Item and attachment grids: no border lines. */
        html body .gp-page :is([id$="gvItemDetail"],[id$="gvAttachmentDetail"]):not(#_),
        html body .gp-page :is([id$="gvItemDetail"],[id$="gvAttachmentDetail"]):not(#_) > * > tr,
        html body .gp-page :is([id$="gvItemDetail"],[id$="gvAttachmentDetail"]):not(#_) > * > tr > :is(th, td),
        html body .gp-page [id$="pnlItemDetails"] .gridscroll:not(#_) { border: 0 !important; box-shadow: none !important; }
        /* Stops the one-line Description box showing a scrollbar. */
        html body .gp-page [id$="gvItemDetail"]:not(#_) textarea { padding: 6px 10px !important; line-height: 20px !important; overflow: hidden !important; }

        @media (max-width: 767px) {
            html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms tr:has(textarea) { flex-wrap: wrap; gap: 6px; }
            html body .gp-page [id$="pnlSignatories"] table.tbl-content-cms tr:has(textarea) > td:not([colspan]) { flex: 0 0 100% !important; width: 100% !important; }
            .gp-page table.gp-main-form { padding: 16px !important; }
            .gp-page table.gp-main-form > tbody > tr.gp-paired-row {
                grid-template-columns: minmax(0,1fr); grid-template-rows: auto; gap: 6px;
            }
            .gp-page .gp-paired-row > td:nth-child(n) { grid-column: 1; grid-row: auto; }
            .gp-page .gp-paired-row > td:nth-child(3) { margin-top: 8px; }
        }
    </style>
    <script type="text/javascript">

        function SelectedValue(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnIssueToID.ClientID%>');

            var CompanyId = document.getElementById('<% = hdnCompanyId.ClientID%>');
            DepCode.value = evalue;
            var name = source._element.value.split(' | ');
            var SplittedString = evalue.split(' | ');
            if (SplittedString.length == 3) {
                CompanyId.value = SplittedString[0].trim();
                DepCode.value = SplittedString[1].trim();
                source._element.value = SplittedString[2].trim();
            }
            else {
                DepCode.value = SplittedString[0].trim();
                source._element.value = SplittedString[1].trim();
            }

        }

        function SelectedDepartmentValue(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var ReqForDepCode = document.getElementById('<% = hdnRequestForDepartment.ClientID%>');

            ReqForDepCode.value = evalue;
            var name = source._element.value.split(' | ');
            var SplittedString = evalue.split(' | ');

            ReqForDepCode.value = SplittedString[0].trim();
            source._element.value = SplittedString[1].trim();

        }


        function onclickChkTrunsactionID(s, e) {

            var Transaction_ID = $("#<%=txtTransaction_ID.ClientID%>").val();

            var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;

            if (s.checked == true) {

                if (Transaction_ID != "") {

                    $("#<%=txtTransaction_ID.ClientID%>").val(Transaction_ID + "," + GetSelectedValue);
                }

                else {
                    $("#<%=txtTransaction_ID.ClientID%>").val(GetSelectedValue)

                }
            }
            else {

                var RemoveTransaction_ID = Transaction_ID.replace(GetSelectedValue, '');
                $("#<%=txtTransaction_ID.ClientID%>").val(RemoveTransaction_ID)
            }

        }

        function SelectedItem(source, eventArgs) {
            var evalue = eventArgs.get_value();
            var hdnitemcode = document.getElementById('<% = hdnitemCode.ClientID %>');
            hdnitemcode.value = evalue;
            var name = source._element.value.split(' | ');
            source._element.value = (name[0].trim());
        }

        function scrollOnErrors() {
            setTimeout(function () {
                if ($('.error:visible:not(:contains("*"))').length >= 1) {
                    let loc = $('.error:visible:not(:contains("*"))').first().offset().top;
                    $("html, body").animate({ scrollTop: loc - 30 }, 1000);
                }
            }, 500)
        }

        function cancelClick() {
            $find('modalbehaviorIR').hide();
        }

        function GPcancelClick() {
            $find('GPCloneBehavior').hide();
        }

        function SelectedGPID(GPID) {
            $("#<%=txthdnGPID.ClientID%>").val(GPID);
        }


        function SelectedItemID(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnItemID.ClientID%>');
            DepCode.value = evalue;

            var name = source._element.value.split(' | ');
            $("#hdnItemID").val(name[0].trim());
            DepCode.value = name[0].trim();
            console.log(DepCode);
            source._element.value = name[1].trim();
        }

</script>

</asp:Content>