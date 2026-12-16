<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPage.master" AutoEventWireup="false" CodeFile="ItemledgerReport.aspx.vb" Inherits="ItemledgerReport" %>



<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <div class="hashoo-main-content">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Item Ledger Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Item Ledger Report</p>
            </div>
            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
                    <asp:Label ID="lblerror" runat="server" CssClass="error"></asp:Label>
                </ContentTemplate>
            </asp:UpdatePanel>
            <div class="card" style="margin-bottom: 20px; border: 1px solid #ddd;">
                <div class="card-header bg-primary" style="padding: 10px 15px;">
                    <h2 class="card-title" style="margin: 0; color: white; font-weight: bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                </div>
                <div class="card-body" style="padding: 20px;">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Property <span class="error">*  </span></label>
                                <asp:UpdatePanel ID="upnlProperty" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <%--<td class="tdRight">Nature </td>--%>
                        <div style="position: relative; width: 0;">
                            <asp:UpdatePanel ID="Ajaxpanel4" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlNature" runat="server" Visible="false" CssClass="form-control"></asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlNature" InitialValue="">*</asp:RequiredFieldValidator>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Store</label>
                                <asp:UpdatePanel ID="Ajaxpanel5" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control"></asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlWarehouse" InitialValue="">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Status</label>
                                <asp:UpdatePanel ID="Ajaxpanel3" runat="server">
                                    <ContentTemplate>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control"></asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvStatus" runat="server" ControlToValidate="ddlStatus" InitialValue="">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <%--<td></td>--%>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>From Date <span class="error">*  </span></label>
                                <asp:UpdatePanel ID="Ajaxpanel11" runat="server">
                                    <ContentTemplate>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtFromDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="imgFromDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="ceDate" CssClass="MyCalendar" runat="server" TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="imgFromDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Item From <span class="error">*  </span></label>
                                <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtItem" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="txtItem_AutoCompleteExtender" runat="server"
                                            ServiceMethod="GetItemList" TargetControlID="txtItem"
                                            CompletionListElementID="AutoCompleteMyElement"
                                            CompletionInterval="0" EnableCaching="True"
                                            MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass"
                                            CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30"
                                            UseContextKey="True">
                                        </asp:AutoCompleteExtender>
                                        <asp:RequiredFieldValidator ID="rfvItem" runat="server" ErrorMessage="Item From is required." ControlToValidate="txtItem"></asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <div id="AutoCompleteMyElement"></div>
                                <asp:HiddenField ID="hdnitemCode" runat="server" Value="" />
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>To Date <span class="error">*  </span></label>
                                <asp:UpdatePanel ID="udpToDate" runat="server">
                                    <ContentTemplate>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtToDate" runat="server" SkinID="small-textbox" MaxLength="10" CssClass="form-control" placeholder="dd/MM/yyyy"></asp:TextBox>
                                            <span class="input-group-addon">
                                                <asp:Image ID="imgToDate" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" Style="cursor: pointer;" />
                                            </span>
                                        </div>
                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server" TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="imgToDate"></ajaxToolkit:CalendarExtender>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtToDate">*</asp:RequiredFieldValidator>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Item To</label>
                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtItemTo" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server"
                                            ServiceMethod="GetItemList" TargetControlID="txtItemTo"
                                            CompletionListElementID="AutoCompleteMyElementTo"
                                            CompletionInterval="0" EnableCaching="True"
                                            MinimumPrefixLength="1" FirstRowSelected="true"
                                            CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                                            CompletionListItemCssClass="CompletionListItemCssClass"
                                            CompletionListCssClass="CompletionListCssClass"
                                            CompletionSetCount="30"
                                            UseContextKey="True">
                                        </asp:AutoCompleteExtender>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <div id="AutoCompleteMyElementTo"></div>
                                <asp:HiddenField ID="hdnitemCodeTo" runat="server" Value="" />
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 text-center">
                            <asp:UpdatePanel ID="Ajaxpanel7" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnView" AccessKey="V" runat="server" Text="View" CssClass="btn btn-primary" />
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <asp:ImageButton runat="server" ID="ibtnExport" ToolTip="Export to Excel" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80" Height="23" Style="display: inline-block; vertical-align: middle;" AccessKey="E" Visible="false" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

