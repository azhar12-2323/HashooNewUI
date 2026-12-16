<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="ArticleConsumptionReport.aspx.cs" Inherits="Inventory_Reports_ArticleConsumptionReport" %>
<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .article-consumption .filter-grid { display: grid; grid-template-columns: repeat(3,minmax(0,1fr)); gap: 16px 24px; }
        .article-consumption .filter-grid > div { min-width: 0; }
        .article-consumption .filter-label { display: block; font-size: 16px; font-weight: 700; color: #343a40; margin-bottom: 8px; }
        .article-consumption .filter-grid .form-control { width: 100% !important; max-width: 100%; box-sizing: border-box; min-height: 34px; }
        .article-consumption .date-field { display: flex; align-items: center; gap: 8px; }
        .article-consumption .date-field .form-control { flex: 1; min-width: 0; }
        .article-consumption .date-field img { cursor: pointer; width: 20px; height: 20px; }
        .article-consumption .report-actions { display: flex; align-items: center; justify-content: center; gap: 15px; margin-top: 20px; }
        .article-consumption .report-scroll { overflow: auto; max-height: 600px; width: 100%; }
        .article-consumption .report-scroll th { background: #495057 !important; color: white !important; white-space: nowrap; font-size: 13px; }
        .article-consumption .report-scroll td { padding: 8px; }
        @media(max-width: 991px) { .article-consumption .filter-grid { grid-template-columns: repeat(2,minmax(0,1fr)); } }
        @media(max-width: 600px) { .article-consumption .filter-grid { grid-template-columns: minmax(0,1fr); } }
    </style>
    <div class="hashoo-main-content article-consumption">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Consumption Report by Article</h4>
                <p class="hashoo-page-subtitle">Search and generate Consumption Report by Article</p>
            </div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
            <div class="card" style="margin-bottom:20px; border:1px solid #ddd;">
                <div class="card-header bg-primary" style="padding:10px 15px;">
                    <h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2>
                </div>
                <div class="card-body" style="padding:20px;">
                    <div id="tblListContent" class="filter-grid">
                    <div class="form-group">
                        <label class="filter-label">Property <span class="error">*  </span></label>
                        <asp:DropDownList ID="ddlProperty" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">Store</label>
                        <asp:UpdatePanel ID="Ajaxpanel23" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlWarehouse" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">From Date <span class="error">*  </span></label>
                        <div class="date-field"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                ReadOnly="false" CssClass="form-control"></asp:TextBox>
                            <asp:Image ID="ValidityDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                            <ajaxToolkit:CalendarExtender ID="ValidityDateCalender" CssClass="MyCalendar" runat="server"
                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="ValidityDateImage">
                            </ajaxToolkit:CalendarExtender>
                            <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ControlToValidate="txtFromDate" ErrorMessage="From Date required."></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">Segment</label>
                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlSegment" Enabled="false" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">Major Group Category</label>
                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlMajorGroupCategory" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">To Date <span class="error">*  </span></label>
                        <div class="date-field"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ValidityToImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ValidityToCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ValidityToImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ControlToValidate="txtToDate" ErrorMessage="To Date required."></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">Sub Segment</label>
                        <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="ddlSubSegment" Enabled="false" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">Department</label>
                        <div>
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>

                                    <asp:TextBox ID="txtDepartment" runat="server" CssClass="txtbox form-control" Height="100px"></asp:TextBox>
                                    <asp:TextBox ID="txtDepartmentsHidden" runat="server" CssClass="txtbox form-control" Visible="false"></asp:TextBox>

                                    <asp:Panel ID="PnlDepartments" runat="server" CssClass="PnlDesignDeparts">
                                        <asp:CheckBoxList ID="cblDepartments" runat="server" DataTextField="Name" DataValueField="Department_ID" AutoPostBack="true" OnTextChanged="cblDepartment_TextChanged" onclick="OnclickDepartment(this)">
                                        </asp:CheckBoxList>

                                    </asp:Panel>

                                    <br />
                                    <asp:PopupControlExtender ID="PceSelectCustomer" runat="server" TargetControlID="txtDepartment"
                                        PopupControlID="PnlDepartments" Position="Bottom">
                                    </asp:PopupControlExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="filter-label">&nbsp;</label>
                        <asp:CheckBox ID="ChkSegmentDetails" Text="Show Segment Detail" AutoPostBack="true" OnCheckedChanged="ChkSegmentDetails_CheckedChanged" runat="server" />
                    </div>
                    </div>


                    <div id="tblbutton" class="report-actions">
                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click"  CssClass="btn btn-primary" />
                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="80px" Height="23px" CssClass="btn-image" OnClick="btnExcel_Click" ToolTip="Excel" />
                    </div>
                </div>
            </div>
            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;">
                <div class="card-header bg-info" style="padding:10px 15px;">
                    <h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Consumption Report Results</h2>
                </div>
                <div class="card-body" style="padding:20px;">
                    <div class="table-responsive report-scroll">
                <asp:GridView CssClass="table table-striped table-bordered table-hover" ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal">
                    <Columns>

                        <%--  <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PO ID">
                            <ItemTemplate>
                                <a href='<%# "/Procurement/Transaction/PurchaseOrder.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"POSentTo") +"&POID="+ DataBinder.Eval(Container.DataItem,"Purchase_Order_ID") %>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Purchase_Order_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                            </ItemTemplate>
                        </asp:TemplateField>--%>

                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                        <asp:BoundField DataField="Store" HeaderText="Store"></asp:BoundField>
                        <asp:BoundField DataField="Department" HeaderText="Department"></asp:BoundField>
                        <asp:BoundField DataField="Meal_Period" HeaderText="Segment"></asp:BoundField>
                        <asp:BoundField DataField="Meal_Type" HeaderText="Sub Segment"></asp:BoundField>
                        <asp:BoundField DataField="Category_Name" HeaderText="Major Group Category"></asp:BoundField>
                        <asp:BoundField DataField="Article_Name" HeaderText="Item / Article Name"></asp:BoundField>
                        <asp:BoundField DataField="UOM" HeaderText="UoM"></asp:BoundField>
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity"></asp:BoundField>
                        <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price"></asp:BoundField>
                        <asp:BoundField DataField="Total_Price" HeaderText="Total Price"></asp:BoundField>


                        <%--                        <asp:BoundField DataField="Department_Name" HeaderText="Store"></asp:BoundField>
                        <asp:BoundField DataField="Item_Group_Name" HeaderText="Item Group Category"></asp:BoundField>
                        <asp:BoundField DataField="Total_Issuance_Amount" HeaderText="Article ID"></asp:BoundField>--%>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="thead-dark" BackColor="#495057" ForeColor="White" Font-Bold="true" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
                    </div>
                <div style="margin-top:20px; margin-bottom:10px;" align="center">
                    <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary btn-sm" CommandName="First"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary btn-sm" CommandName="Previous"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary btn-sm" CommandName="Next"
                        OnCommand="ChangePage" Visible="False" />
                    <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary btn-sm" CommandName="Last"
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

        function OnclickDepartment(s, e) {

            var checked_checkboxes = $("[id*=cblDepartments] input:checked");
            var DepartmentName = "";
            checked_checkboxes.each(function () {

                var text = $(this).closest("td").find("label").html();
                DepartmentName += text + ',';

            });
            $("#<%=txtDepartment.ClientID%>").val(DepartmentName)

            return false;

        }

    </script>
</asp:Content>
