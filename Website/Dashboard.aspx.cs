using Modules.Common;
using Security.SecurityBOL;
using SecurityCS.BAL;
using System;
using System.Diagnostics;
using System.Globalization;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Procurement.ProcurementBOL;

public partial class Dashboard : System.Web.UI.Page
{
    private DashboardBO DBBO;
    private Result pendingPRResult;
    private bool emitServerTiming;
    private Stopwatch dashboardLifecycleTimer;

    protected override void OnInit(EventArgs e)
    {
        dashboardLifecycleTimer = Stopwatch.StartNew();
        base.OnInit(e);
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        DBBO = new DashboardBO();
        emitServerTiming = User.Identity.IsAuthenticated && string.Equals(Request.QueryString["perftrace"], "1", StringComparison.Ordinal);
        if (!IsPostBack)
        {
            LoadSpendData();
            LoadTransactions();
            LoadRecentActivity("PendingPR");
        }
    }

    private void LoadSpendData()
    {
        Result rst1 = MeasureDashboardQuery("dashboard-spend", () => this.DBBO.DashBoardSpendCount(User.Identity.Name));
        if ((bool)rst1.IsSuccessful && rst1.ResultSet.Tables.Count > 4)
        {
            DataRow dr = rst1.ResultSet.Tables[0].Rows.Count > 0 ? rst1.ResultSet.Tables[0].Rows[0] : null;
            DataRow dr1 = rst1.ResultSet.Tables[1].Rows.Count > 0 ? rst1.ResultSet.Tables[1].Rows[0] : null;
            DataRow dr2 = rst1.ResultSet.Tables[2].Rows.Count > 0 ? rst1.ResultSet.Tables[2].Rows[0] : null;
            DataRow dr3 = rst1.ResultSet.Tables[3].Rows.Count > 0 ? rst1.ResultSet.Tables[3].Rows[0] : null;
            DataRow dr4 = rst1.ResultSet.Tables[4].Rows.Count > 0 ? rst1.ResultSet.Tables[4].Rows[0] : null;

            if (dr != null) litAnnualSpend.Text = FormatSpend(dr["AnnualSpend"]);
            if (dr1 != null) litCatalogueSpend.Text = FormatSpend(dr1["IsCatalogueSpend"]);
            if (dr2 != null) litNonCatalogueSpend.Text = FormatSpend(dr2["nonCatalogueSpend"]);
            if (dr3 != null) litOpexSpend.Text = FormatSpend(dr3["OpexSpend"]);
            if (dr4 != null) litCapexSpend.Text = FormatSpend(dr4["CapexSpend"]);
            DataRow dr5 = rst1.ResultSet.Tables[11].Rows[0];
            DataRow dr6 = rst1.ResultSet.Tables[12].Rows[0];
            // Approver summary counts from Tables[0]
            if (dr5 != null)
            {
                litAwaitingApproval.Text = dr5.Table.Columns.Contains("AwaitingApproval") && dr5["AwaitingApproval"] != DBNull.Value ? dr5["AwaitingApproval"].ToString() : "0";
                litRejectedPR.Text = dr6.Table.Columns.Contains("RejectedPR") && dr6["RejectedPR"] != DBNull.Value ? dr6["RejectedPR"].ToString() : "0";
            }

            // Load Yearly Approval Trend — find table containing ApprovalTrendCount
            DataTable dtTrend = null;
            for (int i = 0; i < rst1.ResultSet.Tables.Count; i++)
            {
                if (rst1.ResultSet.Tables[i].Columns.Contains("ApprovalTrendCount"))
                {
                    dtTrend = rst1.ResultSet.Tables[i];
                    break;
                }
            }

            if (dtTrend != null && dtTrend.Rows.Count > 0)
            {
                var values = new System.Text.StringBuilder("[");
                for (int r = 0; r < dtTrend.Rows.Count; r++)
                {
                    if (r > 0) values.Append(",");
                    object v = dtTrend.Rows[r]["ApprovalTrendCount"];
                    values.Append(v == null || v == DBNull.Value ? "0" : v.ToString());
                }
                values.Append("]");
                hfApprovalTrend.Value = values.ToString();
            }
            else
            {
                hfApprovalTrend.Value = "[0,0,0,0,0,0,0,0,0,0,0,0]";
            }
        }
    }

    private void LoadTransactions()
    {
        Result rst5 = MeasureDashboardQuery("pending-count", () => this.DBBO.Get_AMR_List_PENDING_COUNT(User.Identity.Name, Convert.ToInt32(AppUtility.SelectedCompanyID)));
        if (rst5 != null && (bool)rst5.IsSuccessful && rst5.ResultSet.Tables.Count > 1
            && rst5.ResultSet.Tables[1] != null && rst5.ResultSet.Tables[1].Rows.Count > 0)
        {
            rptApproverTransactions.DataSource = rst5.ResultSet.Tables[1];
            rptApproverTransactions.DataBind();
        }
        else
        {
            rptApproverTransactions.DataSource = null;
            rptApproverTransactions.DataBind();
        }

        LoadPendingApprovals();
    }

    private void LoadPendingApprovals()
    {
        Result rst = GetPendingPRResult();

        DataTable dtPending = new DataTable();
        dtPending.Columns.Add("AMRID");
        dtPending.Columns.Add("TransactionID");
        dtPending.Columns.Add("PRType");
        dtPending.Columns.Add("PreparedBy");
        dtPending.Columns.Add("ReceivedOn");

        if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
        {
            foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
            {
                dtPending.Rows.Add(
                    SafeVal(dr, "Administrative_Material_Requisition_ID"),
                    SafeVal(dr, "Transaction_ID"),
                    SafeVal(dr, "AMR_Type_Name"),
                    SafeVal(dr, "PreparedBy"),
                    dr.Table.Columns.Contains("Send_Date") && dr["Send_Date"] != DBNull.Value
                        ? Convert.ToDateTime(dr["Send_Date"]).ToString("yyyy-MM-dd")
                        : string.Empty
                );
            }
        }

        litPendingCount.Text = dtPending.Rows.Count.ToString();
        rptPendingApprovals.DataSource = dtPending.Rows.Count > 0 ? (object)dtPending : null;
        rptPendingApprovals.DataBind();
    }

    private Result GetPendingPRResult()
    {
        if (pendingPRResult == null)
        {
            pendingPRResult = MeasureDashboardQuery("pending-pr-list", () => this.DBBO.Get_AMR_PENDING_List(0, 7, "Pending Your Action", User.Identity.Name));
        }

        return pendingPRResult;
    }

    private Result MeasureDashboardQuery(string metricName, Func<Result> query)
    {
        var timer = Stopwatch.StartNew();
        try
        {
            return query();
        }
        finally
        {
            timer.Stop();
            AppendServerTiming(metricName, timer.Elapsed.TotalMilliseconds);
        }
    }

    private void AppendServerTiming(string metricName, double elapsedMilliseconds)
    {
        if (emitServerTiming)
        {
            Response.AppendHeader("Server-Timing", metricName + ";dur=" + elapsedMilliseconds.ToString("0.0", CultureInfo.InvariantCulture));
        }
    }

    protected override void OnPreRenderComplete(EventArgs e)
    {
        base.OnPreRenderComplete(e);
        if (dashboardLifecycleTimer != null)
        {
            dashboardLifecycleTimer.Stop();
            AppendServerTiming("dashboard-lifecycle", dashboardLifecycleTimer.Elapsed.TotalMilliseconds);
        }
    }

    protected override void Render(System.Web.UI.HtmlTextWriter writer)
    {
        var renderTimer = Stopwatch.StartNew();
        base.Render(writer);
        renderTimer.Stop();
        AppendServerTiming("dashboard-render", renderTimer.Elapsed.TotalMilliseconds);
    }

    private string SafeVal(DataRow dr, string col)
    {
        return dr.Table.Columns.Contains(col) && dr[col] != DBNull.Value ? dr[col].ToString() : string.Empty;
    }

    protected string GetTxnUrl(object txnNameObj, string actionType)
    {
        string txnName = txnNameObj == null ? string.Empty : txnNameObj.ToString().ToLower();
        if (txnName.Contains("purchase request") || txnName.Contains("pr") || txnName.Contains("material request"))
        {
            return actionType == "nextlevel"
                ? "~/Procurement/Transaction/AdministrativeMaterialRequestList.aspx?Status=NextLevelAction"
                : "~/Procurement/Transaction/AdministrativeMaterialRequestList.aspx";
        }
        if (txnName.Contains("purchase order") || txnName == "po")
        {
            return actionType == "nextlevel"
                ? "~/Procurement/Transaction/PurchaseOrderList.aspx?Status=NextLevelAction"
                : "~/Procurement/Transaction/PurchaseOrderList.aspx";
        }
        if (txnName.Contains("gate pass") || txnName == "GP")
        {
            return actionType == "nextlevel"
                ? "~/Inventory/Transactions/GatePassList.aspx?Status=NextLevelAction"
                : "~/Inventory/Transactions/GatePassList.aspx";
        }
        if (txnName.Contains("receipt note") || txnName == "RN")
        {
            return actionType == "nextlevel"
                ? "~/Inventory/Transactions/ReceiptList.aspx?Status=NextLevelAction"
                : "~/Inventory/Transactions/ReceiptList.aspx";
        }
        if (txnName.Contains("Issue Request") || txnName == "IR")
        {
            return actionType == "nextlevel"
                ? "~/Inventory/Transactions/mrrList.aspx?Status=NextLevelAction"
                : "~/Inventory/Transactions/mrrList.aspx";
        }
        if (txnName.Contains("Issue Note") || txnName == "IN")
        {
            return actionType == "nextlevel"
                ? "~/Inventory/Transactions/IssueList.aspx?Status=NextLevelAction"
                : "~/Inventory/Transactions/IssueList.aspx";
        }


        return "#";
    }

    protected void ddlRecentTypeFilter_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadRecentActivity(ddlRecentTypeFilter.SelectedValue);
    }

    private void LoadRecentActivity(string filterType)
    {
        // Toggle panels
        pnlPendingPR.Visible = (filterType == "PendingPR");
        pnlMyPR.Visible = (filterType == "MyPR");
        pnlHistory.Visible = (filterType == "HistoryPR" || filterType == "HistoryPO");
        pnlStandardActivity.Visible = (filterType != "PendingPR" && filterType != "MyPR"
                                        && filterType != "HistoryPR" && filterType != "HistoryPO");

        if (filterType == "PendingPR")
        {
            DataTable dtPR = new DataTable();
            dtPR.Columns.Add("AMRID");
            dtPR.Columns.Add("TransactionID");
            dtPR.Columns.Add("PRType");
            dtPR.Columns.Add("PreparedBy");
            dtPR.Columns.Add("Department");
            dtPR.Columns.Add("Subject");
            dtPR.Columns.Add("SentBy");
            dtPR.Columns.Add("TotalPrice");
            dtPR.Columns.Add("PendingAction");
            dtPR.Columns.Add("ReceivedOn");

            Result rst = GetPendingPRResult();
            if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
                {
                    dtPR.Rows.Add(
                        SafeVal(dr, "Administrative_Material_Requisition_ID"),
                        SafeVal(dr, "Transaction_ID"),
                        SafeVal(dr, "AMR_Type_Name"),
                        SafeVal(dr, "PreparedBy"),
                        SafeVal(dr, "RequiredForDepartment"),
                        SafeVal(dr, "Comment"),
                        SafeVal(dr, "Sent_By"),
                        SafeVal(dr, "Amount"),
                        SafeVal(dr, "Reason_Name"),
                        dr.Table.Columns.Contains("Send_Date") && dr["Send_Date"] != DBNull.Value
                            ? Convert.ToDateTime(dr["Send_Date"]).ToString("dd/MM/yyyy hh:mm tt")
                            : string.Empty
                    );
                }
            }
            rptPendingPR.DataSource = dtPR.Rows.Count > 0 ? (object)dtPR : null;
            rptPendingPR.DataBind();
            return;
        }

        if (filterType == "MyPR")
        {
            DataTable dtMyPR = new DataTable();
            dtMyPR.Columns.Add("TransactionID");
            dtMyPR.Columns.Add("PRType");
            dtMyPR.Columns.Add("PreparedBy");
            dtMyPR.Columns.Add("Department");
            dtMyPR.Columns.Add("Subject");
            dtMyPR.Columns.Add("PendingAt");
            dtMyPR.Columns.Add("PendingAction");
            dtMyPR.Columns.Add("SentOn");

            Result rst = this.DBBO.Get_AMR_GENERATED_List(0, 7, "Pending Next Level Action", User.Identity.Name);
            if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
                {
                    dtMyPR.Rows.Add(
                        SafeVal(dr, "Transaction_ID"),
                        SafeVal(dr, "AMR_Type_Name"),
                        SafeVal(dr, "Employee_Name"),
                        SafeVal(dr, "RequiredForDepartment"),
                        SafeVal(dr, "Comment"),
                        SafeVal(dr, "Sent_To"),
                        SafeVal(dr, "Reason_Name"),
                        dr.Table.Columns.Contains("Send_Date") && dr["Send_Date"] != DBNull.Value
                            ? Convert.ToDateTime(dr["Send_Date"]).ToString("dd/MM/yyyy hh:mm tt")
                            : string.Empty
                    );
                }
            }
            rptMyPR.DataSource = dtMyPR.Rows.Count > 0 ? (object)dtMyPR : null;
            rptMyPR.DataBind();
            return;
        }

        if (filterType == "HistoryPR" || filterType == "HistoryPO")
        {
            DataTable dtHist = new DataTable();
            dtHist.Columns.Add("TransactionID");
            dtHist.Columns.Add("Property");
            dtHist.Columns.Add("Department");
            dtHist.Columns.Add("TotalPrice");
            dtHist.Columns.Add("ApprovalStatus");
            dtHist.Columns.Add("ApprovalDate");

            Result rst = this.DBBO.Get_AMR_List_MY_APPROVAL_DISAPPROVAL(User.Identity.Name);
            if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
                {
                    dtHist.Rows.Add(
                        SafeVal(dr, "Transaction_ID"),
                        SafeVal(dr, "Branch_Name"),
                        SafeVal(dr, "Request_For_Department"),
                        SafeVal(dr, "Amount"),
                        SafeVal(dr, "Status_ID"),
                        dr.Table.Columns.Contains("Approval_Date") && dr["Approval_Date"] != DBNull.Value
                            ? Convert.ToDateTime(dr["Approval_Date"]).ToString("dd/MM/yyyy hh:mm tt")
                            : string.Empty
                    );
                }
            }
            rptHistory.DataSource = dtHist.Rows.Count > 0 ? (object)dtHist : null;
            rptHistory.DataBind();
            return;
        }

        // Standard 4-column view for PendingRec / PendingIR
        DataTable result = new DataTable();
        result.Columns.Add("Date");
        result.Columns.Add("TransactionID");
        result.Columns.Add("Status");
        result.Columns.Add("Amount");

        if (filterType == "PendingRec")
        {
            litColDate.Text = "Date Sent";
            litColRef.Text = "Transaction Ref";
            litColStatus.Text = "Reason";
            litColAmount.Text = "Amount";
            Result rst = this.DBBO.Get_PO_List_MY_RECEIPT(User.Identity.Name);
            if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
                foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
                    result.Rows.Add(dr["Send_Date"], dr["Transaction_ID"], dr["Reason_Name"], dr["Amount"]);
        }
        else if (filterType == "PendingIR")
        {
            litColDate.Text = "Date Sent";
            litColRef.Text = "Transaction Ref";
            litColStatus.Text = "Reason";
            litColAmount.Text = "Amount";
            Result rst = this.DBBO.Get_List_MY_ISSUE(User.Identity.Name);
            if ((bool)rst.IsSuccessful && rst.ResultSet.Tables[0] != null && rst.ResultSet.Tables[0].Rows.Count > 0)
                foreach (DataRow dr in rst.ResultSet.Tables[0].Rows)
                    result.Rows.Add(dr["Send_Date"], dr["Transaction_ID"], dr["Reason_Name"], dr["Amount"]);
        }

        rptRecentActivity.DataSource = result.Rows.Count > 0 ? (object)result : null;
        rptRecentActivity.DataBind();
    }

    private string ColVal(DataRow dr, string col)
    {
        return dr.Table.Columns.Contains(col) && dr[col] != DBNull.Value ? dr[col].ToString() : "0";
    }

    private string FormatSpend(object value)
    {
        if (value == null || value == DBNull.Value) return "-";
        decimal amount;
        if (!decimal.TryParse(value.ToString(), out amount)) return value.ToString();
        if (Math.Abs(amount) >= 1000000000m) return string.Format("{0:0.##}B", amount / 1000000000m);
        if (Math.Abs(amount) >= 1000000m) return string.Format("{0:0.##}M", amount / 1000000m);
        if (Math.Abs(amount) >= 1000m) return string.Format("{0:0.##}K", amount / 1000m);
        return string.Format("{0:N0}", amount);
    }
}