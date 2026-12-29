<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" EnableViewStateMac="true" CodeFile="MasterCatalogueList.aspx.cs" Inherits="MasterCatalogueList" %>

<asp:Content ID="Content4" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">

    <!-- Main Content Container with Sidebar Offset -->
    <div class="hashoo-main-content hashoo-transaction">
        <div class="hashoo-container">

            <!-- Page Header -->
            <div class="hashoo-page-header">
                <h4 class="hashoo-page-title">Master Catalogue List</h4>
                <p class="hashoo-page-subtitle">Search and manage master catalogues</p>
            </div>

            <asp:UpdatePanel ID="updtMrrList" runat="server">
                <ContentTemplate>

                    <!-- Search Filters Card -->
                    <div class="row mb-3">
                        <div class="col-lg-11 col-xl-10 mx-auto">
                            <div class="hashoo-card">
                                <div class="hashoo-card-body">

                                    <!-- Error / Message (same control as original) -->
                                    <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                        <ContentTemplate>
                                            <asp:Label ID="lblerror" runat="server" CssClass="error"
                                                Style="color: Red; font-weight: 600;"></asp:Label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>

                                    <!-- Search Filters Row -->
                                    <div id="dvBPO" runat="server">
                                        <div class="row mb-4">
                                            <div class="col-md-4">
                                                <asp:Label ID="lblStatus" runat="server" Text="Status" CssClass="form-label fw-bold text-dark"
                                                    Style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;"></asp:Label>
                                                <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" Visible="true" CssClass="hashoo-form-control" EnableTheming="false" Style="width: 90%; display: block;">
                                                    <asp:ListItem Text="Pending Your Action" Value="1" Selected="true"></asp:ListItem>
                                                    <asp:ListItem Text="Pending Next Level Action" Value="2"></asp:ListItem>
                                                    <asp:ListItem Text="Delivered/Completed" Value="3"></asp:ListItem>
                                                    <asp:ListItem Text="Cancelled" Value="4"></asp:ListItem>
                                                    <asp:ListItem Text="Vendor Pending" Value="5"></asp:ListItem>
                                                    <asp:ListItem Text="Vendor Resolved" Value="6"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-4">
                                                <asp:Label ID="lblSupplier" runat="server" Text="Supplier Name" CssClass="form-label fw-bold text-dark"
                                                    Style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;"></asp:Label>
                                                <asp:TextBox ID="txtSupplier" runat="server" CssClass="hashoo-form-control" placeholder="Enter supplier name" Style="width: 90%; display: block;"></asp:TextBox>
                                            </div>
                                            <div class="col-md-4">
                                                <asp:Label ID="lblBPOListID" runat="server" Text="Master Catalogue ID" CssClass="form-label fw-bold text-dark"
                                                    Style="margin-bottom: 10px; font-size: 16px; color: #212529 !important; font-weight: 600 !important; display: block;"></asp:Label>
                                                <asp:TextBox ID="txtBPOID" runat="server" CssClass="hashoo-form-control" placeholder="Enter catalogue ID" Style="width: 90%; display: block;"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Action Buttons -->
                                    <div class="row mb-3">
                                        <div class="col-12 d-flex justify-content-center align-items-center" style="gap: 14px; text-align: center; width: 100%;">
                                            <asp:Button ID="btnView" runat="server" Text="View" OnClick="btnView_Click" CssClass="hashoo-btn hashoo-btn-primary"
                                                Style="background: linear-gradient(135deg, #0a84ff 0%, #0050b3 100%) !important; color: #ffffff !important; border: none !important; border-radius: 50px !important; min-width: 94px; height: 34px; padding: 0 26px !important; font-size: 14px !important; font-weight: 700 !important; cursor: pointer; box-shadow: 0 3px 8px rgba(0,80,179,0.30) !important; margin: 0 !important; -webkit-appearance: none; appearance: none;" />
                                            <asp:Button ID="btnCreate" runat="server" Text="New" OnClick="btnCreate_Click" CssClass="hashoo-btn hashoo-btn-primary"
                                                Style="background: linear-gradient(135deg, #0a84ff 0%, #0050b3 100%) !important; color: #ffffff !important; border: none !important; border-radius: 50px !important; min-width: 94px; height: 34px; padding: 0 26px !important; font-size: 14px !important; font-weight: 700 !important; cursor: pointer; box-shadow: 0 3px 8px rgba(0,80,179,0.30) !important; margin: 0 !important; -webkit-appearance: none; appearance: none;" />
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>

            <asp:ImageButton runat="server" ID="ibtnExport" Visible="false" ToolTip="Export to Excel"
                ImageUrl="../../Images/excel-logo.jpg" Height="26px" Width="26px" Style="position: relative; left: 15px; margin-top: 5px" AccessKey="E" />

            <!-- Results Grid Card -->
            <div class="row mb-3">
                <div class="col-lg-11 col-xl-10 mx-auto">
                    <div class="hashoo-card">
                        <div class="hashoo-card-body">
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>

                                    <div class="hashoo-table-wrapper" style="width: 100%; overflow-x: auto; max-height: 600px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 4px;">
                                        <asp:GridView ID="gvBPOList" runat="server" EmptyDataText="No Data Found." SkinID="WithOutPaging" AutoGenerateColumns="false" ShowFooter="false" Width="150%"
                                            CssClass="hashoo-table table table-bordered table-hover mb-0" Style="white-space: nowrap; min-width: 100%; color: #000000 !important; font-size: 14px;">
                                            <HeaderStyle CssClass="table-primary" BackColor="#495057" ForeColor="White" Font-Size="13px" Font-Bold="true" />
                                            <EmptyDataRowStyle CssClass="text-center text-muted p-4" />
                                            <RowStyle CssClass="table-row" />
                                            <AlternatingRowStyle CssClass="table-alt-row" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No.">
                                                    <ItemTemplate>
                                                        <%#((Convert.ToInt32(ViewState["currentPageNumber"]) - 1) * 20) + (Container.DataItemIndex + 1)%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-Wrap="false" ItemStyle-Wrap="false" HeaderText="Master Catalogue ID">
                                                    <ItemTemplate>
                                                        <a href='<%# "CreateMasterCatalogue.aspx?OperationMode=Edit&BPOID=" + DataBinder.Eval(Container.DataItem, "BPO_ID") + "&SentTo=" + DataBinder.Eval(Container.DataItem, "Sent_To_UserName")%>'
                                                            onclick="javascript:GetItem(this,<%# DataBinder.Eval(Container.DataItem, "BPO_ID")%>);"
                                                            target="_parent"><%# DataBinder.Eval(Container.DataItem, "Transaction_ID")%></a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Branch_Name" HeaderText="Property" />
                                                <asp:BoundField DataField="Supplier_Name" HeaderText="Supplier" />
                                                <asp:BoundField DataField="Is_Distributor_Allowed" HeaderText="Distributor Allowed" />
                                                <asp:BoundField DataField="Over_Group" HeaderText="Over Group Category" />
                                                <asp:BoundField DataField="BPO_One_Time" HeaderText="One Time" />
                                                <asp:BoundField DataField="Parent_BPO_Ref" HeaderText="Parent Ref No." />
                                                <asp:BoundField DataField="Is_Date_Revision" HeaderText="Date Revision" />
                                                <asp:BoundField DataField="Subject" HeaderText="Subject" />
                                                <asp:BoundField DataField="Prepared_By" HeaderText="Prepared By" />
                                                <asp:BoundField DataField="Prepared_Date" HeaderText="Prepared Date" DataFormatString="{0:dd/MM/yyyy}" />
                                                <asp:BoundField DataField="Sent_To" HeaderText="Last Sent To" />
                                                <asp:BoundField DataField="Pending Action" HeaderText="Pending Action" />
                                                <asp:BoundField DataField="Supplier_Acceptance_Date" HeaderText="Supplier Acceptance Date" DataFormatString="{0:dd/MM/yyyy}" />
                                                <asp:BoundField DataField="Status_Name" HeaderText="Status" />
                                            </Columns>
                                        </asp:GridView>
                                    </div>

                                    <!-- Pagination -->
                                    <div class="d-flex justify-content-center mt-4 gap-2" style="margin-bottom: 20px;">
                                        <asp:Button ID="btnFirst" runat="server" Text="First" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="First" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Previous" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Next" OnCommand="ChangePage" Visible="False" />
                                        <asp:Button ID="btnLast" runat="server" Text="Last" CssClass="hashoo-btn hashoo-btn-secondary"
                                            CommandName="Last" OnCommand="ChangePage" Visible="False" />
                                        <span class="ms-3 d-flex align-items-center text-dark fw-medium" style="font-size: 16px;">
                                            <asp:Label ID="lblPageText1" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> Page </asp:Label>
                                            <asp:Label ID="lblCurrentPage" runat="server" CssClass="mx-1 text-primary" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                                            <asp:Label ID="lblPageText2" runat="server" Visible="False" BackColor="Transparent" BorderColor="Transparent"> of </asp:Label>
                                            <asp:Label ID="lbltotalPages" runat="server" CssClass="mx-1 text-primary" Visible="False" BackColor="Transparent" BorderColor="Transparent"></asp:Label>
                                        </span>
                                    </div>

                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="head">
    <!-- Include Centralized CSS -->
    <link href="../../Assets/css/hashoo-forms-standard.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        /* Error label: hidden (no stray dot) when empty, shown as a block when it has a message */
        span.error:empty {
            display: none !important;
        }

        span.error:not(:empty) {
            display: block;
            margin-bottom: 10px;
        }

        /* View / New pill buttons (forced so theme button styles can't override them) */
        input[type="submit"].hashoo-btn.hashoo-btn-primary {
            background: linear-gradient(135deg, #0a84ff 0%, #0050b3 100%) !important;
            color: #ffffff !important;
            border: none !important;
            border-radius: 50px !important;
            min-width: 94px;
            height: 34px;
            padding: 0 26px !important;
            font-size: 14px !important;
            font-weight: 700 !important;
            font-family: inherit;
            cursor: pointer;
            box-shadow: 0 3px 8px rgba(0, 80, 179, 0.30) !important;
            transition: transform .15s ease, box-shadow .15s ease;
        }

        input[type="submit"].hashoo-btn.hashoo-btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 5px 12px rgba(0, 80, 179, 0.40) !important;
        }

        input[type="submit"].hashoo-btn.hashoo-btn-primary:active {
            transform: translateY(0);
        }

        .newStyle1 {
            clip: rect(auto, auto, auto, 144px);
        }
    </style>
</asp:Content>
