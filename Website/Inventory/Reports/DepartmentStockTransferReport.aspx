<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="DepartmentStockTransferReport.aspx.cs" Inherits="Inventory_Reports_DepartmentStockTransferReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .department-transfer .filter-grid { display: grid; grid-template-columns: repeat(3,minmax(0,1fr)); gap: 16px 24px; }
        .department-transfer .filter-grid > div { min-width: 0; }
        .department-transfer .filter-label { display: block; font-size: 16px; font-weight: 700; color: #343a40; margin-bottom: 8px; }
        .department-transfer .filter-grid .form-control { width: 100% !important; max-width: 100%; box-sizing: border-box; min-height: 34px; }
        .department-transfer .date-field { display: flex; align-items: center; gap: 8px; }
        .department-transfer .date-field .form-control { flex: 1; min-width: 0; }
        .department-transfer .date-field img { cursor: pointer; width: 20px; height: 20px; }
        .department-transfer .report-actions { display: flex; align-items: center; justify-content: center; gap: 15px; margin-top: 20px; }
        .department-transfer .report-scroll { overflow: auto; max-height: 600px; width: 100%; }
        .department-transfer .report-scroll th { background: #495057 !important; color: white !important; white-space: nowrap; font-size: 13px; }
        .department-transfer .report-scroll td { padding: 8px; }
        @media(max-width: 991px) { .department-transfer .filter-grid { grid-template-columns: repeat(2,minmax(0,1fr)); } }
        @media(max-width: 600px) { .department-transfer .filter-grid { grid-template-columns: minmax(0,1fr); } }
        .department-transfer .report-scroll table { min-width: 100%; width: max-content !important; }
        .department-transfer .report-scroll th, .department-transfer .report-scroll td { white-space: nowrap; }
        .department-transfer .report-scroll .footerstyle td { font-weight: bold; background: #eef1f4; }
    </style>
    <div class="hashoo-main-content department-transfer">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Department Stock Transfer Report</h4>
                <p class="hashoo-page-subtitle">Search and generate Department Stock Transfer Report</p>
            </div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                        <asp:HiddenField ID="hdnFromCostCentre" runat="server" />
                        <asp:HiddenField ID="hdnToCostCentre" runat="server" />
            <div class="card" style="margin-bottom:20px; border:1px solid #ddd;">
                <div class="card-header bg-primary" style="padding:10px 15px;">
                    <h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                </div>
                <div class="card-body" style="padding:20px;">
                    <div id="tblListContent" class="filter-grid">
                        <div class="form-group">
                            <label class="filter-label">Property</label>
                            <asp:UpdatePanel ID="Ajaxpanel23" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">Group/Category</label>
                            <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlSubSegment" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                    <asp:ListItem Text="Major Group" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Item Group" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Article" Value="3"></asp:ListItem>
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">From Date <span class="error">*  </span></label>
                            <div class="date-field"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox" ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ValidityDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ValidityDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="ValidityDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate" ErrorMessage="From Date is required."></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">From Department</label>
                            <asp:TextBox ID="txtFromCostCentre" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceFromCostCentre" runat="server" ServiceMethod="GetFromCostCentreList"
                            TargetControlID="txtFromCostCentre" CompletionListElementID="Div1" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedFromCostCentreID">
                        </asp:AutoCompleteExtender>
                        <div id="Div1">
                        </div>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">To Department <span class="error">*  </span></label>
                            <asp:TextBox ID="txtToCostCentre" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceToCostCentre" runat="server" ServiceMethod="GetToCostCentreList"
                            TargetControlID="txtToCostCentre" CompletionListElementID="Div2" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedToCostCentreID">
                        </asp:AutoCompleteExtender>
                        <div id="Div2">
                        </div>
                        <asp:RequiredFieldValidator ID="rfvToCostCentre" runat="server" ControlToValidate="txtToCostCentre" ErrorMessage="To Department is required."></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">To Date <span class="error">*  </span></label>
                            <div class="date-field"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ValidityToImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ValidityToCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ValidityToImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate" ErrorMessage="To Date is required."></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="filter-label">Store</label>
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        </div>
                        <div class="form-group" style="display: none;">
                            <label class="filter-label">Closed</label>
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlClosed" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                                    <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="No" Value="2"></asp:ListItem>
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        </div>
                    </div>

            <div id="tblbutton" class="report-actions">
                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary" />
                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="80px" Height="23px" Style="margin-left: 0;" OnClick="btnExcel_Click" ToolTip="Excel" />
                    </div>
                </div>
            </div>
            <div class="card" style="margin-bottom:20px; border:1px solid #ddd;">
                <div class="card-header bg-info" style="padding:10px 15px;">
                    <h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Department Stock Transfer List</h2>
                </div>
                <div class="card-body" style="padding:20px;">
                    <div class="report-scroll table-responsive">
                <asp:GridView CssClass="table table-striped table-bordered table-hover" ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                    ShowFooter="True" AutoGenerateColumns="False" GridLines="Horizontal">
                    <Columns>

                        <asp:BoundField DataField="Major_Group_Category" HeaderText="Major Group Category"></asp:BoundField>
                        <asp:BoundField DataField="Item_Group" HeaderText="Item Group"></asp:BoundField>
                        <asp:BoundField DataField="Article" HeaderText="Item/Article Name"></asp:BoundField>
                        <asp:TemplateField HeaderText="Opening Stock Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"OpeningStockQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["OpeningStockQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Opening Stock Total Value" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"OpeningStockTotalValue"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["OpeningStockTotalValue"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Transfer By Store Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TransferByStoreQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TransferByStoreQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Transfer By Store Total Value" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TransferByStoreTotalValue"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TransferByStoreTotalValue"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Transfer By Department Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TransferByDepartmentQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TransferByDepartmentQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Transfer By Department Total Value" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TransferByDepartmentTotalValue"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TransferByDepartmentTotalValue"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Receiving Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TotalReceivingQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TotalReceivingQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Receiving Total Value" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TotalReceivingTotalValue"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TotalReceivingTotalValue"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Closing Stock Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TotalClosingStockQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TotalClosingStockQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Closing Stock Total Value" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TotalClosingStockTotalValue"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TotalClosingStockTotalValue"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Consumed Quantity" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"TotalConsumedQuantity"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["TotalConsumedQuantity"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Cost of Goods Sold" ItemStyle-Wrap="false" ItemStyle-HorizontalAlign="Right" FooterStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem,"COGS"))%>
                            </ItemTemplate>
                            <FooterTemplate>
                                <%# String.Format("{0:N2}", ViewState["COGS"])%>
                            </FooterTemplate>
                            <FooterStyle HorizontalAlign="Right"></FooterStyle>
                            <ItemStyle HorizontalAlign="Right" Wrap="False"></ItemStyle>
                        </asp:TemplateField>
                        <%--  <asp:BoundField DataField="Is_Closed" HeaderText="Closed"></asp:BoundField>--%>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="headerstyle2" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
                <%--                <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
                    <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="button" CommandName="First"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="button" CommandName="Previous"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="button" CommandName="Next"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="button" CommandName="Last"
                        OnCommand="ChangePage" Visible="False" />
                    <br />
                    <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                        BorderColor="Transparent"> Page </asp:Label>
                    <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                        BorderColor="Transparent"></asp:Label>
                    <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                        BorderColor="Transparent"> of </asp:Label>
                    <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                        BorderColor="Transparent"></asp:Label>
                </div>--%>
            </div>
            </div>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>
        </div>
    </div>

    <script type="text/javascript">

        function SelectedFromCostCentreID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtFromCostCentre.ClientID%>").val(name[1].trim())
            $("#<%=hdnFromCostCentre.ClientID%>").val(name[0].trim())
        }

        function SelectedToCostCentreID(source, eventArgs) {
            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtToCostCentre.ClientID%>").val(name[1].trim())
            $("#<%=hdnToCostCentre.ClientID%>").val(name[0].trim())
        }
    </script>

</asp:Content>
