<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="RFQProjectList.aspx.cs"  Inherits="RFQ_Setups_RFQProject" EnableEventValidation="false" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .rfq-project-list .project-label { display:block; font-size:16px; font-weight:700; color:#343a40; margin-bottom:10px; }
        .rfq-project-list .project-input { display:block; width:100% !important; max-width:100%; min-height:36px; box-sizing:border-box; }
        .rfq-project-list .project-actions { display:flex; align-items:center; justify-content:center; flex-wrap:wrap; gap:12px; margin-top:20px; }
        .rfq-project-list .project-card { background:#fff; border:1px solid #ddd; border-radius:6px; margin-bottom:20px; }
        .rfq-project-list .project-scroll { overflow:auto; width:100%; max-height:600px; }
        .rfq-project-list .project-scroll table { min-width:100%; }
        .rfq-project-list .project-scroll th { background:#495057 !important; color:white !important; font-size:13px; font-weight:bold; white-space:nowrap; padding:10px; }
        .rfq-project-list .project-scroll td { padding:8px; vertical-align:middle; }
        .rfq-project-list .project-pagination { text-align:center; margin-top:20px; margin-bottom:10px; }
    </style>
    <div class="hashoo-main-content hashoo-transaction rfq-project-list">
        <div class="hashoo-container">
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Project List</h4>
                <p class="hashoo-page-subtitle">Search and manage RFQ projects</p>
            </div>
            <asp:UpdatePanel ID="upError" runat="server">
                <ContentTemplate>
                    <asp:Label ID="lblError" runat="server"  CssClass="error"></asp:Label>
                </ContentTemplate>
            </asp:UpdatePanel>
            <div class="hashoo-card project-card">
                <div class="hashoo-card-body" style="padding:20px;">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="project-label">Project Title</label>
                                <asp:UpdatePanel ID="upProjectTittle" runat="server" >
                                    <ContentTemplate>
                                        <asp:TextBox ID="txtProjectTitle" runat="server" CssClass="form-control hashoo-form-control project-input"></asp:TextBox>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                    <asp:UpdatePanel ID="UpButtons" runat="server">
                        <ContentTemplate>
                            <div class="project-actions">
                                <asp:Button ID="btnSearch" AccessKey="S" runat="server" Text="View" OnClick="btnSearch_Click" CssClass="btn btn-primary hashoo-btn hashoo-btn-primary"></asp:Button>
                                <asp:Button ID="btnCreateProject" AccessKey="S" runat="server" Text="Create" OnClick="btnCreateProject_Click" CssClass="btn btn-success hashoo-btn hashoo-btn-success"></asp:Button>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
            <div class="hashoo-card project-card">
                <div class="hashoo-card-body" style="padding:20px;">
                    <asp:UpdatePanel ID="upGrid" runat="server" ChildrenAsTriggers="true">
                        <ContentTemplate>
                            <div class="project-scroll table-responsive">
                                <asp:GridView ID="gvList" SkinID="WithOutPaging" OnRowDataBound="gvList_RowDataBound" OnSelectedIndexChanged="gvList_SelectedIndexChanged"  AutoGenerateColumns="False" runat="server" EmptyDataText="No Data Found!" CssClass="hashoo-table table table-bordered table-hover mb-0">
                                    <Columns>
                     <%-- <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false">
                         <ItemTemplate>
    <%--                            <a href='<%# "RFQProject.aspx?OperationMode=Edit&ProjectID="+ Eval("Project_ID").ToString()%>'
                                    onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "Project_ID")%>);"
                                    target="_parent">View</a>--%>
                                  <%--<asp:LinkButton ID="lbView" OnCommand="lbView_Command" CommandArgument='<%# "" + DataBinder.Eval(Container.DataItem, "Project_ID").ToString() %>' 
                                                     runat="server" text='View' >
                                      </asp:LinkButton>--%>
                       <%--</ItemTemplate>--%>
                         <%--<HeaderStyle Wrap="False" />--%>
                            <%--<ItemStyle Wrap="False" />--%>
                 <%--</asp:TemplateField>--%>
                                        <asp:BoundField HeaderText="Project ID" DataField="Project_ID" />
                                        <asp:BoundField HeaderText="Project Title" DataField="Project_Title" />
                                        <asp:BoundField HeaderText="Project Description" DataField="Project_Description" />
                                        <asp:BoundField HeaderText="Active" DataField="Is_Active" />
                                        <%--<asp:BoundField HeaderText="Created By ID" DataField="Created_By_ID" />--%>
                                        <asp:BoundField HeaderText="Created By Name" DataField="Created_By_Name" />
                                        <asp:BoundField HeaderText="Created Date" DataField="Created_Date"  />
                                        <%--<asp:BoundField HeaderText="Modified By ID" DataField="Modified_By_ID" />--%>
                                        <asp:BoundField HeaderText="Modified By Name" DataField="Modified_By_Name" />
                                        <asp:BoundField HeaderText="Modified Date" DataField="Modified_Date"  />
                                    </Columns>
                                    <EmptyDataRowStyle CssClass="emptyrow" />
                                    <HeaderStyle CssClass="headerstyle2" />
                                    <FooterStyle CssClass="footerstyle"></FooterStyle>
                                    <EditRowStyle CssClass="editrowstyle"></EditRowStyle>
                                    <SelectedRowStyle CssClass="selectedrowstyle"></SelectedRowStyle>
                                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center"></PagerStyle>
                                </asp:GridView>
                            </div>
                            <div class="project-pagination">
                                <asp:Button ID="btnFirst" runat="server" Text="<<" CssClass="btn btn-secondary" CommandName="First"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnPrevious" runat="server" Text="<" CssClass="btn btn-secondary" CommandName="Previous"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnNext" runat="server" Text=">" CssClass="btn btn-secondary" CommandName="Next"
                                    OnCommand="ChangePage" Visible="False" />
                                <asp:Button ID="btnLast" runat="server" Text=">>" CssClass="btn btn-secondary" CommandName="Last"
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
        </div>
    </div>
</asp:Content>

