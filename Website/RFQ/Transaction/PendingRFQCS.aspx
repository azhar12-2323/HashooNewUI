<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="PendingRFQCS.aspx.cs" Inherits="RFQ_Transaction_PendingRFQCS" EnableEventValidation="false" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .myPanelClass {
            height: 200px !important;
        }

        .pending-rfq .filter-label {display:block;font-size:16px;font-weight:700;color:#343a40;margin-bottom:10px;}
        .pending-rfq .filter-input {display:block;width:100% !important;max-width:100%;min-height:36px;box-sizing:border-box;}
        .pending-rfq .report-card {background:#fff;border:1px solid #ddd;border-radius:6px;margin-bottom:20px;}
        .pending-rfq .report-actions {display:flex;align-items:center;justify-content:center;flex-wrap:wrap;gap:12px;margin-top:20px;}
        .pending-rfq .report-scroll {overflow:auto;width:100%;max-height:600px;}
        .pending-rfq .report-scroll table {min-width:100%;}
        .pending-rfq .report-scroll th {background:#495057 !important;color:#fff !important;font-size:13px;font-weight:bold;white-space:nowrap;padding:10px;}
        .pending-rfq .report-scroll td {padding:8px;vertical-align:middle;}
        .pending-rfq .report-pagination {text-align:center;margin:20px 0 10px;}
    </style>

    <div class="hashoo-main-content pending-rfq">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Pending RFQ Comparative Statement</h4>
                <p class="hashoo-page-subtitle">Search and view pending RFQ comparative statements</p>
            </div>
            <asp:UpdatePanel ID="upError" runat="server">
                    <ContentTemplate>
                        <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            <div class="hashoo-card report-card">
                <div class="hashoo-card-body" style="padding:20px;">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="filter-label">View</label>
                                <asp:UpdatePanel ID="upRFQStatus" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlRFQStatus" CssClass="form-control hashoo-form-control filter-input" runat="server">
                                        <asp:ListItem Text="Pending RFQ" Value="1"></asp:ListItem>
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <div class="filter-label"><asp:Label ID="lbPendingAt" runat="server" Text="Pending At"></asp:Label></div>
                                <asp:UpdatePanel ID="UpPendingAt" runat="server">
                                <ContentTemplate>



                                    <asp:HiddenField ID="hdnPendingAt" ClientIDMode="Static" runat="server" />
                                    <asp:TextBox ID="txtPendingAt" CssClass="form-control hashoo-form-control filter-input" runat="server"></asp:TextBox>
                                    <asp:AutoCompleteExtender ID="aceProject" TargetControlID="txtPendingAt" CssClass="form-control hashoo-form-control filter-input" ServiceMethod="GetUserList"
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
                        </div>
                    </div>
                    <div class="report-actions">
                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnSearch" CssClass="btn btn-primary hashoo-btn hashoo-btn-primary" runat="server" Text="View" OnClick="btnSearch_Click" />
                                    <%-- <asp:Button ID="btnCreate" runat="server" Text="Create" OnClick="btnCreate_Click" />--%>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        <asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" ToolTip="Excel" />
                    </div>
                </div>
            </div>
            <div class="hashoo-card report-card">
                <div class="hashoo-card-body" style="padding:20px;">
                    <asp:UpdatePanel ID="upGrid" runat="server">
        <ContentTemplate>
            <div class="report-scroll table-responsive">
                <asp:GridView ID="gvMyBucketRFQPendingTransactionsList" CssClass="hashoo-table table table-bordered table-hover mb-0" OnRowCommand="gvMyBucketRFQPendingTransactionsList_RowCommand" runat="server" Width="100%" EmptyDataText="No pending RFQ is available in your bucket."
                    ShowFooter="False" AutoGenerateColumns="False" SkinID="WithOutPaging" GridLines="None">
                    <Columns>
                        <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="RFQ ID">
                            <ItemTemplate>
                                <%--  <a id="RFQID" href='<%# "RFQ/Reports/ComparativeStatement.aspx?OperationMode=Edit&SentTo="+ User.Identity.Name +"&RFQID=" + DataBinder.Eval(Container.DataItem,"RFQ_ID") %>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, " RFQ_ID")%>);"
                                                            target="_parent">
                                                            <%# DataBinder.Eval(Container.DataItem, "RFQ_Code")%>
                                                        </a>--%>

                                <asp:LinkButton ID="RFQID" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "RFQ_Code")%>' CommandArgument='<%# DataBinder.Eval(Container.DataItem, "RFQ_ID")  + ";" +DataBinder.Eval(Container.DataItem, "Sent_Name")%>'></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:BoundField DataField="RFQ_Title" HeaderText="Title">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>
                        <asp:BoundField DataField="RFQ_Description" ItemStyle-Width="15%" HeaderText="Description">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Project_Title" ItemStyle-Width="15%" HeaderText="Project">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>

                        <asp:BoundField DataField="userid" HeaderText="Created By">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>


                        <asp:BoundField DataField="Sent_By" HeaderText="Sent By">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>

                        <asp:BoundField DataField="Reason_Name" HeaderText="Pending Action">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Send_Date" HeaderText="Received On" DataFormatString="{0:dd/MM/yyyy hh:mm tt}">
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>
                         <asp:BoundField DataField="Sent_Name" HeaderText="Send To" >
                            <ItemStyle Wrap="true" />
                        </asp:BoundField>


                    </Columns>
                    <EmptyDataRowStyle CssClass="emptyrow" />

                            <HeaderStyle CssClass="headerstyle2" />
                            <FooterStyle CssClass="footerstyle"></FooterStyle>
                            <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                            <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                        </asp:GridView>
            </div>
                        <div class="report-pagination">
                            <asp:Button ID="btnFirst" CssClass="btn btn-secondary hashoo-btn" runat="server" Text="First" CommandName="First" OnCommand="ChangePage"
                                Visible="False" />
                            <asp:Button ID="btnPrevious" CssClass="btn btn-secondary hashoo-btn" runat="server" Text="Previous" CommandName="Previous"
                                OnCommand="ChangePage" Visible="False" />
                            <asp:Button ID="btnNext" CssClass="btn btn-secondary hashoo-btn" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage"
                                Visible="False" />
                            <asp:Button ID="btnLast" CssClass="btn btn-secondary hashoo-btn" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage"
                                Visible="False" />
                            <br />
                            <br />
                            <asp:Label ID="lblPageText1" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#3495D0"> Page </asp:Label>
                            <asp:Label ID="lblCurrentPage" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                            <asp:Label ID="lblPageText2" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#3495D0"> of </asp:Label>
                            <asp:Label ID="lbltotalPages" runat="server" CssClass="label" Visible="False" BackColor="Transparent"
                                BorderColor="Transparent" ForeColor="#5c5c5c"></asp:Label>
                        </div>

        </ContentTemplate>
    </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">


        function IAmSelected(source, eventArgs) {
            document.getElementById("hdnPendingAt").value = eventArgs.get_value().toString();
        }


    </script>

</asp:Content>