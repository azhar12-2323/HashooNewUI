<%@ Page Title="" Language="C#" EnableViewStateMac="true" EnableEventValidation="false" MaintainScrollPositionOnPostback="true" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="CreateMasterCatalogue.aspx.cs" Inherits="CreateMasterCatalogue" %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="server">

    <!-- Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />

    <style>
        html body form .tab-content .hashoo-card,
        html body .tab-content .hashoo-card,
        .tab-content .hashoo-card { margin-top: 0 !important; }

        .tab-content { padding-top: 0 !important; }
        .tab-pane { margin-top: 0 !important; padding-top: 0 !important; }

        .row.mb-4 [class*="col-"] { padding-right: 20px !important; padding-left: 0 !important; }
        .row.mb-4 [class*="col-"]:last-child { padding-right: 0 !important; }

        #form1 .hashoo-transaction .row.mb-4 { margin-bottom: 8px !important; }
        .mc-label { margin-bottom: 4px; font-size: 13px; font-weight: 600; color: #374151; display: block; }
        #form1 .hashoo-transaction .mc-label { margin-bottom: 4px !important; font-size: 13px !important; }

        [id$="ddlSupplier"], [id$="ddlOverGroupCategory"] {
            max-width: 100% !important; width: 100% !important;
            white-space: normal !important; overflow: hidden !important; text-overflow: ellipsis !important;
        }
        [id$="ddlSupplier"] option, [id$="ddlOverGroupCategory"] option {
            white-space: normal !important; word-wrap: break-word !important; overflow-wrap: break-word !important;
        }

        /* ===== Blue rounded pill buttons (all buttons same as reference) ===== */
        .hashoo-main-content .hashoo-btn,
        .hashoo-main-content input.hashoo-btn,
        .hashoo-main-content a.hashoo-btn {
            display: inline-block;
            border: 0 !important;
            border-radius: 50px !important;
            padding: 6px 16px !important;
            font-size: 11px !important;
            font-weight: 600 !important;
            line-height: 1.4 !important;
            color: #fff !important;
            background: #0b6bdf !important;
            cursor: pointer;
            text-decoration: none !important;
            box-shadow: none !important;
        }
        .hashoo-main-content .hashoo-btn:hover { background: #0a58b8 !important; }

        /* ===== Blue rounded pill tabs ===== */
        .hashoo-main-content .hashoo-tabs {
            display: flex; flex-wrap: wrap; gap: 8px;
            list-style: none; margin: 0; padding: 0 4px 8px 4px;
            border-bottom: 0 !important;
        }
        .hashoo-main-content .hashoo-tabs .nav-link {
            border: 0 !important;
            border-radius: 50px !important;
            padding: 6px 16px !important;
            font-size: 11px !important;
            font-weight: 600 !important;
            color: #fff !important;
            background: #0b6bdf !important;
        }
        .hashoo-main-content .hashoo-tabs .nav-link.active { background: #0a58b8 !important; }

        /* Only the active tab pane is visible */
        #mcTabsContent > .tab-pane { display: none !important; }
        #mcTabsContent > .tab-pane.active { display: block !important; }

    </style>

    <!-- Loading Panel Overlay (outside UpdatePanel so it survives partial renders) -->
    <div id="loadingPanel" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0, 0, 0, 0.5); z-index: 9999; justify-content: center; align-items: center;">
        <div style="background: white; padding: 30px 40px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); text-align: center;">
            <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem; border-width: 0.3em;">
                <span class="sr-only">Loading...</span>
            </div>
            <p style="margin-top: 15px; margin-bottom: 0; font-size: 16px; color: #333; font-weight: 500;">Processing, please wait...</p>
        </div>
    </div>

    <asp:UpdatePanel ID="UpdatePanel211" runat="server">
        <ContentTemplate>

            <div class="hashoo-main-content hashoo-transaction">
                <div class="hashoo-container">

                    <!-- Page Header -->
                    <div class="hashoo-page-header d-flex justify-content-between align-items-center">
                        <div>
                            <h4 class="hashoo-page-title mb-1">Create Master Catalogue</h4>
                            <p class="hashoo-page-subtitle mb-0">Fields marked with <span class="text-danger">*</span> are mandatory</p>
                        </div>
                        <div>
                            <asp:LinkButton ID="lbtnRef" runat="server" Visible="false" CssClass="hashoo-btn hashoo-btn-primary hashoo-btn-sm" OnClick="lbtnRef_Click">
                                <i class="fa fa-print"></i> Print MC
                            </asp:LinkButton>
                        </div>
                        <div>
                            <div style="display: none">
                                <asp:Button ID="Button1" runat="server" Text="Cancel" />
                            </div>
                            <asp:Button ID="btnMCTemplateClone" runat="server" CssClass="hashoo-btn hashoo-btn-primary hashoo-btn-sm" Text="Clone MC"
                                UseSubmitBehavior="false" CausesValidation="false" OnClick="btnMCTemplateClone_Click" />
                        </div>
                    </div>

                    <!-- Clone MC popup -->
                    <div id="CloID" runat="server">

                        <ajaxToolkit:ModalPopupExtender ID="mpClone" runat="server" PopupControlID="PanelMCClone" BehaviorID="MCCloneBehavior"
                            TargetControlID="btnMCTemplateClone" OkControlID="btnMCTemplateClone" BackgroundCssClass="Background_AZ">
                        </ajaxToolkit:ModalPopupExtender>

                        <asp:Panel ID="PanelMCClone" runat="server" CssClass="Popup_PRAZ">

                            <div class="Item-Dailog-content-header">
                                <div style="width: 200px !important; font-size: 12px">
                                    <p>MC ID</p>
                                </div>
                                <div style="display: block;">
                                    <div class="AHSearchWrapper" style="margin: -30px -2px -3px 90px; width: 520px">

                                        <asp:TextBox ID="txtMcItemSearch" runat="server" SkinID="ah-textbox-dashboard"
                                            placeholder="Search by Master Catalogue ID" MaxLength="100"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="aceSearchByItemonMCClone" runat="server" ServiceMethod="GetItemsByCategoryId"
                                            TargetControlID="txtMcItemSearch" CompletionListElementID="Div4" CompletionInterval="0"
                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                        </asp:AutoCompleteExtender>
                                        <asp:Button ID="btnMcCloneSearch" runat="server" SkinID="ah-btn-dashboard" Text="Search" OnClick="btnMcCloneSearch_Click" />

                                    </div>
                                    <div id="Div4" style="width: 290px !important;"></div>
                                </div>

                                <span style="font-size: 12px; float: left; margin-top: -66px;">
                                    <asp:Label ID="lblErrorClone" runat="server" CssClass="error"></asp:Label>
                                </span>

                                <span id="ahMCClone">
                                    <i class="fa fa-times-circle" style="font-size: 24px; float: right; margin-top: -70px;" onclick="MccancelClick();return false;" aria-hidden="true"></i>
                                </span>
                            </div>

                            <div style="margin-left: 543px; margin-bottom: 20px;">
                                <asp:Button ID="btnClone" runat="server" Text="Select" OnClick="btnClone_Click" />
                            </div>

                            <div style="width: 660px; height: 400px; overflow-y: scroll; position: relative; left: -10px; margin-top: 0;">
                                <asp:GridView ID="gvMCClone" EmptyDataText="No MC is available." DataKeyNames="BPO_ID" AutoGenerateColumns="false" runat="server" SkinID="WithOutPaging">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:RadioButton ID="rbdMCIds" ClientIDMode="Static" GroupName="Fruits" runat="server" Checked='<%# Convert.ToBoolean(Eval("Status_ID")) %>' onchange='<%# "SelectedMCID(" + Eval("BPO_ID").ToString() + ")"%>' AutoPostBack="true" OnCheckedChanged="rbdMCIds_CheckedChanged" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField HeaderText="MC ID" DataField="Transaction_ID" />
                                        <asp:BoundField HeaderText="Major Group Category" DataField="SecondLevelCategoryName" />
                                        <asp:BoundField HeaderText="MC Date" DataFormatString="{0:dd/MM/yyyy}" DataField="Created_Date" />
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

                    <!-- Hidden fields / state controls (same IDs as original) -->
                    <div style="display: none">
                        <asp:TextBox ID="txthdnApprovalSequence" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtApprovals" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txthdnMCID" runat="server"></asp:TextBox>
                        <asp:HiddenField ID="hdnItemID" runat="server" />
                    </div>
                    <asp:TextBox ID="txtPaymentTerm" Visible="false" runat="server"></asp:TextBox>
                    <asp:TextBox ID="Prepare_By_Employee_ID" Visible="false" runat="server"></asp:TextBox>
                    <asp:RadioButton ID="IsthislastApproval" Visible="false" runat="server"></asp:RadioButton>
                    <asp:CheckBox ID="chkbx_Is_LastApproval" Visible="false" runat="server"></asp:CheckBox>
                    <asp:Label ID="lbl_PreparedBy_BranchId" runat="server" Visible="false"></asp:Label>

                    <!-- Main Form Card -->
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <!-- Error / info message (auto hidden when empty) -->
                                    <div id="dvMsg" runat="server" class="alert alert-dismissible fade show" role="alert" style="margin-bottom: 20px;">
                                        <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                                    </div>

                                    <!-- Revision Type -->
                                    <div class="row mb-4" id="RevisionType" runat="server">
                                        <div class="col-md-6">
                                            <span class="mc-label">
                                                <asp:Label ID="lblIsDateRevsion" Text="Revision Type" runat="server"></asp:Label>
                                            </span>
                                            <div>
                                                <asp:RadioButton ID="rdbDateRevision" Text="Date Revision" runat="server" GroupName="A" AutoPostBack="true" OnCheckedChanged="rdbDateRevision_CheckedChanged" CssClass="form-check-inline me-3" />
                                                <asp:RadioButton ID="rdbFullRevision" Text="Full Revision" runat="server" GroupName="A" AutoPostBack="true" OnCheckedChanged="rdbFullRevision_CheckedChanged" CssClass="form-check-inline" />
                                            </div>
                                        </div>
                                    </div>

                                    <!-- ID -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <span class="mc-label">
                                                <asp:Label ID="lblBPOID" Visible="false" runat="server">ID</asp:Label>
                                                <span id="spanBPOID" runat="server" visible="false" class="text-danger">*</span>
                                            </span>
                                            <asp:TextBox ID="txtBPOID" runat="server" Visible="false" ReadOnly="True" CssClass="hashoo-form-control" Style="width: 70%;"></asp:TextBox>
                                        </div>
                                    </div>

                                    <!-- Effective / Expiry / RFQ Date -->
                                    <div class="row mb-4">
                                        <div class="col-md-4">
                                            <span class="mc-label">Effective Date <span class="text-danger">*</span></span>
                                            <div class="d-flex align-items-center" style="width: 90%;">
                                                <asp:TextBox ID="EffectiveDate" Enabled="false" runat="server" MaxLength="10" CssClass="hashoo-form-control" ReadOnly="false" Style="flex: 1;"></asp:TextBox>
                                                <asp:Image ID="imgEffectiveDate" runat="server" CommandArgument='<%# (UserProfileInfo.GetProfile.CompanyID.ToString() == "1" ?  Visible=false :  Visible=true)%>' ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer; margin-left: 5px;" />
                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server" TargetControlID="EffectiveDate" Format="dd/MM/yyyy" PopupButtonID="imgEffectiveDate"></ajaxToolkit:CalendarExtender>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvEffectiveDate" runat="server" ControlToValidate="EffectiveDate"
                                                ErrorMessage="Effective Date is required." CssClass="text-danger small" ValidationGroup="AddItems" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">Expiry Date <span class="text-danger">*</span></span>
                                            <div class="d-flex align-items-center" style="width: 90%;">
                                                <asp:TextBox ID="ValidityTextBox" Enabled="false" runat="server" MaxLength="10" OnTextChanged="ValidityTextBox_TextChanged" AutoPostBack="true" CssClass="hashoo-form-control" ReadOnly="false" Style="flex: 1;"></asp:TextBox>
                                                <asp:Image ID="imgValidityDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer; margin-left: 5px;" />
                                                <ajaxToolkit:CalendarExtender ID="ValidityCalender" CssClass="MyCalendar" runat="server" TargetControlID="ValidityTextBox" Format="dd/MM/yyyy" PopupButtonID="imgValidityDate"></ajaxToolkit:CalendarExtender>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvValidityDate" runat="server" ControlToValidate="ValidityTextBox"
                                                ErrorMessage="Expiry Date is required." CssClass="text-danger small" ValidationGroup="AddItems" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">RFQ/Quotation Date <span class="text-danger">*</span></span>
                                            <div class="d-flex align-items-center" style="width: 90%;">
                                                <asp:TextBox ID="txtRfqDate" Enabled="false" runat="server" MaxLength="10" CssClass="hashoo-form-control" ReadOnly="false" Style="flex: 1;"></asp:TextBox>
                                                <asp:Image ID="imgRfqDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer; margin-left: 5px;" />
                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender2" CssClass="MyCalendar" runat="server" TargetControlID="txtRfqDate" Format="dd/MM/yyyy" PopupButtonID="imgRfqDate"></ajaxToolkit:CalendarExtender>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvQuotationDate" runat="server" ControlToValidate="txtRfqDate"
                                                ErrorMessage="RFQ/Quotation Date is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <!-- Supplier / Property / RFQ Ref -->
                                    <div class="row mb-4 g-3">
                                        <div class="col-md-4">
                                            <span class="mc-label">Supplier <span class="text-danger">*</span></span>
                                            <asp:DropDownList ID="ddlSupplier" OnSelectedIndexChanged="ddlSupplier_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="hashoo-form-control"></asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvSupplier" ControlToValidate="ddlSupplier"
                                                ErrorMessage="Supplier is required." Display="Dynamic" ValidationGroup="AddItems" runat="server" CssClass="text-danger small"></asp:RequiredFieldValidator>
                                            <asp:CheckBox ID="chkbx_Distributor" runat="server" Visible="false" Text="Allow Distributors" AutoPostBack="true" OnCheckedChanged="chkbx_Distributor_CheckedChanged" CssClass="mt-2" />
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">Property <span class="text-danger">*</span></span>
                                            <asp:HiddenField ID="hdnAMRAttachment" runat="server"></asp:HiddenField>
                                            <asp:TextBox ID="txtBranch" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvProperty" runat="server" ControlToValidate="txtBranch"
                                                ErrorMessage="Property is required." CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddItems"></asp:RequiredFieldValidator>
                                            <asp:Panel ID="PnlCust" runat="server" CssClass="PnlDesignBranches">
                                                <asp:CheckBox ID="chkAll" Visible="false" Text="Select All" OnCheckedChanged="chkAll_CheckedChanged" runat="server" AutoPostBack="true" />
                                                <asp:CheckBoxList ID="cblBranch" runat="server" DataTextField="Branch_Name" DataValueField="Branch_ID" AutoPostBack="true" OnTextChanged="cblBranch_TextChanged"></asp:CheckBoxList>
                                            </asp:Panel>
                                            <asp:PopupControlExtender ID="PceSelectCustomer" runat="server" TargetControlID="txtBranch" PopupControlID="PnlCust" Position="Bottom"></asp:PopupControlExtender>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">RFQ/Quotation Ref. No. <span class="text-danger">*</span></span>
                                            <asp:TextBox ID="txtQuotationID" placeholder="RFQ/Quotation Ref. No." runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvQuotationID" ControlToValidate="txtQuotationID"
                                                ErrorMessage="RFQ/Quotation Ref. No. is required." runat="server" ValidationGroup="FinalSave" Display="Dynamic" CssClass="text-danger small"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <!-- Supplier Details / Expiry Alert / Over Group -->
                                    <div class="row mb-4 g-3">
                                        <div class="col-md-4">
                                            <span class="mc-label">Supplier Details</span>
                                            <asp:Label ID="lblSupplierDetails" runat="server" CssClass="hashoo-form-control" Style="display: block; min-height: 38px; background-color: #f8f9fa !important; color: #6c757d !important;"></asp:Label>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">Expiry Alert <span class="text-danger">*</span></span>
                                            <asp:TextBox ID="txtExpiryAlert" placeholder="Expiry Alert" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvExpiryAlert" ControlToValidate="txtExpiryAlert"
                                                ErrorMessage="Expiry Alert is required." runat="server" Display="Dynamic" ValidationGroup="FinalSave" CssClass="text-danger small"></asp:RequiredFieldValidator>
                                            <asp:FilteredTextBoxExtender ID="fteExpiryAlert" runat="server" TargetControlID="txtExpiryAlert" FilterType="Numbers"></asp:FilteredTextBoxExtender>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">Over Group Category <span class="text-danger">*</span></span>
                                            <asp:DropDownList ID="ddlOverGroupCategory" OnSelectedIndexChanged="ddlOverGroupCategory_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="hashoo-form-control"></asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvOverGroupID" runat="server" ControlToValidate="ddlOverGroupCategory"
                                                ErrorMessage="Over Group Category is required." CssClass="text-danger small" ValidationGroup="AddItems" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <!-- Cost Reduction / Avoidance -->
                                    <div class="row mb-4">
                                        <div class="col-md-4"></div>
                                        <div class="col-md-4">
                                            <span class="mc-label">
                                                <asp:Label ID="lblCReduction" Text="Cost Reduction" runat="server"></asp:Label>
                                            </span>
                                            <asp:TextBox ID="txtCReduction" runat="server" placeholder="Cost Reduction" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                        </div>
                                        <div class="col-md-4">
                                            <span class="mc-label">
                                                <asp:Label ID="lblCAvoidance" Text="Cost Avoidance" runat="server" Visible="true"></asp:Label>
                                            </span>
                                            <asp:TextBox ID="txtCAvoidance" runat="server" placeholder="Cost Avoidance" Visible="true" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                        </div>
                                    </div>

                                    <!-- Payment Terms / One Time / Version -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <span class="mc-label">Payment Terms <span class="text-danger">*</span></span>
                                            <div class="d-flex gap-2">
                                                <asp:DropDownList ID="ddlPaymentTerms" runat="server" CssClass="hashoo-form-control" Style="flex: 1; min-width: 0;"></asp:DropDownList>
                                                <asp:TextBox ID="txtPaymentTerms" MaxLength="500" placeholder="Payment Terms" runat="server" CssClass="hashoo-form-control" Style="flex: 1; min-width: 0;"></asp:TextBox>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvPaymentTerms" runat="server" ControlToValidate="ddlPaymentTerms"
                                                ErrorMessage="Payment Terms is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-md-3">
                                            <span class="mc-label">One Time</span>
                                            <div>
                                                <asp:CheckBox ID="chkbx_OneTime" CssClass="CheckBoxChecked" runat="server" OnCheckedChanged="chkbx_OneTime_CheckedChanged" Checked="false" AutoPostBack="true" />
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <span class="mc-label">
                                                <asp:Label ID="lblVersion" Text="Version" runat="server" Visible="false"></asp:Label>
                                            </span>
                                            <asp:Label ID="txtVersion" runat="server" Visible="false" CssClass="form-control-plaintext"></asp:Label>
                                        </div>
                                    </div>

                                    <!-- Delivery Terms / Parent Ref / Add More Property -->
                                    <div class="row mb-4">
                                        <div class="col-md-6">
                                            <span class="mc-label">Delivery Terms <span class="text-danger">*</span></span>
                                            <div class="d-flex gap-2">
                                                <asp:DropDownList ID="ddlDeliveryTerms" runat="server" CssClass="hashoo-form-control" Style="flex: 1; min-width: 0;"></asp:DropDownList>
                                                <asp:TextBox ID="txtDeliveryTerms" MaxLength="500" placeholder="Delivery Terms" runat="server" CssClass="hashoo-form-control" Style="flex: 1; min-width: 0;"></asp:TextBox>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvDeliveryTerms" runat="server" ControlToValidate="ddlDeliveryTerms"
                                                ErrorMessage="Delivery Terms is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-md-3">
                                            <span class="mc-label">
                                                <asp:Label ID="lblParentBPO" Visible="false" runat="server" Text="Parent Ref No."></asp:Label>
                                                <span id="spnParentBPO" runat="server" visible="false" class="text-danger">*</span>
                                            </span>
                                            <asp:TextBox ID="txtParentBPORef" runat="server" placeholder="Parent Ref No." Visible="false" AutoPostBack="true" OnTextChanged="txtParentBPORef_TextChanged" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                            <asp:AutoCompleteExtender ID="acetxtParentBPORef" TargetControlID="txtParentBPORef" ServiceMethod="GetParentBPOWebMethodList"
                                                CompletionListElementID="DivParentBPO" CompletionInterval="0" EnableCaching="True"
                                                MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                CompletionListCssClass="CompletionListCssClass" CompletionListItemCssClass="CompletionListItemCssClass"
                                                CompletionSetCount="30" OnClientItemSelected="SelectedBPOID" runat="server"
                                                UseContextKey="True" />
                                            <asp:RequiredFieldValidator ID="rfvParentBPO" runat="server" Visible="false" ControlToValidate="txtParentBPORef"
                                                ErrorMessage="Parent Ref. No. is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic" Enabled="false"></asp:RequiredFieldValidator>
                                            <asp:HiddenField ID="hdnParentBPORef" runat="server" />
                                            <div id="DivParentBPO"></div>
                                        </div>

                                        <div class="col-md-3">
                                            <span class="mc-label">
                                                <asp:Label ID="lblAddMorePropety" runat="server" Text="Property" Visible="false"></asp:Label>
                                            </span>
                                            <asp:TextBox ID="txtAddMoreBranches" Visible="false" runat="server" CssClass="hashoo-form-control"></asp:TextBox>
                                            <asp:Panel ID="pnlAddMoreBranches" runat="server" Visible="false" CssClass="PnlDesignBranches">
                                                <asp:CheckBoxList ID="cbl_AddMoreBranches" runat="server" DataTextField="Branch_Name" DataValueField="Branch_ID" AutoPostBack="true" OnTextChanged="cblAddMoreBranch_TextChanged"></asp:CheckBoxList>
                                            </asp:Panel>
                                            <asp:PopupControlExtender ID="pceAddMoreBranches" runat="server" TargetControlID="txtAddMoreBranches" PopupControlID="pnlAddMoreBranches" Position="Bottom"></asp:PopupControlExtender>
                                        </div>
                                    </div>

                                    <!-- Bidding Type / Active / RFQ Type -->
                                    <div class="row mb-4">
                                        <div class="col-md-4">
                                            <span class="mc-label">
                                                <asp:Label ID="lblCompetitiveBidding" runat="server" Visible="true">Bidding Type <span class="text-danger">*</span></asp:Label>
                                            </span>
                                            <asp:DropDownList ID="ddlCompetitiveBidding" runat="server" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvCompetitiveBidding" runat="server" ControlToValidate="ddlCompetitiveBidding"
                                                ErrorMessage="Bidding Type is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">Active</span>
                                            <div>
                                                <asp:CheckBox ID="chkIsActive" Enabled="false" runat="server" Checked="true" />
                                            </div>
                                        </div>

                                        <div class="col-md-4">
                                            <span class="mc-label">
                                                <asp:Label ID="lblRFQType" runat="server" Visible="true">RFQ Type <span class="text-danger">*</span></asp:Label>
                                            </span>
                                            <asp:DropDownList ID="ddlRFQType" runat="server" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvRFQType" runat="server" ControlToValidate="ddlRFQType"
                                                ErrorMessage="RFQ Type is required." CssClass="text-danger small" ValidationGroup="FinalSave" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <!-- Reason -->
                                    <div class="row mb-4">
                                        <div class="col-md-12">
                                            <span class="mc-label">
                                                <asp:Label ID="lblReasonBPO" Text="Reason" runat="server" Visible="false"></asp:Label>
                                                <span id="spanReasonBPO" runat="server" class="text-danger" visible="false">*</span>
                                            </span>
                                            <asp:TextBox ID="txtReasonBPO" runat="server" placeholder="Reason" MaxLength="250" Visible="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvtxtReasonPO" runat="server" ControlToValidate="txtReasonBPO" CssClass="text-danger small" Display="Dynamic" Enabled="false" ErrorMessage="Reason is required." ValidationGroup="FinalSave" Visible="false"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <!-- Subject -->
                                    <div class="row mb-4">
                                        <div class="col-md-12">
                                            <span class="mc-label">
                                                <asp:Label ID="lblSubject" runat="server" Text="Subject" Visible="true"></asp:Label>
                                            </span>
                                            <asp:TextBox ID="txtSubject" runat="server" MaxLength="500" placeholder="Subject" Visible="true" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Main Form Card -->
                </div>

                <!-- Tabs -->
                <div class="row mb-3">
                    <div class="col-12">

                        <ul class="nav nav-tabs hashoo-tabs" id="mcTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="items-tab" data-bs-toggle="tab" data-bs-target="#items" type="button" role="tab" aria-controls="items" aria-selected="true">
                                    Item/ArticleDetail
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <asp:Panel ID="pnlCollapsible_History" runat="server" Style="display: contents;">
                                    <button class="nav-link" id="revision-tab" data-bs-toggle="tab" data-bs-target="#revision" type="button" role="tab" aria-controls="revision" aria-selected="false">
                                        Item/ArticleRevision
                                    </button>
                                </asp:Panel>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="attachments-tab" data-bs-toggle="tab" data-bs-target="#attachments" type="button" role="tab" aria-controls="attachments" aria-selected="false">
                                    Attachments
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="terms-tab" data-bs-toggle="tab" data-bs-target="#terms" type="button" role="tab" aria-controls="terms" aria-selected="false">
                                    Special Terms &amp; Conditions
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="terms-condition" data-bs-toggle="tab" data-bs-target="#termscondition" type="button" role="tab" aria-controls="termscondition" aria-selected="false">
                                    Terms &amp; Conditions
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="approvals-tab" data-bs-toggle="tab" data-bs-target="#approvals" type="button" role="tab" aria-controls="approvals" aria-selected="false">
                                    Approval
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <asp:Panel ID="pnlCollapsible_Approvals" runat="server" Style="display: contents;">
                                    <button class="nav-link" id="routing-tab" data-bs-toggle="tab" data-bs-target="#routing" type="button" role="tab" aria-controls="routing" aria-selected="false">
                                        Routing
                                    </button>
                                </asp:Panel>
                            </li>
                        </ul>

                        <div class="tab-content hashoo-tab-content" id="mcTabsContent">

                            <!-- ============ ITEMS ============ -->
                            <div class="tab-pane fade show active" id="items" role="tabpanel" aria-labelledby="items-tab">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">

                                        <div class="row mb-4">
                                            <div class="col-md-12 d-flex gap-2 flex-wrap align-items-center">
                                                <asp:Button ID="btnAddItemArticle" runat="server" UseSubmitBehavior="false" CausesValidation="true" Text="Add Multiple Item/Article" ValidationGroup="AddItems" OnClick="btnAddItemArticle_Click1" CssClass="hashoo-btn hashoo-btn-primary" />
                                                <asp:Button ID="btnTemplateDownload" runat="server" Text="Download Item/Article Template" OnClick="btnTemplateDownload_Click" CssClass="hashoo-btn hashoo-btn-secondary" />
                                                <asp:Button ID="btnBulkUploadItems" runat="server" ValidationGroup="BulkAttachment" Text="Upload Item/Article Template" OnClick="btnBulkUploadItems_Click" OnClientClick="showLoadingPanel(); return true;" CssClass="hashoo-btn hashoo-btn-success" />
                                                <asp:UpdatePanel ID="upd122" runat="server">
                                                    <ContentTemplate>
                                                        <asp:FileUpload ID="fupBulkUpload" runat="server" ValidationGroup="BulkAttachment" CssClass="hashoo-form-control" Style="width: auto;" />
                                                        <asp:RequiredFieldValidator ID="rfvAttachment" runat="server" EnableViewState="False"
                                                            CssClass="text-danger small" EnableClientScript="False" ControlToValidate="fupBulkUpload"
                                                            Display="Dynamic" ValidationGroup="BulkAttachment" ErrorMessage="Attachment is required.">*</asp:RequiredFieldValidator>
                                                    </ContentTemplate>
                                                    <Triggers>
                                                        <asp:PostBackTrigger ControlID="btnBulkUploadItems" />
                                                    </Triggers>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>

                                        <!-- Item selection popup -->
                                        <div style="display: none">
                                            <asp:Button ID="Cancel" runat="server" Text="Cancel" />
                                        </div>

                                        <ajaxToolkit:ModalPopupExtender ID="bpopopup" runat="server" PopupControlID="Panl1" BehaviorID="modalbehavior" TargetControlID="btnAddItemArticle"
                                            CancelControlID="Cancel" BackgroundCssClass="Background_AZ" OkControlID="btnAddItemArticle" OnCancelScript="cancelClick();">
                                        </ajaxToolkit:ModalPopupExtender>

                                        <asp:Panel ID="Panl1" runat="server" CssClass="Popup_AZ">

                                            <div class="Item-Dailog-content-header">
                                                <div style="width: 146px !important">
                                                    <p>Categories &amp; Items</p>
                                                </div>
                                                <div style="display: block;">
                                                    <div class="AHSearchWrapper" style="margin: -30px -2px -3px 165px; width: 600px">
                                                        <asp:TextBox ID="txtSearchGlobally" runat="server" SkinID="ah-textbox-dashboard" placeholder="Search by Item / Article Name" MaxLength="100"></asp:TextBox>
                                                        <asp:AutoCompleteExtender ID="aceSearchByItem" runat="server" ServiceMethod="GetTransactionByItemName"
                                                            TargetControlID="txtSearchGlobally" CompletionListElementID="Div2" CompletionInterval="0"
                                                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                                                            CompletionSetCount="50000" UseContextKey="false" OnClientItemSelected="SelectedItemID">
                                                        </asp:AutoCompleteExtender>
                                                        <asp:Button ID="BtnSearch" runat="server" SkinID="ah-btn-dashboard" Text="Search" OnClick="BtnSearch_Click" />
                                                    </div>
                                                    <div id="Div2" style="width: 290px !important;"></div>
                                                </div>

                                                <span style="font-size: 12px; float: left; margin-top: -66px;">
                                                    <asp:Label ID="lblerror2" runat="server" CssClass="error"></asp:Label>
                                                </span>

                                                <span id="ahDropDownClose">
                                                    <i class="fa fa-times-circle" style="font-size: 24px; float: right; margin-top: -70px;" onclick="cancelClick();return false;" aria-hidden="true"></i>
                                                </span>
                                            </div>

                                            <div style="display: none">
                                                <asp:TextBox ID="txtItemsID" runat="server"></asp:TextBox>
                                                <asp:TextBox ID="ClientTxt" runat="server"></asp:TextBox>
                                                <asp:TextBox ID="txtSupplierIDs" runat="server"></asp:TextBox>
                                                <asp:TextBox ID="txtCatalogIDs" runat="server"></asp:TextBox>
                                                <asp:TextBox ID="txtCatalogItemDetailIDs" runat="server"></asp:TextBox>
                                            </div>

                                            <table>
                                                <tr>
                                                    <td>
                                                        <asp:CheckBox ID="chkbx_MostFrequent" CssClass="MostFrequentCheckBox" runat="server" Text="Most frequently used item" AutoPostBack="true" OnCheckedChanged="chkbx_MostFrequent_CheckedChanged" />
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblmdynamicChanges" runat="server" CssClass="dynamicname"></asp:Label>
                                                    </td>
                                                    <td colspan="22"></td>
                                                    <td>
                                                        <asp:Label ID="lblcdynamicChanges" runat="server" CssClass="dynamicname"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>

                                            <div class="ButtongSetting">
                                                <asp:Button ID="AddnClose" runat="server" Text="Add selected item & Close" UseSubmitBehavior="false" OnClick="AddnClose_Click" CssClass="ButtongSetting" />
                                            </div>
                                            <div id="DivhidenShow" runat="server" style="display: block; height: 1px; border: 0; border-top: 1px solid #ccc; margin: 11px 12px 4px 0px; padding: 0;"></div>
                                            <div>
                                                <asp:Label ID="lblsecondlevel_A" runat="server" CssClass="AddBoldSpecificfont"></asp:Label>
                                            </div>

                                            <div style="overflow: auto; width: 250px; height: 500px;">
                                                <asp:ListView runat="server" ID="ListCategorynItem" DataKeyNames="Category_ID">
                                                    <LayoutTemplate>
                                                        <table runat="server" id="table1">
                                                            <tr runat="server" id="itemPlaceholder"></tr>
                                                        </table>
                                                    </LayoutTemplate>
                                                    <ItemTemplate>
                                                        <tr runat="server">
                                                            <td valign="middle">
                                                                <span class="spritor" style="display: block;"></span>
                                                            </td>
                                                            <td>
                                                                <asp:LinkButton ID="Category_btn" Text='<%#Eval("Category_Name")%>' runat="server" OnClientClick="OnClick(this)" OnClick="Category_btn_Click1" CssClass="RemoveBoldSpecificfont" />
                                                                <div style="display: none">
                                                                    <asp:Label ID="ID_Category" runat="server" Text='<%#Eval("Category_ID")%>'></asp:Label>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                </asp:ListView>
                                            </div>

                                            <div style="width: 633px; position: relative; left: 259px; margin-top: -515px">
                                                <asp:GridView ID="gv_BPO_Popup" AllowPaging="False" EmptyDataText="No item is available." DataKeyNames="Item_ID" AutoGenerateColumns="false" SkinID="WithOutPaging" runat="server">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:CheckBox ID="chkItemID" Checked='<%# Convert.ToBoolean(DataBinder.Eval(Container.DataItem, "StatusID")) %>' runat="server" onclick="OnselectedValueDisplayintextbox(this)" />
                                                                <div style="display: none">
                                                                    <table>
                                                                        <asp:Label ID="ItemID" Text='<%#Eval("Item_ID")%>' runat="server"></asp:Label>
                                                                    </table>
                                                                </div>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField HeaderText="Article ID" DataField="Item_ID" />
                                                        <asp:BoundField HeaderText="Item / Article Name" DataField="Item_Name" />
                                                        <asp:BoundField HeaderText="Description" DataField="Description" />
                                                        <asp:BoundField HeaderText="UoM" DataField="Measurement_Type" />
                                                        <asp:BoundField HeaderText="Expenditure Type" DataField="ExpenseType" />
                                                        <asp:BoundField HeaderText="Stock/Direct" DataField="Stock_Item" />
                                                        <asp:BoundField HeaderText="Serialized" DataField="Serialized" />
                                                        <asp:BoundField HeaderText="Perishable" DataField="Perishable" />
                                                    </Columns>
                                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                                    <HeaderStyle CssClass="headerstyle2" />
                                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                                </asp:GridView>
                                            </div>

                                            <div style="margin-top: 20px; margin-bottom: 70px; margin-left: 250px;" align="center">
                                                <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First" OnCommand="ChangePage" Visible="False" />
                                                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                                <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                                <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                                <br />
                                                <br />
                                                <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent" ForeColor="#3495D0"> Page </asp:Label>
                                                <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                                <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent" ForeColor="#3495D0"> of </asp:Label>
                                                <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent" BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                                            </div>
                                        </asp:Panel>

                                        <asp:Button ID="btnLoadItems" runat="server" Visible="false" CssClass="button" Text="Add Item"></asp:Button>

                                        <!-- Main items grid -->
                                        <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 620px; overflow-y: auto; margin-top: 20px;">
                                            <asp:GridView
                                                ID="gvBPOItemDetail"
                                                runat="server"
                                                AutoGenerateSelectButton="false"
                                                AutoGenerateColumns="false"
                                                DataKeyNames="BPO_Detail_ID"
                                                ShowFooter="False"
                                                AllowPaging="false"
                                                OnRowCommand="gvBPOItemDetail_RowCommand"
                                                OnRowDeleting="gvBPOItemDetail_RowDeleting"
                                                OnRowCancelingEdit="gvBPOItemDetail_RowCancelingEdit"
                                                OnRowEditing="gvBPOItemDetail_RowEditing"
                                                OnRowUpdating="gvBPOItemDetail_RowUpdating"
                                                CssClass="table table-bordered table-hover mb-0"
                                                Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                <Columns>
                                                    <asp:CommandField ShowEditButton="True" CausesValidation="false"></asp:CommandField>

                                                    <asp:TemplateField>
                                                        <FooterTemplate>
                                                            <asp:LinkButton ID="btnAdd" Text="Add" runat="server" ValidationGroup="AddItems" CommandName="Add"></asp:LinkButton>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="btnDel" runat="server" Text="Delete" CommandName="Delete"></asp:LinkButton>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Article ID">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblitemID" runat="server" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblitemID" runat="server" ClientIDMode="Static" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Item / Article Name">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtitem" runat="server" AutoPostBack="true" placeholder="Item / Article Name" OnTextChanged="txtitem_TextChanged"></asp:TextBox>
                                                            <asp:AutoCompleteExtender ID="acetxtitem" TargetControlID="txtitem" ServiceMethod="GetItemList"
                                                                CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="True"
                                                                MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                                                CompletionListCssClass="CompletionListCssClass" CompletionListItemCssClass="CompletionListItemCssClass"
                                                                CompletionSetCount="30" OnClientItemSelected="IAmSelectedItemDetail" runat="server"
                                                                UseContextKey="True" />
                                                            <asp:RequiredFieldValidator ID="rfvItemAdd" runat="server" CssClass="error" EnableClientScript="True"
                                                                ControlToValidate="txtitem" Display="Dynamic" ErrorMessage="Item/Article Name is required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                            <asp:HiddenField ID="hdnitemCode" ClientIDMode="Static" runat="server" />
                                                            <div id="AutoCompleteMyElement"></div>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Item_Name")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="UoM">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblUoM" ClientIDMode="Static" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Measurement_Type")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Description">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtDescription" ClientIDMode="Static" placeholder="Description" Text='<%#Eval("Description")%>' MaxLength="2000" TextMode="MultiLine"
                                                                Rows="1" runat="server"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:Label ID="Description" runat="server" Width="200px" placeholder="Description" Style="word-wrap: normal; word-break: break-all;" Text='<%#Eval("Description")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="txtDescription" ClientIDMode="Static" placeholder="Description" MaxLength="2000" Text='<%#Eval("Description")%>' TextMode="MultiLine" Rows="1" runat="server"></asp:TextBox>
                                                        </EditItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Expenditure Type">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblExpenseType" ClientIDMode="Static" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Expenditure_Type")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Stock Article" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblStockItem" CssClass="hiddencol" ClientIDMode="Static" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Stock_Item")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Perishable" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblIsPerishable" CssClass="hiddencol" ClientIDMode="Static" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Is_Perishable")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Serialized" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                        <FooterTemplate>
                                                            <asp:Label ID="lblIsSerialized" CssClass="hiddencol" ClientIDMode="Static" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Is_Serialized")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Quantity">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtQty" SkinID="small-textbox" onchange="add(this)" runat="server"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbQty" runat="server" ValidChars="0123456789."
                                                                FilterMode="ValidChars" TargetControlID="txtQty" />
                                                            <asp:RequiredFieldValidator ID="rfvQty" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtQty" Display="Dynamic" ErrorMessage="Quantity is required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="txtQty" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Quantity"))%>' onchange="add(this)" runat="server"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbQty" runat="server" ValidChars="0123456789."
                                                                FilterMode="ValidChars" TargetControlID="txtQty" />
                                                            <asp:RequiredFieldValidator ID="rfvQty" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtQty" Display="Dynamic" ErrorMessage="Quantity is required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </EditItemTemplate>
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtQty" Enabled="false" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Quantity"))%>' runat="server"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Unit Price">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtUnitPrice" SkinID="small-textbox" onchange="add(this)" runat="server"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbUnitPrice" runat="server" ValidChars="0123456789."
                                                                FilterMode="ValidChars" TargetControlID="txtUnitPrice" />
                                                            <asp:RequiredFieldValidator ID="rfvUnitAdd" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtUnitPrice" Display="Dynamic" ErrorMessage="Unit Price is required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="txtUnitPrice" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Unit_Price"))%>' onchange="add(this)" runat="server"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbUnitPrice" runat="server" ValidChars="0123456789."
                                                                FilterMode="ValidChars" TargetControlID="txtUnitPrice" />
                                                            <asp:RequiredFieldValidator ID="rfvUnitAdd" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtUnitPrice" Display="Dynamic" ErrorMessage="Unit Price is required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </EditItemTemplate>
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtUnitPrice" Enabled="false" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Unit_Price"))%>' runat="server"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Total Price">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="lblTotalPrice" SkinID="small-textbox" Enabled="false" runat="server"></asp:TextBox>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="lblTotalPrice" SkinID="small-textbox" Enabled="false" Text='<%#String.Format("{0:N}", Eval("Total_Price"))%>' runat="server"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Delivery Lead Time (Days)">
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtDays" SkinID="small-textbox" MaxLength="3" runat="server"></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbDays" runat="server" ValidChars="0123456789"
                                                                FilterMode="ValidChars" TargetControlID="txtDays" />
                                                            <asp:RequiredFieldValidator ID="rfvDaysAdd" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="txtDays" Display="Dynamic" ErrorMessage="Delivery Lead Time (Days) are required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:TextBox ID="edittxtDays" SkinID="small-textbox" MaxLength="3" runat="server" Text='<%#String.Format("{0:###}", Eval("TAT_Days"))%>'></asp:TextBox>
                                                            <asp:FilteredTextBoxExtender ID="ftbDays" runat="server" ValidChars="0123456789"
                                                                FilterMode="ValidChars" TargetControlID="edittxtDays" />
                                                            <asp:RequiredFieldValidator ID="rfvDaysAdd" runat="server" CssClass="error" EnableClientScript="False"
                                                                ControlToValidate="edittxtDays" Display="Dynamic" ErrorMessage="Delivery Lead Time (Days) are required."
                                                                EnableViewState="True" Enabled="False">*</asp:RequiredFieldValidator>
                                                        </EditItemTemplate>
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtDays" Enabled="false" SkinID="small-textbox" MaxLength="3" Text='<%#String.Format("{0:###}", Eval("TAT_Days"))%>' runat="server"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Active">
                                                        <FooterTemplate>
                                                            <asp:CheckBox ID="ItemIsActive" Checked="true" SkinID="small-textboxNumeric" MaxLength="3" runat="server" OnCheckedChanged="ItemIsActive_CheckedChanged" AutoPostBack="true"></asp:CheckBox>
                                                        </FooterTemplate>
                                                        <EditItemTemplate>
                                                            <asp:CheckBox ID="chkItemIsActive" CommandName="Edit" Checked="true" MaxLength="3" runat="server" OnCheckedChanged="chkItemIsActive_CheckedChanged" AutoPostBack="true"></asp:CheckBox>
                                                        </EditItemTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Is_Active")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Flag" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                        <FooterTemplate>
                                                            <asp:HiddenField ID="hdnFlag" runat="server" Value='<%#Eval("Flag")%>'></asp:HiddenField>
                                                        </FooterTemplate>
                                                        <ItemTemplate>
                                                            <%#Eval("Flag")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                        <!-- Item count and total -->
                                        <div class="row mt-3">
                                            <div class="col-md-6">
                                                <asp:Label ID="lblNoofItems" runat="server" Text="Total No. of Items: " CssClass="fw-bold"></asp:Label>
                                                <asp:Label ID="lbtCountofItems" Text="0" runat="server" CssClass="fw-bold text-primary"></asp:Label>
                                                <asp:Label ID="lblCalculate" runat="server" Visible="false"></asp:Label>
                                                <asp:HiddenField ID="hdnPreviousTotalVal" runat="server" />
                                            </div>
                                            <div class="col-md-6 text-end">
                                                <asp:Label ID="lblGrandTotal" runat="server" Visible="true" Text="Grand Total: " CssClass="fw-bold"></asp:Label>
                                                <asp:Label ID="bltotalprice" runat="server" Visible="true" CssClass="fw-bold text-success"></asp:Label>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <!-- End Items -->

                            <!-- ============ REVISION HISTORY ============ -->
                            <div class="tab-pane fade" id="revision" role="tabpanel" aria-labelledby="revision-tab">
                                <asp:Panel ID="pnlHistoryItems" runat="server">
                                    <div class="hashoo-card">
                                        <div class="hashoo-card-body">
                                            <h2 class="card-title mb-3">Item / Article Revision History</h2>
                                            <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                                <asp:GridView ID="gv_History" runat="server" ShowFooter="False" AllowPaging="false" AutoGenerateColumns="False" DataKeyNames="BPO_Detail_ID" CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                    <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                    <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                    <Columns>
                                                        <asp:TemplateField HeaderText="Article ID">
                                                            <FooterTemplate>
                                                                <asp:Label ID="lblitemID" runat="server" ClientIDMode="Static" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                            </FooterTemplate>
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblitemID" runat="server" ClientIDMode="Static" Text='<%#Eval("Item_ID")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Version">
                                                            <ItemTemplate><%#Eval("Version")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Item / Article Name">
                                                            <ItemTemplate><%#Eval("Item_Name")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="UoM">
                                                            <ItemTemplate><%#Eval("Measurement_Type")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Description">
                                                            <ItemTemplate>
                                                                <asp:Label ID="Description" runat="server" Width="200px" placeholder="Description" Style="word-wrap: normal; word-break: break-all;" Text='<%#Eval("Description")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Expenditure Type">
                                                            <ItemTemplate><%#Eval("Expenditure_Type")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Stock Article" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                            <ItemTemplate><%#Eval("Stock_Item")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Perishable" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                            <ItemTemplate><%#Eval("Is_Perishable")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Serialized" ItemStyle-CssClass="hiddencol" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                                            <ItemTemplate><%#Eval("Is_Serialized")%></ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Quantity">
                                                            <ItemTemplate>
                                                                <asp:TextBox ID="txtQty" Enabled="false" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Quantity"))%>' runat="server"></asp:TextBox>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Unit Price">
                                                            <ItemTemplate>
                                                                <asp:TextBox ID="txtUnitPrice" Enabled="false" SkinID="small-textbox" Text='<%#String.Format("{0:N}", Eval("Unit_Price"))%>' runat="server"></asp:TextBox>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Total Price">
                                                            <ItemTemplate>
                                                                <asp:TextBox ID="lblTotalPrice" SkinID="small-textbox" Enabled="false" Text='<%#String.Format("{0:N}", Eval("Total_Price"))%>' runat="server"></asp:TextBox>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Delivery Lead Time (Days)">
                                                            <ItemTemplate>
                                                                <asp:TextBox ID="txtDays" Enabled="false" SkinID="small-textbox" MaxLength="3" Text='<%#String.Format("{0:###}", Eval("TAT_Days"))%>' runat="server"></asp:TextBox>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </div>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </div>
                            <!-- End Revision -->

                            <!-- ============ ATTACHMENTS ============ -->
                            <div class="tab-pane fade" id="attachments" role="tabpanel" aria-labelledby="attachments-tab">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">
                                        <h2 class="card-title mb-3">Attachments</h2>
                                        <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                            <asp:UpdatePanel ID="AttachmentMasterCatalogue" runat="server">
                                                <ContentTemplate>
                                                    <asp:GridView ID="gvAttachmentDetail" runat="server" ShowFooter="False" AllowPaging="false" AutoGenerateColumns="False" DataKeyNames="BPO_Attachment_ID" OnRowDeleting="gvAttachmentDetail_OnRowDeleting" OnRowCommand="gvAttachmentDetail_RowCommand" CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                        <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                        <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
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
                                                                <ItemTemplate><%#Eval("BPO_Attachment_ID")%></ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Attachment Type">
                                                                <FooterTemplate>
                                                                    <asp:DropDownList ID="ddlAMRAttachmentTypeAdd" SkinID="WithOutJquery" ValidationGroup="Attachment" DataValueField="BPO_Attachment_Type_ID"
                                                                        DataTextField="BPO_Attachment_Type_Name" DataSource='<%#fillddlAMRAttachmentType()%>' runat="server" />
                                                                    <asp:RequiredFieldValidator ID="rfvAMRAttachmentTypeAdd" runat="server" EnableViewState="False"
                                                                        CssClass="error" EnableClientScript="False" ControlToValidate="ddlAMRAttachmentTypeAdd"
                                                                        Display="Dynamic" ErrorMessage="Attachment Type is required." Enabled="False">*</asp:RequiredFieldValidator>
                                                                </FooterTemplate>
                                                                <ItemTemplate><%# Eval("BPO_Attachment_Type_Name") %></ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Attachment">
                                                                <FooterTemplate>
                                                                    <asp:FileUpload ID="fuAttachmentAdd" runat="server" ValidationGroup="Attachment" Width="250px" />
                                                                    <asp:RequiredFieldValidator ID="rfvAttachmentAdd" runat="server" EnableViewState="False"
                                                                        CssClass="error" EnableClientScript="False" ControlToValidate="fuAttachmentAdd"
                                                                        Display="Dynamic" ErrorMessage="Attachment is required!" Enabled="False">*</asp:RequiredFieldValidator>
                                                                </FooterTemplate>
                                                                <ItemTemplate>
                                                                    <asp:LinkButton ID="hlAttachmentView" runat="server" CommandArgument='<%# (UserProfileInfo.GetProfile.CompanyID.ToString() == "1" ? System.Configuration.ConfigurationManager.AppSettings["ProcurementAttachPath"].ToString() + "PSL/BPOAttachment/" + DataBinder.Eval(Container.DataItem, "Attachment").ToString() : System.Configuration.ConfigurationManager.AppSettings["ProcurementAttachPath"].ToString() + "HHL/BPOAttachment/" + DataBinder.Eval(Container.DataItem, "Attachment").ToString())%>' OnClick="hlAttachmentView_Click">View</asp:LinkButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:BoundField DataField="Attachment" HeaderText="File"></asp:BoundField>

                                                            <asp:TemplateField HeaderText="Description">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="txtAttachmentRefNoEdit" ValidationGroup="Attachment" placeholder="Attachment Description" runat="server" Text='<%# Eval("Attachment_Ref_No") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <FooterTemplate>
                                                                    <asp:TextBox ID="txtAttachmentRefNoAdd" runat="server" placeholder="Attachment Description" ValidationGroup="Attachment"></asp:TextBox>
                                                                </FooterTemplate>
                                                                <ItemTemplate><%#Eval("Attachment_Ref_No")%></ItemTemplate>
                                                            </asp:TemplateField>

                                                            <asp:TemplateField HeaderText="Visible To Supplier">
                                                                <ItemTemplate>
                                                                    <asp:Label ID="txtSupplier_Show" runat="server" UseContextKey="True" Text='<%# Eval("Is_Supplier_Visible")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <FooterTemplate>
                                                                    <asp:CheckBox ID="txtSupplier_Show" runat="server"></asp:CheckBox>
                                                                </FooterTemplate>
                                                            </asp:TemplateField>
                                                        </Columns>
                                                    </asp:GridView>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:PostBackTrigger ControlID="gvAttachmentDetail" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End Attachments -->

                            <!-- ============ SPECIAL TERMS ============ -->
                            <div class="tab-pane fade" id="terms" role="tabpanel" aria-labelledby="terms-tab">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">
                                        <h2 class="card-title mb-3">Special Terms &amp; Conditions <span class="text-danger">*</span></h2>
                                        <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                            <asp:GridView ID="gvSpecialTerms" ShowFooter="true" runat="server" OnRowCommand="gvSpecialTerms_RowCommand" AutoGenerateColumns="false" AutoGenerateSelectButton="false" DataKeyNames="BPO_Special_Terms_Detail_ID" CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                <Columns>
                                                    <asp:TemplateField HeaderText="ID">
                                                        <ItemTemplate><%#Eval("BPO_Special_Terms_Detail_ID")%></ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkPaymentDetail" CssClass="hiddencol" runat="server" Enabled="false" UseContextKey="True" Checked='<%# Convert.ToBoolean(DataBinder.Eval(Container.DataItem, "Checked")) %>' AutoPostBack="true" OnCheckedChanged="chkPaymentDetail_CheckedChanged" />
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:LinkButton ID="btnPaymentDetailAdd" runat="server" CommandName="Add" CommandArgument="<%# Container.DataItemIndex%>" Text="Add"></asp:LinkButton>
                                                        </FooterTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Special Terms & Conditions" ItemStyle-Width="2000px">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtPayment_Term" Width="1230px" placeholder="Special Terms & Conditions" Height="150px" TextMode="MultiLine" MaxLength="4000" runat="server" Enabled="true" UseContextKey="True" Text='<%# Eval("Special_Payment_Terms")%>'></asp:TextBox>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <asp:TextBox ID="txtPayment_Term" Width="1230px" placeholder="Special Terms & Conditions" Height="150px" TextMode="MultiLine" MaxLength="4000" runat="server"></asp:TextBox>
                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End Special Terms -->

                            <!-- ============ TERMS & CONDITIONS ============ -->
                            <div class="tab-pane fade" id="termscondition" role="tabpanel" aria-labelledby="terms-condition">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">
                                        <h2 class="card-title mb-3">Terms &amp; Conditions <span class="text-danger">*</span></h2>
                                        <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                            <asp:GridView ID="gvpaymentTerm" Width="100%" runat="server" AutoGenerateSelectButton="false"
                                                AutoGenerateColumns="false" ShowFooter="false" SkinID="WithOutPaging">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="ID" Visible="false">
                                                        <ItemTemplate>
                                                            <%#Eval("GeneralTermID")%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField />
                                                    <asp:TemplateField HeaderText="Active" ItemStyle-Width="2000px">
                                                        <ItemTemplate>
                                                            <asp:CheckBox ID="chkPaymentDetail" runat="server"
                                                                Checked='<%# Convert.ToBoolean(DataBinder.Eval(Container.DataItem, "Checked")) %>' Enabled="false" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Terms & Conditions" ItemStyle-Width="2000px">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtPayment_Term" Width="1230px" placeholder="Terms & Conditions" Height="150px" TextMode="MultiLine" MaxLength="4000" runat="server" Text='<%# Eval("Terms")%>' Enabled="false"></asp:TextBox>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End Terms & Conditions -->

                            <!-- ============ APPROVAL ============ -->
                            <div class="tab-pane fade" id="approvals" role="tabpanel" aria-labelledby="approvals-tab">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">
                                        <h2 class="card-title mb-3">Approval</h2>

                                        <div class="row mb-4">
                                            <div class="col-md-4">
                                                <label class="form-label fw-bold text-dark">Prepared By</label>
                                                <asp:DropDownList ID="ddlPreparedBy" runat="server" Enabled="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvPreparedBy" runat="server" CssClass="text-danger small" ErrorMessage="Prepared By is required." ControlToValidate="ddlPreparedBy" EnableClientScript="False">*</asp:RequiredFieldValidator>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label fw-bold text-dark">Prepared Date</label>
                                                <asp:TextBox ID="txtPreparedDate" runat="server" Enabled="false" MaxLength="10" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div id="dvApprovals" runat="server">

                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark">
                                                        <asp:Label ID="lblApprovedBy1" runat="server" Visible="False"></asp:Label>
                                                    </label>
                                                    <asp:DropDownList ID="ddlCheckedBy" Visible="false" Enabled="false" runat="server" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <asp:TextBox ID="txtCheckedDate" runat="server" Enabled="false" Visible="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                    <asp:Label ID="ApprovalSequence_1" Text="1" runat="server" Visible="false"></asp:Label>
                                                    <asp:DropDownList ID="ddlIsApproved1" runat="server" onchange="SelectedApprovalSequence('Approval1')" AutoPostBack="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;">
                                                        <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                        <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                        <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>

                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark">
                                                        <asp:Label ID="lblApprovedBy2" runat="server" Visible="False"></asp:Label>
                                                    </label>
                                                    <asp:DropDownList ID="ddlApprovedBy" runat="server" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <asp:TextBox ID="txtApprovedDate" runat="server" Enabled="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                    <asp:DropDownList ID="ddlIsddlApproval" runat="server" onchange="SelectedApprovalSequence('Approval2')" AutoPostBack="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;">
                                                        <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                        <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                        <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>

                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark">
                                                        <asp:Label ID="lblApprovedBy3" runat="server" Visible="False"></asp:Label>
                                                    </label>
                                                    <asp:DropDownList ID="ddlApprovedBy3" runat="server" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <asp:TextBox ID="txtApprovedDate3" runat="server" Enabled="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                    <asp:DropDownList ID="ddlIsddlApproval3" runat="server" onchange="SelectedApprovalSequence('Approval3')" AutoPostBack="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;">
                                                        <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                        <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                        <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>

                                            <div class="row mb-4">
                                                <div class="col-md-4">
                                                    <label class="form-label fw-bold text-dark">
                                                        <asp:Label ID="lblApprovedBy4" runat="server" Visible="False"></asp:Label>
                                                    </label>
                                                    <asp:DropDownList ID="ddlApprovedBy4" runat="server" Visible="false" Enabled="false" CssClass="hashoo-form-control" Style="width: 90%;"></asp:DropDownList>
                                                </div>
                                                <div class="col-md-4">
                                                    <asp:TextBox ID="txtApproved4Date" runat="server" Enabled="false" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                    <asp:DropDownList ID="ddlIsddlApproval4" runat="server" AutoPostBack="false" onchange="SelectedApprovalSequence('Approval4')" Visible="False" CssClass="hashoo-form-control" Style="width: 90%;">
                                                        <asp:ListItem Selected="True" Text="--Select--" Value=""></asp:ListItem>
                                                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                                                        <asp:ListItem Text="Disapproved" Value="0"></asp:ListItem>
                                                        <asp:ListItem Text="Sent Back To Initiator" Value="2"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Comments -->
                                        <div class="row mb-4">
                                            <div class="col-md-12">
                                                <label class="form-label fw-bold text-dark">
                                                    Comments / Justifications
                                                    <span id="spnComments" runat="server" class="text-danger" visible="false">*</span>
                                                </label>
                                                <asp:TextBox ID="txtSendingReasonEdit" placeholder="Comments / Justifications" runat="server" TextMode="MultiLine" Rows="3" CssClass="hashoo-form-control" Style="width: 90%;"></asp:TextBox>
                                                <asp:Label ID="lblCommentsError" runat="server" Text="Comments / Justifications is required." Visible="false" CssClass="text-danger small"></asp:Label>
                                            </div>
                                        </div>

                                        <!-- Validation summary -->
                                        <div class="row mb-4">
                                            <div class="col-md-12 text-center">
                                                <asp:ValidationSummary ID="vsMRR" runat="server" CssClass="text-danger" ShowSummary="false" ShowMessageBox="True"></asp:ValidationSummary>
                                            </div>
                                        </div>

                                        <!-- Action buttons (events / validation groups same as original) -->
                                        <div class="row" style="margin-top: 20px; margin-bottom: 20px;">
                                            <div class="col-md-12 text-center">
                                                <asp:Button ID="btnSave" AccessKey="S" runat="server" OnClick="btnSave_Click" ValidationGroup="FinalSave" OnClientClick="return Validate()" CssClass="hashoo-btn hashoo-btn-primary me-2" Text="Submit"></asp:Button>
                                                <asp:Button ID="btnSaveDraft" runat="server" OnClick="btnSave_Click" ValidationGroup="FinalSave" CssClass="hashoo-btn hashoo-btn-secondary me-2" Text="Save as Draft"></asp:Button>
                                                <asp:Button ID="btnCancel" runat="server" OnClick="btnCancel_Click" CssClass="hashoo-btn hashoo-btn-outline-secondary me-2" Text="Close"></asp:Button>
                                                <asp:Button ID="btnApproved" runat="server" CssClass="hashoo-btn hashoo-btn-success me-2" CausesValidation="true" Visible="false" OnClientClick="SelectedApprovalSequence('Approve')" EnableViewState="false" Text="Approve" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <asp:Button ID="btnDisApproved" runat="server" CssClass="hashoo-btn hashoo-btn-danger me-2" CausesValidation="true" Visible="false" OnClientClick="SelectedApprovalSequence('Disapprove')" EnableViewState="false" Text="Disapprove" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <asp:Button ID="btnSentBack" runat="server" CssClass="hashoo-btn hashoo-btn-warning me-2" CausesValidation="true" Visible="false" OnClientClick="SelectedApprovalSequence('Send Back To Initiator')" EnableViewState="false" Text="Send Back To Initiator" ValidationGroup="Save" OnClick="btnSave_Click"></asp:Button>
                                                <asp:Button ID="btnSupplierApproved" runat="server" CssClass="hashoo-btn hashoo-btn-success me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Approve" ValidationGroup="Save" OnClick="btnSupplierApproved_Click"></asp:Button>
                                                <asp:Button ID="btnSupplierDisapproved" runat="server" CssClass="hashoo-btn hashoo-btn-danger me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Disapprove" ValidationGroup="Save" OnClick="btnSupplierApproved_Click"></asp:Button>
                                                <asp:Button ID="btnSupplierSentBack" runat="server" CssClass="hashoo-btn hashoo-btn-warning me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Send Back To Initiator" ValidationGroup="Save" OnClick="btnSupplierApproved_Click"></asp:Button>
                                                <asp:Button ID="btnRevision" runat="server" CssClass="hashoo-btn hashoo-btn-info me-2" CausesValidation="true" Visible="false" EnableViewState="false" Text="Revise Master Catalogue" OnClick="btnRevision_Click"></asp:Button>
                                                <asp:Button ID="btnCancelBPO" runat="server" CssClass="hashoo-btn hashoo-btn-danger" CausesValidation="true" Visible="false" EnableViewState="false" Text="Cancel Master Catalogue" OnClick="btnRevision_Click" />
                                            </div>
                                        </div>

                                        <div class="row mt-3" style="display: none;">
                                            <div class="col-md-12">
                                                <asp:TextBox ID="txtSendTo" runat="server" AutoPostBack="true" Visible="false"></asp:TextBox>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <!-- End Approval -->

                            <!-- ============ ROUTING ============ -->
                            <div class="tab-pane fade" id="routing" role="tabpanel" aria-labelledby="routing-tab">
                                <div class="hashoo-card">
                                    <div class="hashoo-card-body">
                                        <h2 class="card-title mb-3">Routing</h2>
                                        <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto;">
                                            <asp:GridView ID="gvForwardSummary" runat="server" AutoGenerateSelectButton="false" AutoGenerateColumns="false" ShowFooter="false" CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                <Columns>
                                                    <asp:BoundField DataField="User_ID" HeaderText="Sent By"></asp:BoundField>
                                                    <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd/MM/yyyy hh:mm:ss}" DataField="Sent_Date" HeaderText="Sent Date"></asp:BoundField>
                                                    <asp:BoundField DataField="Sent_Comments" HeaderText="Comment" ControlStyle-CssClass="Charactor"></asp:BoundField>
                                                </Columns>
                                            </asp:GridView>

                                            <br />
                                            <br />

                                            <asp:GridView ID="gvBPOParentRefDetail" runat="server" AutoGenerateSelectButton="false" AutoGenerateColumns="false" ShowFooter="false" CssClass="table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                                <HeaderStyle BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                                <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                                <Columns>
                                                    <asp:TemplateField HeaderText="Parent Ref ID" HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                                                        <ItemTemplate>
                                                            <a style="font-size: 11px" href='<%# "../../Procurement/Transaction/CreateMasterCatalogue.aspx?OperationMode=Edit&BPOID=" + Eval("Transaction_ID")%>' target="_blank"><%#Eval("Transaction_ID")%></a>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier"></asp:BoundField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End Routing -->

                        </div>
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnTemplateDownload" />
        </Triggers>
    </asp:UpdatePanel>

    <script language="javascript" type="text/javascript">

        function Validate() {
            var isValid = false;
            isValid = Page_ClientValidate('AddItems');
            if (isValid) {
                isValid = Page_ClientValidate('FinalSave');
            }
            return isValid;
        }

        function OnselectedValueDisplayintextbox(s, e) {

            var GetHideValue = $("#<%=txtItemsID.ClientID%>").val();

            if (s.checked == true) {
                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;
                if (GetHideValue != "") {
                    $("#<%=txtItemsID.ClientID%>").val(GetHideValue + "," + GetSelectedValue);
                }
                else {
                    $("#<%=txtItemsID.ClientID%>").val(GetSelectedValue);
                }
            }
            else if (s.checked == false) {

                var GetSelectedValue = s.parentNode.parentNode.getElementsByTagName("span")[0].innerHTML;

                var RemoveValue = GetHideValue.replace(GetSelectedValue, '');
                $("#<%=txtItemsID.ClientID%>").val(RemoveValue);
            }
        }

        function SelectedItemID(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnItemID.ClientID%>');
            DepCode.value = evalue;

            var name = source._element.value.split(' --- ');
            $("#hdnItemID").val(name[0].trim());
            DepCode.value = name[0].trim();
            console.log(DepCode);
            source._element.value = name[1].trim();
        }

        function SelectedBPOID(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var DepCode = document.getElementById('<% = hdnParentBPORef.ClientID%>');
            DepCode.value = evalue;

            var name = source._element.value.split(' - ');
            $("#hdnParentBPORef").val(DepCode.value);
            source._element.value = name[1].trim();
        }

        function OnClick(e) {
            var GetHideValue = $("#<%=ClientTxt.ClientID%>").val();
            var GetSelectedValue = e.parentNode.parentNode.getElementsByTagName("span")[1].innerHTML;
            $("#<%=ClientTxt.ClientID%>").val(GetSelectedValue);
        }

        function IAmSelectedItemDetail(source, eventArgs) {

            var evalue = eventArgs.get_value();
            var name = source._element.value.split('  ---  ');
            source._element.value = name[1].trim();
            $("#txtDescription").val(name[3].trim());
            var HiddenItemID = document.getElementById("hdnitemCode");
            HiddenItemID.value = evalue;
            var exptype = $("#lblExpenseType");
            var itemID = $("#lblitemID");
            var UoM = $("#lblUoM");
            var StockItem = $("#lblStockItem");
            var IsPerishable = $("#lblIsPerishable");
            var IsSerialized = $("#lblIsSerialized");
            UoM.text(name[2].trim());
            itemID.text(name[0].trim());
            exptype.text(name[4].trim());
            StockItem.text(name[5].trim());
            IsPerishable.text(name[6].trim());
            IsSerialized.text(name[7].trim());
        }

        function add(ctrl) {

            var OneTime = document.getElementById("<%=chkbx_OneTime.ClientID%>");

            if (OneTime.checked == true) {
                var requestqty = ctrl.value; //for request qty
                var row = ctrl.parentNode.parentNode //for gridview row
                var Qty = row.cells[9].children[0].value; // for qty
                var uprice = row.cells[10].children[0].value; // for unit price
                var totprice = row.cells[11].children[0]; // for total price
                totprice.value = Number(Math.round(Qty * uprice + 'e2') + 'e-2'); // for setting the total value
            }
            else {

                var requestqty = ctrl.value; //for request qty
                var row = ctrl.parentNode.parentNode //for gridview row
                var Qty = row.cells[10].children[0].value; // for qty
                var uprice = row.cells[11].children[0].value; // for unit price
                var totprice = row.cells[12].children[0]; // for total price
                totprice.value = Number(Math.round(Qty * uprice + 'e2') + 'e-2'); // for setting the total value
            }
        }

        function SelectedApprovalSequence(selected) {
            $("#<%=txtApprovals.ClientID%>").val(selected);
        }

        function cancelClick() {
            $find('modalbehavior').hide();
        }

        function shwwindow(myurl) {
            window.open(myurl, '_blank');
        }

        function MccancelClick() {
            $find('MCCloneBehavior').hide();
        }

        function SelectedMCID(MCID) {
            $("#<%=txthdnMCID.ClientID%>").val(MCID);
        }

        /* ===================== UI helpers (no business logic) ===================== */

        // Loading overlay
        function showLoadingPanel() {
            var p = document.getElementById('loadingPanel');
            if (p) { p.style.display = 'flex'; }
        }
        function hideLoadingPanel() {
            var p = document.getElementById('loadingPanel');
            if (p) { p.style.display = 'none'; }
        }

        // Show the message box only when lblError has text
        function toggleMsgBox() {
            var box = document.getElementById('<%=dvMsg.ClientID%>');
            var lbl = document.getElementById('<%=lblError.ClientID%>');
            if (box) {
                var hasText = lbl && (lbl.innerText || lbl.textContent || '').replace(/\s/g, '') !== '';
                box.style.display = hasText ? '' : 'none';
            }
        }

        // Remember the active tab so partial postbacks do not jump back to the first tab
        var mcActiveTabId = null;
        document.addEventListener('shown.bs.tab', function (e) {
            if (e.target && e.target.id) { mcActiveTabId = e.target.id; }
        });

        function restoreActiveTab() {
            if (!mcActiveTabId || mcActiveTabId === 'items-tab') { return; }
            var btn = document.getElementById(mcActiveTabId);
            if (btn && !btn.classList.contains('active')) {
                if (window.bootstrap && bootstrap.Tab) {
                    bootstrap.Tab.getOrCreateInstance(btn).show();
                } else {
                    btn.click();
                }
            }
        }

        Sys.Application.add_load(function () {
            var prm = Sys.WebForms.PageRequestManager.getInstance();

            if (!window.__mcHooked) {
                window.__mcHooked = true;
                prm.add_beginRequest(function () { showLoadingPanel(); });
                prm.add_endRequest(function () { hideLoadingPanel(); restoreActiveTab(); });
            }
        });

    </script>

</asp:Content>
