<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="RFQComparisonReport.aspx.cs" Inherits="RFQ_Reports_RFQComparisonReport" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <style type="text/css">
        .myPanelClass {
            height: 200px !important;
        }
    </style>

    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-comparison .rfq-filters { display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); gap:16px 24px; }
        .rfq-comparison .rfq-field { min-width:0; }
        .rfq-comparison .rfq-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:8px; }
        .rfq-comparison .rfq-label span { font:inherit; color:inherit; }
        .rfq-comparison .rfq-field input[type=text], .rfq-comparison .rfq-field select { width:100% !important; max-width:100%; min-height:36px; box-sizing:border-box; border:1px solid #ced4da; border-radius:4px; padding:6px 10px; }
        .rfq-comparison .rfq-date { display:flex; align-items:center; gap:8px; }
        .rfq-comparison .rfq-date input[type=text] { flex:1; min-width:0; }
        .rfq-comparison .rfq-date img { width:20px; height:20px; cursor:pointer; }
        .rfq-comparison .rfq-actions { display:flex; align-items:center; justify-content:center; gap:12px; margin-top:20px; }
        .rfq-comparison .rfq-scroll { overflow:auto; max-height:600px; width:100%; }
        .rfq-comparison .rfq-scroll table { min-width:100%; width:max-content !important; border-collapse:collapse; }
        .rfq-comparison .rfq-scroll th { background:#495057 !important; color:#fff !important; font-size:13px; white-space:nowrap; }
        .rfq-comparison .rfq-scroll td, .rfq-comparison .rfq-scroll th { padding:9px; border:1px solid #dee2e6; }
        .rfq-comparison .rfq-scroll td { white-space:nowrap; }
        .rfq-comparison .rfq-scroll th a { color:#fff !important; }
        .rfq-comparison .ajax__tab_body { min-width:0; }
        @media(max-width:991px) { .rfq-comparison .rfq-filters { grid-template-columns:repeat(2,minmax(0,1fr)); } }
        @media(max-width:600px) { .rfq-comparison .rfq-filters { grid-template-columns:minmax(0,1fr); } }
        .rfq-comparison .hashoo-card {background:#fff;border:1px solid #ddd;border-radius:6px;margin-bottom:20px;min-width:0;}
        .rfq-comparison .hashoo-card-body {padding:20px;}
        .rfq-comparison .rfq-pagination {text-align:center;margin:20px 0 10px;}
        .rfq-comparison .rfq-actions input[type=submit] {background:#007bff;color:#fff;border:0;border-radius:4px;padding:8px 24px;cursor:pointer;}
        .rfq-comparison .hashoo-page-title {font-size:28px;color:#343a40;font-weight:700;}
        .rfq-comparison .rfq-card-heading {background:#007bff;color:#fff;padding:12px 20px;border-radius:5px 5px 0 0;font-size:18px;font-weight:700;margin:0;}
        .rfq-comparison .rfq-scroll table {min-width:1800px;}
    </style>
    <div class="hashoo-main-content rfq-comparison">
      <div class="hashoo-container">
        <div class="hashoo-page-header">
          <h4 class="hashoo-page-title">RFQ Comparison Report</h4>
          <p class="hashoo-page-subtitle">Search and review RFQ comparison and approval details.</p>
        </div>
        <asp:UpdatePanel ID="upError" runat="server">
                    <ContentTemplate>
                        <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
        <div class="hashoo-card">
          <h2 class="rfq-card-heading">Filter Criteria</h2>
          <div class="hashoo-card-body">
            <div class="rfq-filters">
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbid" runat="server" Text="RFQ ID:"></asp:Label></div>

                            <asp:UpdatePanel ID="UpRFQID" runat="server">
                                <ContentTemplate>


                                    <asp:TextBox ID="txtRFQID" runat="server" MaxLength="50"
                                        ReadOnly="false"></asp:TextBox>


                                </ContentTemplate>
                            </asp:UpdatePanel>
                        
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbtitle" runat="server" Text="RFQ Title:"></asp:Label></div>

                            <asp:UpdatePanel ID="UpRFQTitle" runat="server">
                                <ContentTemplate>
                                    <asp:TextBox ID="txtRFQTitle" runat="server" MaxLength="100"
                                        ReadOnly="false"></asp:TextBox>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbfrmdate" runat="server" Text="Prepared Date From:"></asp:Label></div>

                            <%-- <asp:UpdatePanel ID="UpFromDate" runat="server">
                                <ContentTemplate>--%>


                            <div class="rfq-date"><asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                Enabled="false"></asp:TextBox>
                            <asp:Image ID="FromDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                            <ajaxToolkit:CalendarExtender ID="FromDateCalender" CssClass="MyCalendar" runat="server"
                                TargetControlID="txtFromDate" Format="dd/MM/yyyy" PopupButtonID="FromDateImage">
                            </ajaxToolkit:CalendarExtender></div>

                            <%-- </ContentTemplate>
                            </asp:UpdatePanel>--%>
                        
                </div>
                <div class="rfq-field"><div class="rfq-label"><asp:Label ID="lbtodate" runat="server" Text="Prepared Date To :"></asp:Label></div>

                            <asp:UpdatePanel ID="UpEndDate" runat="server">
                                <ContentTemplate>

                                    <div class="rfq-date"><asp:TextBox ID="txtToDate" runat="server" MaxLength="10" SkinID="small-textbox"
                                        Enabled="false"></asp:TextBox>
                                    <asp:Image ID="ToDateImage" runat="server" ImageUrl="~/App_Themes/Main/img/Calender.png" />
                                    <ajaxToolkit:CalendarExtender ID="ToDateCalender" CssClass="MyCalendar" runat="server"
                                        TargetControlID="txtToDate" Format="dd/MM/yyyy" PopupButtonID="ToDateImage">
                                    </ajaxToolkit:CalendarExtender></div>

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
            <asp:GridView ID="gvMyRFQListComparison" SkinID="WithOutPaging" ShowFooter="False" runat="server"    Style="width: 100%; overflow-x:scroll;" AutoGenerateColumns="False" EmptyDataText="No Data Found!">
                <Columns>


                    <asp:BoundField HeaderText="RFQ ID" ItemStyle-Wrap="true" DataField="RFQ_Code"  />
                    <asp:BoundField HeaderText="Project" ItemStyle-Wrap="true" DataField="Project_Title" />
                    <asp:BoundField HeaderText="RFQ Title" ItemStyle-Wrap="true" DataField="RFQ_Title" />

                    <asp:BoundField HeaderText="Description" ItemStyle-Wrap="true" DataField="RFQ_Description" />
                    <asp:BoundField HeaderText="Prepare Date" ItemStyle-Wrap="true" DataField="Created_Date" />
                    <asp:BoundField HeaderText="Publish Date" ItemStyle-Wrap="true" DataField="Publishdate"/>
                    <asp:BoundField HeaderText="Last Bid Submission Date" ItemStyle-Wrap="true" DataField="Last Bid Submission Date" />
                      <asp:BoundField HeaderText="Closing Date" ItemStyle-Wrap="true" DataField="Closing_Date" />
                    <asp:BoundField HeaderText="Evaluation Start Date" ItemStyle-Wrap="true" DataField="Evaluation Start Date"  />
                         
                    <asp:BoundField HeaderText="CS Submission Date" ItemStyle-Wrap="true" DataField="CS Submission Date" />
                    <asp:BoundField HeaderText="CS 1st Approval By" ItemStyle-Wrap="true" DataField="Approval1_By_ID" />
                     <asp:BoundField HeaderText="CS 1st Approval Date" ItemStyle-Wrap="true" DataField="Approval1_Date"  />
                    <asp:BoundField HeaderText="CS 2nd Approval By" ItemStyle-Wrap="true" DataField="Approval2_By_ID" />
                        <asp:BoundField HeaderText="CS 2nd Approval Date" ItemStyle-Wrap="true" DataField="Approval2_Date" />
                    <asp:BoundField HeaderText="CS 3rd Approval By" ItemStyle-Wrap="true" DataField="Approval3_By_ID" />
                       <asp:BoundField HeaderText="CS 3rd Approval Date" ItemStyle-Wrap="true" DataField="Approval3_Date"  />
           
                      <asp:BoundField HeaderText="Award Date" ItemStyle-Wrap="true" DataField="Award Date"  />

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
                <asp:Button ID="btnFirst" runat="server" Text="First" CommandName="First"
                    Visible="False" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CommandName="Previous"
                    Visible="False" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CommandName="Next" 
                    Visible="False" />
                <asp:Button ID="btnLast" runat="server" Text="Last" CommandName="Last" 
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