<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="RFQReports.aspx.cs" Inherits="RFQ_Reports_RFQ_Reports" %>
<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <style type="text/css">
        .myPanelClass {
            height: 200px !important;
        }
    </style>

    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-report .rfq-filters { display:grid; grid-template-columns:repeat(3,minmax(0,1fr)); gap:16px 24px; }
        .rfq-report .rfq-field { min-width:0; }
        .rfq-report .rfq-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:8px; }
        .rfq-report .rfq-label span { font:inherit; color:inherit; }
        .rfq-report .rfq-field input[type=text], .rfq-report .rfq-field select { width:100% !important; max-width:100%; min-height:36px; box-sizing:border-box; border:1px solid #ced4da; border-radius:4px; padding:6px 10px; }
        .rfq-report .rfq-date { display:flex; align-items:center; gap:8px; }
        .rfq-report .rfq-date input[type=text] { flex:1; min-width:0; }
        .rfq-report .rfq-date img { width:20px; height:20px; cursor:pointer; }
        .rfq-report .rfq-actions { display:flex; align-items:center; justify-content:center; gap:12px; margin-top:20px; }
        .rfq-report .rfq-scroll { overflow:auto; max-height:600px; width:100%; }
        .rfq-report .rfq-scroll table { min-width:100%; width:max-content !important; border-collapse:collapse; }
        .rfq-report .rfq-scroll th { background:#495057 !important; color:#fff !important; font-size:13px; white-space:nowrap; }
        .rfq-report .rfq-scroll td, .rfq-report .rfq-scroll th { padding:9px; border:1px solid #dee2e6; }
        .rfq-report .rfq-scroll td { white-space:nowrap; }
        .rfq-report .rfq-scroll th a { color:#fff !important; }
        .rfq-report .ajax__tab_body { min-width:0; }
        @media(max-width:991px) { .rfq-report .rfq-filters { grid-template-columns:repeat(2,minmax(0,1fr)); } }
        @media(max-width:600px) { .rfq-report .rfq-filters { grid-template-columns:minmax(0,1fr); } }
        .rfq-report .hashoo-card {background:#fff;border:1px solid #ddd;border-radius:6px;margin-bottom:20px;min-width:0;}
        .rfq-report .hashoo-card-body {padding:20px;}
        .rfq-report .rfq-pagination {text-align:center;margin:20px 0 10px;}
        .rfq-report .rfq-actions input[type=submit] {background:#007bff;color:#fff;border:0;border-radius:4px;padding:8px 24px;cursor:pointer;}
    </style>
    <div class="hashoo-main-content rfq-report">
      <div class="hashoo-container">
        <div class="hashoo-page-header">
          <h4 class="hashoo-page-title">RFQ Report</h4>
          <p class="hashoo-page-subtitle">Search and view RFQ reports</p>
        </div>
        <asp:UpdatePanel ID="upError" runat="server">
                    <ContentTemplate>
                        <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
        <div class="hashoo-card">
          <div class="hashoo-card-body">
            <div class="rfq-filters">
                <div class="rfq-field"><div class="rfq-label">View</div>
<asp:UpdatePanel ID="upRFQStatus" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlRFQStatus" runat="server">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbrstatus" runat="server" Text="RFQ Status"></asp:Label></div>
<asp:UpdatePanel ID="UpStatus" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlStatus" runat="server">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbid" runat="server" Text="RFQ ID"></asp:Label></div>
<asp:UpdatePanel ID="UpRFQID" runat="server">
                                <ContentTemplate>


                                    <asp:TextBox ID="txtRFQID" runat="server" MaxLength="50"
                                        ReadOnly="false"></asp:TextBox>


                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="Label3" runat="server" Text="Prepared By"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlpreparedby" runat="server">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="Label4" runat="server" Text="Property"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlproperty" runat="server">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="Label5" runat="server" Text="Supplier Name"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                <ContentTemplate>
                                       <asp:HiddenField ID="hdnSupplierID" ClientIDMode="Static" runat="server" />
                                    <asp:TextBox ID="txtsuppliername" runat="server" MaxLength="100"
                                        ReadOnly="false"></asp:TextBox>
                                     <asp:AutoCompleteExtender ID="acesupplier" TargetControlID="txtsuppliername" ServiceMethod="GetSupplierList"
                            CompletionListElementID="AutoCompleteMyElement" CompletionInterval="0" EnableCaching="true"
                            MinimumPrefixLength="1" FirstRowSelected="true" CompletionListHighlightedItemCssClass="CompletionListHighlightedItemCssClass"
                            CompletionListItemCssClass="CompletionListItemCssClass" CompletionListCssClass="CompletionListCssClass" OnClientItemSelected="IAmSelected"
                            CompletionSetCount="30" runat="server" UseContextKey="false">
                        </asp:AutoCompleteExtender>
                      <%--  <asp:RequiredFieldValidator ID="rfvProject" runat="server"
                            CssClass="error"  ControlToValidate="txtProject"SetFocusOnError="true" Display="Dynamic"
                            ErrorMessage="Project is required." EnableViewState="False" Enabled="False">*</asp:RequiredFieldValidator>--%>


                       
                        <div id="AutoCompleteMyElement">
                        </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbtitle" runat="server" Text="RFQ Title"></asp:Label></div>
<asp:UpdatePanel ID="UpRFQTitle" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtRFQTitle" runat="server" MaxLength="100"
                                        ReadOnly="false"></asp:TextBox>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbfrmdate" runat="server" Text="Prepared Date From"></asp:Label></div>
<%-- <asp:UpdatePanel ID="UpFromDate" runat="server">
                                <ContentTemplate>--%>


                            <div class="rfq-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                Enabled="false"></asp:TextBox>
                            <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                            <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                            </ajaxToolkit:CalendarExtender>

                            <%-- </ContentTemplate>
                            </asp:UpdatePanel>--%>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lblclosing" runat="server" Text="Closing Date From"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>


                                    <div class="rfq-date"><asp:TextBox ID="txtclosingdatefrom" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="Image1" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender1" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtclosingdatefrom" Format="dd/MM/yyyy" PopupButtonID="Image1">
                                    </ajaxToolkit:CalendarExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lblPublication" runat="server" Text="Publication Date From"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                <ContentTemplate>


                                    <div class="rfq-date"><asp:TextBox ID="txtPublicationfrom" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="Image3" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender3" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtPublicationfrom" Format="dd/MM/yyyy" PopupButtonID="Image3">
                                    </ajaxToolkit:CalendarExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="Label2" runat="server" Text="Project"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtproject" runat="server" MaxLength="100"
                                        ReadOnly="false"></asp:TextBox>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <%--<td style="width: 60px" colspan="2"></td>--%>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbtodate" runat="server" Text="Prepared Date To "></asp:Label></div>
<asp:UpdatePanel ID="UpEndDate" runat="server">
                                <ContentTemplate>

                                    <div class="rfq-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                    <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                    </ajaxToolkit:CalendarExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="Label1" runat="server" Text="Closing Date To"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                <ContentTemplate>


                                    <div class="rfq-date"><asp:TextBox ID="txtClosingto" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="Image2" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender2" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtClosingto" Format="dd/MM/yyyy" PopupButtonID="Image2">
                                    </ajaxToolkit:CalendarExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lblPublicationTo" runat="server" Text="Publication Date To"></asp:Label></div>
<asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                <ContentTemplate>


                                    <div class="rfq-date"><asp:TextBox ID="txtPublicationTo" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="Image4" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" /></div>
                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender4" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtPublicationTo" Format="dd/MM/yyyy" PopupButtonID="Image4">
                                    </ajaxToolkit:CalendarExtender>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                </div>
            </div>
            <div class="rfq-actions">
<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>
                                    <asp:Button ID="btnSearch" runat="server" Text="View" OnClick="btnSearch_Click" />
                                    <%-- <asp:Button ID="btnCreate" runat="server" Text="Create" OnClick="btnCreate_Click" />--%>
                                </ContentTemplate>
                            </asp:UpdatePanel>
<asp:ImageButton ID="btnExcel" runat="server" OnClick="btnExcel_Click" ImageUrl="~/App_Themes/Main/img/excel2.jpg"
                                Width="80px" Height="23px" Style="margin-left: 15px;" ToolTip="Excel" />
            </div>
          </div>
        </div>
        <div class="hashoo-card">
          <div class="hashoo-card-body">
<asp:UpdatePanel ID="upGrid"  runat="server"  style="margin-top: 0;" ChildrenAsTriggers="true">
        <ContentTemplate>
            <div class="rfq-scroll">
            <asp:GridView ID="gvMyRFQList" SkinID="WithOutPaging" DataKeyNames="RFQ_ID" ShowFooter="False" runat="server" OnRowDataBound="gvMyRFQList_RowDataBound" OnSelectedIndexChanged="gvMyRFQList_SelectedIndexChanged"  Style="width: 100%;" AutoGenerateColumns="False" EmptyDataText="No Data Found!">
                <Columns>


                    <asp:BoundField HeaderText="ID " ItemStyle-Wrap="true" DataField="RFQ_ID" Visible="false" />
                    <asp:BoundField HeaderText="RFQ ID" ItemStyle-Wrap="true" DataField="RFQ_Code" />
                    <asp:BoundField HeaderText="RFQ Title" ItemStyle-Wrap="true" DataField="RFQ_Title" />

                    <asp:BoundField HeaderText="Project" ItemStyle-Wrap="true" DataField="Project_Title" />
                    <asp:BoundField HeaderText="Response Status" ItemStyle-Wrap="true" DataField="ResponseStatus" />
                    <asp:BoundField HeaderText="Status" ItemStyle-Wrap="true" DataField="RFQStatus" ItemStyle-Width="6%" />
                    <asp:BoundField HeaderText="Department" ItemStyle-Wrap="true" DataField="DepartmentName" ItemStyle-Width="15%" />
                    <asp:BoundField HeaderText="Closing Date" ItemStyle-Wrap="true" DataField="Closing_Date" ItemStyle-Width="11%" />

                    <asp:BoundField HeaderText="Publication Date" ItemStyle-Wrap="true" DataField="Auto_Publication_Date" />
                    <asp:BoundField HeaderText="Supplier Access" ItemStyle-Wrap="true" DataField="Type_Of_Supplier_Access" ItemStyle-Width="20%" />

                    <asp:BoundField HeaderText="Prepared By" ItemStyle-Wrap="true" DataField="Created_By_Name" />
                    <asp:BoundField HeaderText="Prepared Date" ItemStyle-Wrap="true" DataField="Created_Date" ItemStyle-Width="11%" />
                    <asp:BoundField HeaderText="Modified By" ItemStyle-Wrap="true" DataField="Modified_By_Name" />
                    <asp:BoundField HeaderText="Modified Date" ItemStyle-Wrap="true" DataField="Modified_Date" ItemStyle-Width="20%" />

                    <asp:BoundField HeaderText="Active" ItemStyle-Wrap="true" DataField="Active" />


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
                <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First" OnCommand="ChangePage"
                    Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous"
                    OnCommand="ChangePage" Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" OnCommand="ChangePage"
                    Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" OnCommand="ChangePage"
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
        function IAmSelectedEmployeeID(source, eventArgs) {
            var Result = eventArgs.get_value().toString().split('|');
            document.getElementById("hdnPreparedByID").value = Result[0].toString();

        }
        function IAmSelected(source, eventArgs) {
            document.getElementById("hdnSupplierID").value = eventArgs.get_value().toString();
        }

    </script>

</asp:Content>

