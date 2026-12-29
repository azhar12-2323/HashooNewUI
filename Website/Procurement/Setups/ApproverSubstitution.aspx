<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApproverSubstitution.aspx.cs" MasterPageFile="~/MasterPage.master" Inherits="Procurement_Setups_ApproverSubstitution" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <style type="text/css">
        .hashoo-card label.hashoo-form-label::before,
        .hashoo-card label.hashoo-form-label::after {
            content: none !important;
        }

        html body form .hashoo-card input.hashoo-form-control::placeholder,
        html body form .hashoo-card textarea.hashoo-form-control::placeholder {
            color: #6c757d !important;
            font-style: normal !important;
            opacity: 1 !important;
        }

        .hashoo-card .chzn-container,
        .hashoo-container .chzn-container {
            display: none !important;
        }

        html body form .hashoo-card select.hashoo-form-control {
            display: block !important;
            width: 100% !important;
            appearance: auto !important;
            -webkit-appearance: menulist !important;
            -moz-appearance: menulist !important;
        }

        .wf-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
        }

        .aps-date {
            position: relative;
        }

        .aps-date .hashoo-form-control {
            padding-right: 40px !important;
        }

        .aps-date .aps-cal-icon {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            width: 20px;
            height: 20px;
            cursor: pointer;
        }

        .wf-switch {
            display: flex !important;
            align-items: center !important;
            gap: 12px !important;
            min-height: 32px !important;
        }

        .wf-switch > span {
            display: inline-flex !important;
            align-items: center !important;
        }

        .wf-switch input[type="checkbox"] {
            width: 42px !important;
            height: 22px !important;
            appearance: none !important;
            -webkit-appearance: none !important;
            background: #ced4da;
            border-radius: 999px;
            position: relative;
            cursor: pointer;
            transition: background 0.35s ease;
            outline: none;
            margin: 0;
            flex-shrink: 0;
        }

        .wf-switch input[type="checkbox"]::after {
            content: "";
            position: absolute;
            top: 2px;
            left: 2px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: #fff;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.25);
            transition: transform 0.35s ease;
        }

        .wf-switch input[type="checkbox"]:checked {
            background: #198754;
        }

        .wf-switch input[type="checkbox"]:checked::after {
            transform: translateX(20px);
        }

        .wf-switch label {
            font-size: 13px !important;
            font-weight: 600 !important;
            color: #374151 !important;
            margin: 0 !important;
        }

        .wf-search-row {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-end;
            gap: 12px;
        }

        .wf-search-row .wf-search-field {
            flex: 1 1 220px;
            max-width: 320px;
        }

        .aps-grid-wrap,
        html body form .hashoo-table-wrapper.aps-grid-wrap {
            width: 100% !important;
            max-width: 100% !important;
            overflow-x: auto !important;
        }

        html body form table.aps-grid,
        html body form table.hashoo-table.aps-grid {
            width: 100% !important;
            max-width: 100% !important;
            border-collapse: collapse !important;
            margin-bottom: 0 !important;
        }

        html body form table.aps-grid th {
            background: #35465c !important;
            color: #ffffff !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            text-align: center !important;
            vertical-align: middle !important;
            padding: 10px 6px !important;
            white-space: nowrap !important;
        }

        html body form table.aps-grid td {
            text-align: center !important;
            vertical-align: middle !important;
            padding: 10px 6px !important;
            white-space: nowrap !important;
            color: #212529 !important;
        }

        html body form table.aps-grid tr:nth-child(even) td {
            background-color: #f8f9fa !important;
        }

        .hiddencol {
            display: none !important;
        }
    </style>

    <div class="hashoo-container">
        <div class="row hashoo-mb-3">
            <div class="col-12">
                <h4 class="hashoo-page-title">Approver Substitution</h4>
                <p class="hashoo-page-subtitle">Fields marked with <span class="hashoo-text-danger">*</span> are mandatory</p>
            </div>
        </div>

        <asp:UpdatePanel ID="Upd" runat="server">
            <ContentTemplate>
                <div class="hashoo-card hashoo-mb-3">
                    <div class="hashoo-card-body">
                        <div class="hashoo-text-center hashoo-mb-3">
                            <asp:Label ID="lblerror" runat="server" CssClass="hashoo-text-danger" ForeColor="#dc3545"></asp:Label>
                        </div>

                        <div style="display: none;">
                            <asp:HiddenField ID="hdnApproverSubtitutionId" runat="server" />
                            <asp:HiddenField ID="hdnFrom" runat="server" />
                            <asp:HiddenField ID="hdnTo" runat="server" />
                        </div>

                        <div class="hashoo-section-title">Substitution Details</div>

                        <div class="row hashoo-mb-4">
                            <div class="col-md-6">
                                <label class="hashoo-form-label" for="<%= ddlIsImmediate.ClientID %>">Start Substitution Immediately <span class="hashoo-text-danger">*</span></label>
                                <asp:UpdatePanel ID="upIsImmediate" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlIsImmediate" runat="server" EnableTheming="false" CssClass="hashoo-form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlIsImmediate_SelectedIndexChanged">
                                            <asp:ListItem Text="-- Select --" Selected="True" Value="-1"></asp:ListItem>
                                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvIsImmediate" runat="server" ControlToValidate="ddlIsImmediate" InitialValue="-1"
                                            ErrorMessage="Please select an option." CssClass="hashoo-validation-error" ValidationGroup="Save" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <div class="col-md-6">
                                <label class="hashoo-form-label" for="<%= ddlProperty.ClientID %>">Property <span class="hashoo-text-danger">*</span></label>
                                <asp:DropDownList ID="ddlProperty" runat="server" EnableTheming="false" CssClass="hashoo-form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged">
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rteProperty" runat="server" ControlToValidate="ddlProperty" InitialValue="0"
                                    ErrorMessage="Property is required." CssClass="hashoo-validation-error" ValidationGroup="Save" Display="Dynamic" EnableClientScript="false">
                                </asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="row hashoo-mb-4">
                            <div class="col-md-6">
                                <label class="hashoo-form-label" for="<%= txtStartDate.ClientID %>">Start Date</label>
                                <asp:UpdatePanel ID="upStartDate" runat="server">
                                    <ContentTemplate>
                                        <div class="aps-date">
                                            <asp:TextBox ID="txtStartDate" Enabled="false" runat="server" AutoPostBack="true" CssClass="hashoo-form-control readonly" placeholder="dd/MM/yyyy" OnTextChanged="txtStartDate_TextChanged"></asp:TextBox>
                                            <asp:CalendarExtender ID="txtStartDate_CalendarExtender" CssClass="MyCalendar" Format="dd/MM/yyyy"
                                                runat="server" Enabled="True" TargetControlID="txtStartDate" PopupButtonID="imgStartDate">
                                            </asp:CalendarExtender>
                                            <asp:Image ID="imgStartDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" CssClass="aps-cal-icon" />
                                        </div>
                                        <asp:RegularExpressionValidator ID="revStartDate" runat="server" ControlToValidate="txtStartDate" ErrorMessage="Please Enter a valid date in the format (dd/mm/yyyy)" CssClass="hashoo-validation-error" ValidationGroup="Save" Display="Dynamic" EnableClientScript="false" ValidationExpression="(((0|1)[0-9]|2[0-9]|3[0-1])\/(0[1-9]|1[0-2])\/((19|20)\d\d))$"></asp:RegularExpressionValidator>
                                        <asp:RequiredFieldValidator ID="rfvStartDate" runat="server" ControlToValidate="txtStartDate"
                                            ErrorMessage="Start Date is required." CssClass="hashoo-validation-error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <div id="divEndDate" runat="server" class="col-md-6">
                                <label class="hashoo-form-label" for="<%= txtEndDate.ClientID %>">End Date</label>
                                <asp:UpdatePanel ID="upEndDate" runat="server">
                                    <ContentTemplate>
                                        <div class="aps-date">
                                            <asp:TextBox ID="txtEndDate" Enabled="false" runat="server" AutoPostBack="true" CssClass="hashoo-form-control readonly" placeholder="dd/MM/yyyy" OnTextChanged="txtEndDate_TextChanged"></asp:TextBox>
                                            <asp:CalendarExtender ID="txtEndDate_CalendarExtender" CssClass="MyCalendar" Format="dd/MM/yyyy"
                                                runat="server" Enabled="True" TargetControlID="txtEndDate" PopupButtonID="imgEndDate">
                                            </asp:CalendarExtender>
                                            <asp:Image ID="imgEndDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" CssClass="aps-cal-icon" />
                                        </div>
                                        <asp:RegularExpressionValidator ID="revEndDate" runat="server" ControlToValidate="txtEndDate" ErrorMessage="Please Enter a valid date in the format (dd/mm/yyyy)" CssClass="hashoo-validation-error" ValidationGroup="Save" Display="Dynamic" EnableClientScript="false" ValidationExpression="(((0|1)[0-9]|2[0-9]|3[0-1])\/(0[1-9]|1[0-2])\/((19|20)\d\d))$"></asp:RegularExpressionValidator>
                                        <asp:RequiredFieldValidator ID="rfvEndDate" runat="server" ControlToValidate="txtEndDate"
                                            ErrorMessage="End Date is required." CssClass="hashoo-validation-error" Display="Dynamic" EnableClientScript="true" ValidationGroup="Save"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>

                        <div class="row hashoo-mb-4">
                            <div class="col-md-6">
                                <label class="hashoo-form-label" for="<%= txtUserFrom.ClientID %>">From <span class="hashoo-text-danger">*</span></label>
                                <asp:UpdatePanel ID="upUserFrom" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtUserFrom" runat="server" Enabled="True" TextMode="SingleLine" CssClass="hashoo-form-control" placeholder="Search employee"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvUserFrom" runat="server" ControlToValidate="txtUserFrom"
                                            ErrorMessage="From is required." CssClass="hashoo-validation-error" Display="Dynamic" EnableClientScript="True">
                                        </asp:RequiredFieldValidator>
                                        <asp:AutoCompleteExtender ID="aceUserFrom" runat="server" ServiceMethod="GetEmployeesList"
                                            TargetControlID="txtUserFrom" CompletionListElementID="DivFrom" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedUserFromID">
                                        </asp:AutoCompleteExtender>
                                        <div id="DivFrom">
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <div class="col-md-6">
                                <label class="hashoo-form-label" for="<%= txtUserTo.ClientID %>">To <span class="hashoo-text-danger">*</span></label>
                                <asp:UpdatePanel ID="upUserTo" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtUserTo" runat="server" Enabled="True" TextMode="SingleLine" CssClass="hashoo-form-control" placeholder="Search employee"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvUserTo" runat="server" ControlToValidate="txtUserTo"
                                            ErrorMessage="To is required." CssClass="hashoo-validation-error" Display="Dynamic" EnableClientScript="True">
                                        </asp:RequiredFieldValidator>
                                        <asp:AutoCompleteExtender ID="aceUserTo" runat="server" ServiceMethod="GetEmployeesList"
                                            TargetControlID="txtUserTo" CompletionListElementID="DivTo" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedUserToID">
                                        </asp:AutoCompleteExtender>
                                        <div id="DivTo">
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="row hashoo-mb-4">
                            <div class="col-md-6">
                                <label class="hashoo-form-label">Active</label>
                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <div class="wf-switch">
                                            <asp:CheckBox ID="chkIsActive" runat="server" />
                                            <label for="<%= chkIsActive.ClientID %>">Active</label>
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <div class="col-md-6">
                                <label class="hashoo-form-label">Employee Resigned</label>
                                <asp:UpdatePanel ID="UpdatePanel56" runat="server">
                                    <ContentTemplate>
                                        <div class="wf-switch">
                                            <asp:CheckBox ID="chkIsResigned" runat="server" AutoPostBack="true" OnCheckedChanged="chkIsResigned_CheckedChanged" />
                                            <label for="<%= chkIsResigned.ClientID %>">Employee Resigned</label>
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>

                        <div class="wf-actions hashoo-mt-3">
                            <asp:Button ID="btnSave" runat="server" CssClass="hashoo-btn hashoo-btn-primary" ValidationGroup="Save" Text="Save" OnClick="btnSave_Click"></asp:Button>
                            <asp:Button ID="btnReset" runat="server" CssClass="hashoo-btn hashoo-btn-secondary" Text="Reset" CausesValidation="false" OnClick="btnReset_Click"></asp:Button>
                        </div>
                    </div>
                </div>

                <div class="hashoo-card">
                    <div class="hashoo-card-body">
                        <div class="hashoo-section-title">Existing Substitutions</div>

                        <div class="wf-search-row hashoo-mb-4">
                            <div class="wf-search-field">
                                <label class="hashoo-form-label" for="<%= ddlSearchProperty.ClientID %>">Property</label>
                                <asp:DropDownList ID="ddlSearchProperty" runat="server" EnableTheming="false" CssClass="hashoo-form-control">
                                </asp:DropDownList>
                            </div>
                            <div class="wf-search-field">
                                <label class="hashoo-form-label" for="<%= txtSearchDate.ClientID %>">Date</label>
                                <div class="aps-date">
                                    <asp:TextBox ID="txtSearchDate" Enabled="false" runat="server" AutoPostBack="true" CssClass="hashoo-form-control readonly" placeholder="dd/MM/yyyy" OnTextChanged="txtStartDate_TextChanged"></asp:TextBox>
                                    <asp:CalendarExtender ID="ceSearchDate" CssClass="MyCalendar" Format="dd/MM/yyyy"
                                        runat="server" Enabled="True" TargetControlID="txtSearchDate" PopupButtonID="imgSearchDate">
                                    </asp:CalendarExtender>
                                    <asp:Image ID="imgSearchDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" CssClass="aps-cal-icon" />
                                </div>
                            </div>
                            <div>
                                <label class="hashoo-form-label">&nbsp;</label>
                                <asp:Button ID="btnFind" AccessKey="F" runat="server" OnClick="btnFind_Click" ValidationGroup="Find" CssClass="hashoo-btn hashoo-btn-primary" Text="View"></asp:Button>
                            </div>
                        </div>

                        <div class="aps-grid-wrap">
                            <asp:GridView ID="gv_ApproverSubstitution" runat="server" EnableTheming="false" CssClass="hashoo-table table table-hover aps-grid" GridLines="None" CellPadding="0" CellSpacing="0" Width="100%" DataKeyNames="Setup_Approver_Substitution_Id" OnSelectedIndexChanged="gv_ApproverSubstitution_SelectedIndexChanged" AutoGenerateColumns="false" AutoGenerateSelectButton="True" EmptyDataText="No Data Found.">
                        <Columns>

                            <asp:BoundField DataField="Setup_Approver_Substitution_Id" HeaderText="ID" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" />
                            <asp:BoundField DataField="Branch_Id" HeaderText="Branch_Id" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" />
                            <asp:BoundField DataField="User_Id_From" HeaderText="User_Id_From" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" />
                            <asp:BoundField DataField="User_Id_To" HeaderText="User_Id_To" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" />

                            <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                            <asp:BoundField DataField="Start_Date" HeaderText="Start Date" DataFormatString="{0:dd/MM/yyyy}"/>
                            <asp:BoundField DataField="End_Date" HeaderText="End Date" DataFormatString="{0:dd/MM/yyyy}"/>
                            <asp:BoundField DataField="Is_Immediate" HeaderText="Start Immediate" />
                            <asp:BoundField DataField="Is_Resigned" HeaderText="Functional Code" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" />
                            <asp:BoundField DataField="From" HeaderText="From" />
                            <asp:BoundField DataField="To" HeaderText="To" />
                            <asp:BoundField DataField="Is_Closed" HeaderText="Closed" />

                            <asp:BoundField DataField="Created_By" HeaderText="Created By" />
                            <asp:BoundField DataField="Created_Date" HeaderText="Created Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="Modified_By" HeaderText="Modified By" />
                            <asp:BoundField DataField="Modified_Date" HeaderText="Modified Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="Is_Active" HeaderText="Active" />

                        </Columns>
                    </asp:GridView>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="head">
    <script type="text/javascript">
        function SelectedUserFromID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtUserFrom.ClientID%>").val(name[1].trim())
            $("#<%=hdnFrom.ClientID%>").val(name[0].trim())
        }
        function SelectedUserToID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtUserTo.ClientID%>").val(name[1].trim())
            $("#<%=hdnTo.ClientID%>").val(name[0].trim())
        }
    </script>
</asp:Content>

