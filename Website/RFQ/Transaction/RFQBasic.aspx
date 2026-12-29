<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="RFQBasic.aspx.cs" Inherits="RFQ_Transaction_RFQ" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-basic .rfq-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:10px; }
        .rfq-basic .rfq-field { margin-bottom:16px; min-width:0; }
        .rfq-basic .rfq-field input[type=text] { width:100% !important; max-width:100%; min-height:34px; box-sizing:border-box; }
        .rfq-basic .rfq-mandatory { text-align:left; margin:8px 0 16px; color:#c62828; font-size:13px; }
        .rfq-basic .rfq-actions { text-align:center; margin-top:12px; }
        .rfq-basic .rfq-page-title { font-size:28px; color:#343a40; }
    </style>
    <div class="hashoo-main-content hashoo-transaction rfq-basic">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title rfq-page-title">RFQ (Request For Quotation)</h4>
                <div class="rfq-mandatory"><span>Fields marked with * are mandatory</span></div>
            </div>
            <asp:UpdatePanel ID="upError" runat="server">
                <ContentTemplate>
                    <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                </ContentTemplate>
            </asp:UpdatePanel>
            <div class="hashoo-card">
                <div class="hashoo-card-body">
                    <div class="row">
<%--            <td class="tdRight">RFQ_Code
            </td>
            <td class="tdLeft">
                <asp:TextBox ID="txtRFQCode" runat="server"></asp:TextBox>
            </td>--%>
                        <div class="col-md-6 rfq-field">
                            <label class="hashoo-form-label rfq-label">RFQ Title <span class="error">*</span></label>
                            <asp:UpdatePanel ID="upRFQTitle" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtRFQTitle" runat="server" CssClass="hashoo-form-control form-control"></asp:TextBox>
                       <%-- <asp:RequiredFieldValidator ID="rfvRFQTitle" runat="server"
                            CssClass="error" EnableClientScript="False" ControlToValidate="txtRFQTitle" Display="Dynamic"
                            ErrorMessage="Project is required." EnableViewState="False" Enabled="False">*</asp:RequiredFieldValidator>--%>
                                    <asp:RequiredFieldValidator ID ="rfvRFQTitle" runat="server" CssClass="error" ControlToValidate="txtRFQTitle" SetFocusOnError="true" ErrorMessage="RFQ title is required.">*</asp:RequiredFieldValidator>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                        <div class="col-md-6 rfq-field">
                            <label class="hashoo-form-label rfq-label">Project <span class="error">*</span></label>
                            <asp:UpdatePanel ID="upProject" runat="server">
                                <ContentTemplate>
                                    <asp:HiddenField ID="hdnProjectID" ClientIDMode="Static" runat="server" />
                                    <asp:TextBox ID="txtProject" runat="server" CssClass="hashoo-form-control form-control"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceProject" TargetControlID="txtProject" ServiceMethod="GetProjectList"
                            CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="true"
                            MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass" OnClientItemSelected="IAmSelected"
                            CompletionSetCount="30" runat="server" UseContextKey="false">
                                    </asp:AutoCompleteExtender>
                      <%--  <asp:RequiredFieldValidator ID="rfvProject" runat="server"
                            CssClass="error"  ControlToValidate="txtProject"SetFocusOnError="true" Display="Dynamic"
                            ErrorMessage="Project is required." EnableViewState="False" Enabled="False">*</asp:RequiredFieldValidator>--%>
                                    <asp:RequiredFieldValidator ID ="rfvProject" runat="server" CssClass="error" ControlToValidate="txtProject" SetFocusOnError="true" ErrorMessage="Project is required.">*</asp:RequiredFieldValidator>
                                    <div id="AutoCompleteMyElement"></div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                    <div class="rfq-actions">
                        <asp:UpdatePanel ID="UpButtons" runat="server">
                            <ContentTemplate>
                                <asp:Button ID="btnSave" AccessKey="S" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="hashoo-btn hashoo-btn-success btn btn-success" ></asp:Button>
                                <asp:TextBox ID="txthdnRFQID" runat="server" Style="display: none;"></asp:TextBox>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
        </div>
    </div>
<script type="text/javascript">
    function IAmSelected(source, eventArgs) {
        document.getElementById("hdnProjectID").value = eventArgs.get_value().toString();
    }

</script>
</asp:Content>

