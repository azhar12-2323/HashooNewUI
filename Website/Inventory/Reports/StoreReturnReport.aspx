<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="StoreReturnReport.aspx.cs" Inherits="StoreReturnReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
<style type="text/css">
.sr-report .pr-filters { display:flex; flex-wrap:wrap; }
.sr-report .form-group { margin-bottom:18px; }
.sr-report .form-group label { display:block; font-size:16px; font-weight:600; margin-bottom:8px; color:#212529; }
.sr-report .form-control { width:100%; box-sizing:border-box; }
.sr-report .pr-date { display:flex; align-items:center; gap:8px; }
.sr-report .pr-date input { flex:1; min-width:0; }
.sr-report .pr-date img { cursor:pointer; }
.sr-report .pr-actions { padding-top:12px; }
.sr-report .pr-actions input[type=image] { vertical-align:middle; }
.sr-report .pr-grid { overflow:auto; max-height:600px; width:100%; }
.sr-report .pr-grid table { white-space:nowrap; min-width:100%; }
.sr-report .pr-grid th { background:#495057; color:white; }
.sr-report .pr-grid th a { color:inherit; }
@media(max-width:767px) { .sr-report .pr-filters > div { width:100%; flex:0 0 100%; max-width:100%; } }
</style>
<div class="hashoo-main-content sr-report"><div class="hashoo-container">
<div class="hashoo-page-header"><h4 class="hashoo-page-title">Store Return Report</h4><p class="hashoo-page-subtitle">Search and generate Store Return Report</p></div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="card" id="tblListContent" style="margin-bottom:20px;border:1px solid #ddd;">
                <div class="card-header bg-primary" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-filter"></i> Filter Criteria</h2></div>
                <div class="card-body" style="padding:20px;">
                    <div class="mb-3">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                        <asp:HiddenField ID="hdnReceiptID" runat="server" />
                        <asp:HiddenField ID="hdnOriginID" runat="server" />
                        <asp:HiddenField ID="hdnPOID" runat="server" />
                        <asp:HiddenField ID="hdnItemID" runat="server" />
                    </div><div class="row pr-filters">
                

                
                    <div class="col-md-4"><div class="form-group"><label>Property</label>
                        <asp:DropDownList ID="ddlProperty" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                    <div class="col-md-4"><div class="form-group"><label>Store Return ID</label>
                        <asp:TextBox ID="txtReceiptID" runat="server" CssClass="form-control"></asp:TextBox>
                        <%--<asp:AutoCompleteExtender ID="aceReceiptID" runat="server" ServiceMethod="GetReceiptIDList"
                            TargetControlID="txtReceiptID" CompletionListElementID="Div1" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedReceiptID">
                        </asp:AutoCompleteExtender>
                        <div id="Div1">
                        </div>--%>

                    </div></div>
                    <div class="col-md-4"><div class="form-group"><label>Return Type</label>
                        <asp:DropDownList ID="ddlReceiptType" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>


                    <div class="col-md-4"><div class="form-group"><label>Store</label>
                        <asp:DropDownList ID="ddlStore" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                

                
                    <div class="col-md-4"><div class="form-group"><label>Origin Type</label>
                        <asp:DropDownList ID="ddlOriginType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProperty_SelectedIndexChanged" CssClass="form-control">
                      </asp:DropDownList>
                    </div></div>
                    <div class="col-md-4"><div class="form-group"><label>Origin</label>
                        <asp:TextBox ID="txtOrigin" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceOrigin" runat="server" ServiceMethod="GetUserList"
                            TargetControlID="txtOrigin" CompletionListElementID="Div2" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedOriginID">
                        </asp:AutoCompleteExtender>
                        <div id="Div2">
                        </div>
                    </div></div>

                     
                    <div class="col-md-4"><div class="form-group"><label>Item Group</label>
                        <asp:UpdatePanel ID="Ajaxpanel12" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList CssClass="form-control" ID="ddlRootCategoryID" Enabled="false" runat="server">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div></div>
                    <div class="col-md-4"><div class="form-group"><label>From Date <span class="error">*  </span></label>
                        <div class="pr-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server" ErrorMessage="From Date is required." ControlToValidate="txtFromDate"></asp:RequiredFieldValidator>
                    </div></div>
                
                

                    <div class="col-md-4"><div class="form-group"><label>Item / Article</label>
                        <asp:TextBox ID="txtItemID" Enabled="false" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:AutoCompleteExtender ID="aceItemID" runat="server" ServiceMethod="GetAllItemList"
                            TargetControlID="txtItemID" CompletionListElementID="Div4" CompletionInterval="0"
                            EnableCaching="True" MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass"
                            CompletionSetCount="30" UseContextKey="false" OnClientItemSelected="SelectedItemListID">
                        </asp:AutoCompleteExtender>
                        <div id="Div4">
                        </div>

                    </div></div>
                   


                    <div class="col-md-4"><div class="form-group"><label>Closed</label>
                        <asp:DropDownList ID="ddlLastApproved" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Closed" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Not Closed" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                    <div class="col-md-4"><div class="form-group"><label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>
                    <div class="col-md-4"><div class="form-group"><label>To Date <span class="error">*  </span></label>
                        <div class="pr-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                            ReadOnly="false" CssClass="form-control"></asp:TextBox>
                        <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                        <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                            TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                        </ajaxToolkit:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvToDate" runat="server" ErrorMessage="To Date is required." ControlToValidate="txtToDate"></asp:RequiredFieldValidator>
                    </div></div>
                

                

                    <div class="col-md-4"><div class="form-group"><label>Pending Action</label>
                        <asp:DropDownList ID="ddlPendingAction" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                    

                    <div class="col-md-4"><div class="form-group"><label>Stock</label>
                        <asp:DropDownList ID="ddlStock" Enabled="false" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Stock" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Non-Stock" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                    <div class="col-md-4"><div class="form-group"><label>IDs Post</label>
                        <asp:DropDownList ID="ddlIDSPosted" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Posted" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Un-posted" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                
                
                    <div class="col-md-4"><div class="form-group"><label>Expenditure Type</label>
                        <asp:DropDownList ID="ddlExpType" Enabled="false" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div></div>

                    
                    <div class="col-md-4"><div class="form-group"><label>MFF Post</label>
                        <asp:DropDownList ID="ddlPost" runat="server" CssClass="form-control">
                            <asp:ListItem Text="All" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Posted" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Un-posted" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div></div>

                    

                
                
                    <div class="col-md-4"><div class="form-group"><label>&nbsp;</label>
                        <asp:CheckBox ID="ChkShowArticles" Text="Show Articles" OnCheckedChanged="ChkShowArticles_CheckedChanged" AutoPostBack="true" runat="server" />
                    </div></div>
                    
                    
                    
                    
                    
                
                

                
            </div>


<div id="tblbutton" class="text-center pr-actions">
<asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click"  CssClass="btn btn-primary" />
<asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="90px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
</div></div></div>

            <div class="card" style="margin-bottom:20px;border:1px solid #ddd;"><div class="card-header bg-info" style="padding:10px 15px;"><h2 class="card-title" style="margin:0;color:white;font-weight:bold;"><i class="fa fa-list"></i> Store Return List</h2></div><div class="card-body" style="padding:20px;"><div class="table-responsive pr-grid">
                <asp:GridView CssClass="table table-striped table-bordered table-hover" ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal">
                    <Columns>

                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Store Return ID">
                            <ItemTemplate>
                                <a href='<%# "/"+DataBinder.Eval(Container.DataItem,"Link")+DataBinder.Eval(Container.DataItem,"Sent_To_UserName") + "&TransactionID="+ DataBinder.Eval(Container.DataItem,"Transaction_ID") %>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Receipt_Master_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="PurchaseReturnIDs" HeaderText="Purchase Return ID" Visible="false"></asp:BoundField>
                        <asp:BoundField DataField="Branch_Name" HeaderText="Property"></asp:BoundField>
                        <asp:BoundField DataField="Receipt_Type" HeaderText="Return Type"></asp:BoundField>
                        <asp:BoundField DataField="Payment_Advice_ID" HeaderText="Payment Advice ID" Visible="false"></asp:BoundField>
                        <asp:BoundField DataField="Origin" HeaderText="Origin"></asp:BoundField>
                        <asp:BoundField DataField="Delivery_Date" Visible="false" HeaderText="Delivery Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Receipt_Date" HeaderText="Return Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Difference_Time" Visible="false" HeaderText="Time Difference"></asp:BoundField>
                        <asp:BoundField DataField="Delivery_Status" Visible="false" HeaderText="Delivery Status" DataFormatString="{0:hh:mm}"></asp:BoundField>
                        <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Prepared_BY" HeaderText="Prepared By"></asp:BoundField>
                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                        <asp:BoundField DataField="Warehouse_Name" HeaderText="Store"></asp:BoundField>
                        <asp:BoundField DataField="Item_ID" HeaderText="Article ID"></asp:BoundField>
                        <asp:BoundField DataField="Name" HeaderText="Item / Article Name"></asp:BoundField>
                       
                        <asp:BoundField DataField="Rec_Qty" HeaderText="Store Return Qty"></asp:BoundField>
                         <asp:BoundField DataField="PurchaseReturnQty" Visible="false" HeaderText="Purchase Return Qty"></asp:BoundField>
                        <asp:BoundField DataField="Total_Received_Qty" HeaderText="Total Rec Qty"></asp:BoundField>
                        <asp:BoundField DataField="Tolerance_Quantity" HeaderText="Tolerance Qty"></asp:BoundField>
                        <asp:BoundField DataField="Rejected_Qty" HeaderText="Rej Qty"></asp:BoundField>
                        <asp:BoundField DataField="Measurement_type" HeaderText="UoM"></asp:BoundField>
                        <asp:BoundField DataField="Serial_No" HeaderText="Serial No."></asp:BoundField>
                        <asp:BoundField DataField="Unit_Price" HeaderText="Unit Price" DataFormatString="{0:N2}"></asp:BoundField>
                        <asp:BoundField DataField="Total_Value" HeaderText="Total Price" DataFormatString="{0:N2}"></asp:BoundField>
                        <asp:BoundField DataField="GstTax" HeaderText="GST %"></asp:BoundField>
                        <asp:BoundField DataField="Gst_Amount" HeaderText="GST Amount"></asp:BoundField>
                        <asp:BoundField DataField="Remarks" HeaderText="Remarks"></asp:BoundField>
                        <asp:BoundField DataField="Stock" HeaderText="Stock"></asp:BoundField>
                        <asp:BoundField DataField="Expenditure_Type_Name" HeaderText="Expenditure Type"></asp:BoundField>
                        <asp:BoundField DataField="E_Expiry_Date" HeaderText="Expiry Date" DataFormatString="{0:dd/MM/yyyy}"></asp:BoundField>
                        <asp:BoundField DataField="Warranty_Period" HeaderText="Warranty Period"></asp:BoundField>
                        <%--<asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>--%>
                        <asp:BoundField DataField="Last_Aproved" HeaderText="Closed"></asp:BoundField>
                        <asp:BoundField DataField="PO_ID" Visible="false" HeaderText="PO ID"></asp:BoundField>
                        <asp:BoundField DataField="Department_Name" Visible="false" HeaderText="PO Department"></asp:BoundField>
                        <asp:BoundField DataField="posted_in_gl" HeaderText="MFF Post"></asp:BoundField>
                        <asp:BoundField DataField="IDsPost" HeaderText="IDs Post"></asp:BoundField>
                        <asp:BoundField DataField="DeliveryChallanNo" Visible="false" HeaderText="DC No."></asp:BoundField>
                        <asp:BoundField DataField="InvoiceNo" Visible="false" HeaderText="Invoice No."></asp:BoundField>
                        <asp:BoundField DataField="InvoiceDate" Visible="false" HeaderText="Invoice Date" DataFormatString="{0:dd/MM/yyyy hh:mm tt}"></asp:BoundField>
                        <asp:BoundField DataField="Status" HeaderText="Status"></asp:BoundField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="thead-dark" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
            </div>
            <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
                <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="btn btn-secondary btn-sm" CommandName="First" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-secondary btn-sm" CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-secondary btn-sm" CommandName="Next" OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="btn btn-secondary btn-sm" CommandName="Last" OnCommand="ChangePage" Visible="False" />
                <br />
                <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                <asp:Label ID="lblCurrentPage" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                <asp:Label ID="lbltotalPages" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
            </div>
</div></div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExcel" />
        </Triggers>
    </asp:UpdatePanel>
</div></div>
    <script type="text/javascript">

        <%--function SelectedReceiptID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtReceiptID.ClientID%>").val(name[2].trim())
            $("#<%=hdnReceiptID.ClientID%>").val(name[2].trim())
        }--%>

        function SelectedOriginID(source, eventArgs) {

            //var name = source._element.value.split(' | ');
            var name = source._element.value;
            //source._element.value = name[0].trim();
            <%--$("#<%=txtOrigin.ClientID%>").val(name[2].trim())--%>
            $("#<%=txtOrigin.ClientID%>").val(name.trim())
            //$("#<%=hdnOriginID.ClientID%>").val(name[2].trim())
            $("#<%=hdnOriginID.ClientID%>").val(name.trim())
        }

        <%--function SelectedPOID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtPOID.ClientID%>").val(name[2].trim())
            $("#<%=hdnPOID.ClientID%>").val(name[2].trim())
        }--%>

        function SelectedItemListID(source, eventArgs) {

            var name = source._element.value.split(' | ');
            source._element.value = name[0].trim();
            $("#<%=txtItemID.ClientID%>").val(name[2].trim())
            $("#<%=hdnItemID.ClientID%>").val(name[2].trim())
        }

    </script>
</asp:Content>
