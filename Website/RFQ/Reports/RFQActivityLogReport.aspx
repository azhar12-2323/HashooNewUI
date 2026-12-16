<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="RFQActivityLogReport.aspx.cs" Inherits="RFQ_Reports_RFQActivityLogReport" %>

<asp:Content ID="Content5" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-activity .hashoo-page-title { font-size:28px; color:#343a40; font-weight:700; }
        .rfq-activity .hashoo-page-subtitle { text-align:left; margin:6px 0 16px; color:#6c757d; }
        .rfq-activity .hashoo-card { background:#fff; border:1px solid #dee2e6; border-radius:6px; margin-bottom:20px; min-width:0; }
        .rfq-activity .hashoo-card-body { padding:20px; }
        .rfq-activity .rfq-card-heading { background:#007bff; color:#fff; padding:12px 20px; border-radius:5px 5px 0 0; font-size:18px; font-weight:700; margin:0; }
        .rfq-activity .rfq-field { width:100%; max-width:360px; }
        .rfq-activity .rfq-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:8px; }
        .rfq-activity .rfq-field input[type=text] { width:100% !important; max-width:100%; min-height:36px; box-sizing:border-box; border:1px solid #ced4da; border-radius:4px; padding:6px 10px; }
        .rfq-activity .rfq-actions { display:flex; align-items:center; gap:12px; margin-top:20px; flex-wrap:wrap; }
        .rfq-activity .rfq-actions input[type=submit] { background:#007bff; color:#fff; border:0; border-radius:4px; padding:8px 24px; cursor:pointer; }
        .rfq-activity .rfq-scroll { overflow:auto; max-height:600px; width:100%; position:relative; }
        .rfq-activity .rfq-scroll table { min-width:100%; border-collapse:collapse; }
        .rfq-activity .rfq-scroll th { background:#495057 !important; color:#fff !important; font-size:13px; white-space:nowrap; }
        .rfq-activity .rfq-scroll td, .rfq-activity .rfq-scroll th { padding:9px; border:1px solid #dee2e6; }
        .rfq-activity .rfq-scroll th a { color:#fff !important; }
        .rfq-activity .rfq-scroll td { overflow-wrap:break-word; }
    </style>
    <div class="hashoo-main-content rfq-activity">
      <div class="hashoo-container">
        <div class="hashoo-page-header">
            <h4 class="hashoo-page-title">RFQ Activity Log Report</h4>
            <p class="hashoo-page-subtitle">Fields marked with * are mandatory</p>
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
                    <div class="rfq-field">
                        <div class="rfq-label">RFQ ID <span class="error">*</span></div>
                        <asp:UpdatePanel ID="UpdatePanel31" runat="server">
                            <ContentTemplate>
                                <asp:TextBox ID="txtRFQID" runat="server" ValidationGroup="ItemTransHistory"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPHFRef" runat="server" CssClass="error" ErrorMessage="RFQ ID is required!" ValidationGroup="ItemTransHistory"
                                    ControlToValidate="txtRFQID" SetFocusOnError="true">*</asp:RequiredFieldValidator>
                            </ContentTemplate>
                        </asp:UpdatePanel>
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

                        <asp:BoundField DataField="RFQ_ID" HeaderText="RFQ ID"></asp:BoundField>
                        <asp:BoundField DataField="User_ID" HeaderText="UserID"></asp:BoundField>
                        <asp:BoundField DataField="ActivityType_Name" HeaderText="Activity Type"></asp:BoundField>
                        <asp:BoundField DataField="Activity_Date" HeaderText="Activity Date" DataFormatString="{0:dd/MM/yyyy  hh:mm:tt}" ></asp:BoundField>
                        <asp:BoundField DataField="Sent_To" HeaderText="Sent To"></asp:BoundField>
                        <asp:BoundField DataField="Sent_Date" HeaderText="Send Date" DataFormatString="{0:dd/MM/yyyy  hh:mm:tt}"></asp:BoundField>
                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action"></asp:BoundField>
                        <asp:BoundField DataField="Sent_Comments" HeaderText="Comments"></asp:BoundField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />
                    <HeaderStyle CssClass="headerstyle2" />
                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                </asp:GridView>
               <%--  <div style="margin-top: 20px; margin-bottom: 70px;" align="center">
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

   
    </script>
</asp:Content>


