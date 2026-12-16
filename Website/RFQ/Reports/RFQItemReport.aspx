<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="RFQItemReport.aspx.cs" Inherits="RFQ_Reports_RFQItemReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-item .hashoo-page-title { font-size:28px; color:#343a40; font-weight:700; }
        .rfq-item .hashoo-page-subtitle { text-align:left; margin:6px 0 16px; color:#6c757d; }
        .rfq-item .hashoo-card { background:#fff; border:1px solid #dee2e6; border-radius:6px; margin-bottom:20px; min-width:0; }
        .rfq-item .hashoo-card-body { padding:20px; }
        .rfq-item .rfq-card-heading { background:#007bff; color:#fff; padding:12px 20px; border-radius:5px 5px 0 0; font-size:18px; font-weight:700; margin:0; }
        .rfq-item .rfq-field { width:100%; max-width:360px; }
        .rfq-item .rfq-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:8px; }
        .rfq-item .rfq-field input[type=text] { width:100% !important; max-width:100%; min-height:36px; box-sizing:border-box; border:1px solid #ced4da; border-radius:4px; padding:6px 10px; }
        .rfq-item .rfq-actions { display:flex; align-items:center; gap:12px; margin-top:20px; flex-wrap:wrap; }
        .rfq-item .rfq-actions input[type=submit] { background:#007bff; color:#fff; border:0; border-radius:4px; padding:8px 24px; cursor:pointer; }
        .rfq-item .rfq-scroll { overflow:auto; max-height:600px; width:100%; position:relative; }
        .rfq-item .rfq-scroll table { min-width:100%; border-collapse:collapse; }
        .rfq-item .rfq-scroll th { background:#495057 !important; color:#fff !important; font-size:13px; white-space:nowrap; }
        .rfq-item .rfq-scroll td, .rfq-item .rfq-scroll th { padding:9px; border:1px solid #dee2e6; }
        .rfq-item .rfq-scroll th a { color:#fff !important; }
        .rfq-item .rfq-scroll td { overflow-wrap:break-word; }
        .rfq-item .rfq-fields { display:grid; grid-template-columns:repeat(3,minmax(0,1fr)); gap:20px; align-items:start; }
        .rfq-item .rfq-field { max-width:none; min-width:0; }
        .rfq-item .rfq-field textarea { width:100% !important; box-sizing:border-box; min-height:80px; border:1px solid #ced4da; border-radius:4px; padding:8px 10px; resize:vertical; }
        .rfq-item .rfq-scroll { max-height:600px; }
        .rfq-item .rfq-scroll table { min-width:1400px; }
        .rfq-item .rfq-pagination { text-align:center; padding:16px 0 4px; }
        .rfq-item .rfq-pagination input[type=submit] { background:#007bff; color:white; border:0; border-radius:4px; padding:6px 12px; margin:3px; }
        @media(max-width:1000px) { .rfq-item .rfq-fields { grid-template-columns:repeat(2,minmax(0,1fr)); } }
        @media(max-width:600px) { .rfq-item .rfq-fields { grid-template-columns:1fr; } }
    </style>
    <div class="hashoo-main-content rfq-item">
      <div class="hashoo-container">
        <div class="hashoo-page-header">
            <h4 class="hashoo-page-title">RFQ Item Report</h4>
            <p class="hashoo-page-subtitle">Search and review RFQ items and supplier responses.</p>
        </div>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="hashoo-card" id="tblListContent">
                <h2 class="rfq-card-heading">Filter Criteria</h2>
                <div class="hashoo-card-body">
                        <asp:Label ID="LblError" runat="server" CssClass="error" Style="color: Red;"></asp:Label>
                        <asp:HiddenField ID="hdnPreparedBy" runat="server" />
                        <asp:HiddenField ID="hdnItems" runat="server" />
                        <asp:HiddenField ID="hdnSentTo" runat="server" />
                        <asp:HiddenField ID="hdnSupplier" runat="server" />
                    <div class="rfq-fields">
                    <div class="rfq-field">
                        <div class="rfq-label">Item</div>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                 <asp:HiddenField ID="hdnitemID" ClientIDMode="Static" runat="server" />
                                <asp:TextBox ID="txtitem" runat="server" ValidationGroup="ItemTransHistory"></asp:TextBox>
                                <asp:AutoCompleteExtender ID="aceItem" TargetControlID="txtitem" ServiceMethod="GetItemList"
                            CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="true"
                            MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass" OnClientItemSelected="IAmSelected"
                            CompletionSetCount="30" runat="server" UseContextKey="false">
                        </asp:AutoCompleteExtender>
                      
                        <div id="AutoCompleteMyElement">
                        </div>
                               
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="rfq-field">
                        <div class="rfq-label">RFQ ID</div>
                        <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtRFQID" runat="server" ValidationGroup="ItemTransHistory"></asp:TextBox>
                               
                             
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    <div class="rfq-field">
                        <div class="rfq-label">Question</div>
                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtQuestion"  TextMode="MultiLine" runat="server" ValidationGroup="ItemTransHistory"></asp:TextBox>
                               
                              
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                    </div>
                    <div id="tblbutton" class="rfq-actions">
                        <asp:Button ID="btnSearch" TabIndex="0" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" />
                        <asp:ImageButton ID="btnExcel" runat="server" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                            Width="80px" Height="23px" Style="margin-left: 15px;" OnClick="btnExcel_Click" ToolTip="Excel" />
                    </div>
                </div>
            </div>
            <div class="clear"></div>
            <div class="hashoo-card">
                <div class="hashoo-card-body">
                    <asp:UpdatePanel ID="upGrid"  runat="server"  >
                        <ContentTemplate>
                            <div class="gridscroll rfq-scroll">
                       <asp:GridView ID="gvReport" SkinID="WithOutPaging" runat="server" Width="100%" EmptyDataText="No Data Found!"
                    ShowFooter="False" AutoGenerateColumns="False" GridLines="Horizontal">
                    <Columns>

                      <%--  <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="PO ID">
                            <ItemTemplate>
                                <a href='<%# "/Procurement/Transaction/PurchaseOrder.aspx?OperationMode=Edit&SentTo="+DataBinder.Eval(Container.DataItem,"POSentTo") +"&POID="+ DataBinder.Eval(Container.DataItem,"Purchase_Order_ID") %>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Purchase_Order_ID")%>);"
                                    target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                            </ItemTemplate>
                        </asp:TemplateField>--%>

                        <asp:BoundField DataField="RFQ_Code" HeaderText="RFQ ID"></asp:BoundField>
                        <asp:BoundField DataField="RFQ_Title" HeaderText="RFQ Title"></asp:BoundField>
                        <asp:BoundField DataField="Project_Title" HeaderText="Project"></asp:BoundField>
                        <asp:BoundField DataField="RFQStatus" HeaderText="Status"></asp:BoundField>
                        <asp:BoundField DataField="QI" HeaderText="Question/Item"></asp:BoundField>
                        <asp:BoundField DataField="Question_Description" HeaderText="Question Description"></asp:BoundField>
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" DataFormatString="{0:###,##0.##}"></asp:BoundField>
                        <asp:BoundField DataField="Units_Of_Measurement" HeaderText="UoM"></asp:BoundField>
                     
                         <asp:BoundField DataField="Unit_Price" HeaderText="Unit Price"  DataFormatString="{0:###,##0.00}"></asp:BoundField>
                         <asp:BoundField DataField="Response" HeaderText="Response"></asp:BoundField>
                           <asp:BoundField DataField="Supplier_Name" HeaderText="Bid Submitted By"></asp:BoundField>
                         <asp:BoundField DataField="Bid_submit_date" HeaderText="Bid Submitted Date"></asp:BoundField>
                        <asp:BoundField DataField="Created_By_Name" HeaderText="Prepared By"></asp:BoundField>
                        <asp:BoundField DataField="CreatedDate" HeaderText="Prepared Date"></asp:BoundField>
                        
                      
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="headerstyle2" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
                            </div>
                 <div class="rfq-pagination">
                                        <asp:Button ID="btnFirst" runat="server" Text="<<" CssClass="button" CommandName="First"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="<" CssClass="button" CommandName="Previous"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnNext" runat="server" Text=">" CssClass="button" CommandName="Next"
                                            OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnLast" runat="server" Text=">>" CssClass="button" CommandName="Last"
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
                        </ContentTemplate>
                    </asp:UpdatePanel>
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
        function IAmSelected(source, eventArgs) {
            document.getElementById("hdnitemID").value = eventArgs.get_value().toString();
        }

    </script>
</asp:Content>

