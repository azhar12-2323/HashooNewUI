using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Procurement_Lib.BAL;
using Modules.Common;

public partial class Users_SetupTransactionModification : System.Web.UI.Page
{
    #region "Declarations"
    public SetupTransactionModificationBAL STMBAL;
    private int FormID = 426;
    private int pageSize;
    #endregion

    #region "Procedures"
    private int CalculateTotalPages(double totalrows)
    {
        return Convert.ToInt32(Math.Ceiling(totalrows / pageSize));
    }

    private void setPages()
    {
        lbltotalPages.Text = "";
        lblCurrentPage.Text = "";
        try
        {
            lbltotalPages.Text = CalculateTotalPages(Convert.ToDouble(ViewState["TotalRows"])).ToString();
            lblCurrentPage.Text = (ViewState["currentPageNumber"] == null ? "0" : ViewState["currentPageNumber"].ToString());

            if (Int32.Parse(lblCurrentPage.Text) == 0 | Int32.Parse(lbltotalPages.Text) == 0)
            {
                this.btnPrevious.Enabled = false;
                this.btnFirst.Enabled = false;
                this.btnNext.Enabled = false;
                this.btnLast.Enabled = false;
            }
            else
            {
                if (Convert.ToInt32(ViewState["currentPageNumber"]) == 1)
                {
                    this.btnPrevious.Enabled = false;
                    this.btnFirst.Enabled = false;

                    if (int.Parse(lbltotalPages.Text) > 0)
                    {
                        this.btnNext.Enabled = true;
                        this.btnLast.Enabled = true;
                    }
                    else
                    {
                        this.btnNext.Enabled = false;
                        this.btnLast.Enabled = false;
                    }
                }
                else
                {
                    btnPrevious.Enabled = true;
                    btnFirst.Enabled = true;
                }

                if (Convert.ToInt32(ViewState["currentPageNumber"]) == int.Parse(lbltotalPages.Text))
                {
                    btnNext.Enabled = false;
                    btnLast.Enabled = false;
                }
                else
                {
                    btnNext.Enabled = true;
                    btnLast.Enabled = true;
                }
            }
        }
        catch (Exception ex)
        {
            lblError.Text = ex.ToString();
        }
    }

    private void LoadStartupData()
    {
        Result rst = STMBAL.GetStartupData(User.Identity.Name);

        txtFromDate.Text = rst.ResultSet.Tables[0].Rows[0]["From_Date"].ToString();
        txtToDate.Text = rst.ResultSet.Tables[0].Rows[0]["To_Date"].ToString();
        pageSize = Convert.ToInt32(rst.ResultSet.Tables[0].Rows[0]["Page_Size"]);
        ViewState["pageSize"] = pageSize;
    }

    private void clearFields()
    {
        txtTransactionID.Text = "";
        txtComments.Text = "";
        this.btnSave.Visible = false;
        this.gvTransactions.DataSource = null;
        this.gvTransactions.DataBind();
        this.gvTransactions.Visible = false;
        btnFirst.Visible = false;
        btnPrevious.Visible = false;
        btnNext.Visible = false;
        btnLast.Visible = false;
        lblCurrentPage.Visible = false;
        lbltotalPages.Visible = false;
        lblPageText1.Visible = false;
        lblPageText2.Visible = false;
        Session["GVTransaction"] = null;
    }

    private void SetSearchMode()
    {
        bool byTransactionID = (ddlSearchMode.SelectedValue == "TransactionID");

        trDateRange.Visible = !byTransactionID;
        trTransactionID.Visible = byTransactionID;

        rfvTransaction.Enabled = !byTransactionID;
        rfvFromDate.Enabled = !byTransactionID;
        rfvToDate.Enabled = !byTransactionID;
        rfvTransactionID.Enabled = byTransactionID;

        this.lblError.Text = "";
        this.gvTransactions.Visible = false;
        this.btnSave.Visible = false;
    }

    public void fillGVForm()
    {
        if (txtTransactionID.Text.Trim().Length < 5)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Transaction ID is invalid!";
            return;
        }

        string prefix = txtTransactionID.Text.Trim().Substring(3, 2);
        ViewState["Prefix"] = prefix;

        if ((prefix.Substring(0, 2) == "JV" && prefix != "JVR") || prefix.Substring(0, 2) == "PV" || prefix.Substring(0, 2) == "RV" || prefix == "BPV")
        {
            prefix = prefix.Substring(0, 2);
            ViewState["Prefix"] = prefix;
        }

        string ddlValue = prefix == "CR" ? "PR" : prefix;

        if (ddlTransaction.Items.FindByValue(ddlValue) != null)
        {
            ddlTransaction.SelectedValue = ddlValue;
        }

        Result rst = STMBAL.GetTransactionsData(prefix, string.Empty, string.Empty, User.Identity.Name, txtTransactionID.Text.Trim(), Convert.ToInt32(ViewState["startRowIndex"]));

        if ((bool)rst.IsSuccessful)
        {
            if (rst.ResultSet.Tables.Count == 0 || rst.ResultSet.Tables[0].Rows.Count == 0)
            {
                this.lblError.Visible = true;
                this.lblError.Text = "The Transaction ID is invalid or may be approved finally and closed, so it can't be modified or it is not initiated by you!";
                return;
            }

            this.lblError.Text = "";

            btnFirst.Visible = true;
            btnPrevious.Visible = true;
            btnNext.Visible = true;
            btnLast.Visible = true;
            lblCurrentPage.Visible = true;
            lbltotalPages.Visible = true;
            lblPageText1.Visible = true;
            lblPageText2.Visible = true;

            ViewState["TotalRows"] = rst.ResultSet.Tables[1].Rows[0][0];
            rst.ResultSet.Tables[1].Rows.Clear();

            if (Convert.ToInt32(ViewState["currentPageNumber"]) == 0)
            {
                ViewState["currentPageNumber"] = 1;
            }
            setPages();

            Session["GVTransaction"] = rst.ResultSet.Tables[0].Copy();
            this.gvTransactions.Visible = true;
            this.gvTransactions.DataSource = rst.ResultSet.Tables[0];
            this.gvTransactions.DataBind();
            this.btnSave.Visible = true;
        }
        else
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Unable to load the transaction. Please check the Transaction ID and try again.";
            return;
        }
    }

    protected void ChangePage(object sender, CommandEventArgs e)
    {
        pageSize = Convert.ToInt32(ViewState["pageSize"]);

        switch (e.CommandName)
        {
            case "First":
                ViewState["currentPageNumber"] = 1;
                ViewState["startRowIndex"] = 0;
                break;

            case "Previous":
                ViewState["currentPageNumber"] = Int32.Parse(lblCurrentPage.Text) - 1;
                ViewState["startRowIndex"] = Convert.ToInt32(ViewState["startRowIndex"]) - pageSize;
                break;

            case "Next":
                ViewState["currentPageNumber"] = Int32.Parse(lblCurrentPage.Text) + 1;
                ViewState["startRowIndex"] = Convert.ToInt32(ViewState["startRowIndex"]) + pageSize;
                break;

            case "Last":
                ViewState["startRowIndex"] = pageSize * (Int32.Parse(lbltotalPages.Text) - 1);
                ViewState["currentPageNumber"] = CalculateTotalPages(Convert.ToDouble(ViewState["TotalRows"])).ToString();
                break;
        }

        if (ddlSearchMode.SelectedValue == "TransactionID")
        {
            fillGVForm();
        }
        else
        {
            fillGVList();
        }
    }

    public void fillGVList()
    {
        string sDate;
        string eDate;

        if (ddlTransaction.SelectedValue.Trim().Length == 0)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Please select Transaction Type.";
            return;
        }

        ViewState["Prefix"] = ddlTransaction.SelectedValue;

        if (this.txtFromDate.Text.Trim() == String.Empty)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "From Date is required.";
            return;
        }
        try
        {
            sDate = Convert.ToDateTime(UtilityMethods.GetMDYFormat(this.txtFromDate.Text)).ToString();
        }
        catch (Exception)
        {
            this.lblError.Text = "Invalid From Date format!";
            this.lblError.Visible = true;
            return;
        }

        if (this.txtToDate.Text.Trim() == String.Empty)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "To Date is required.";
            return;
        }
        try
        {
            eDate = Convert.ToDateTime(UtilityMethods.GetMDYFormat(this.txtToDate.Text)).AddDays(1).ToString();
        }
        catch (Exception)
        {
            this.lblError.Text = "Invalid To Date format!";
            this.lblError.Visible = true;
            return;
        }

        Result rst = STMBAL.GetTransactionsData(ddlTransaction.SelectedValue, sDate, eDate, User.Identity.Name, string.Empty, Convert.ToInt32(ViewState["startRowIndex"]));

        if ((bool)rst.IsSuccessful)
        {
            if (rst.ResultSet.Tables.Count == 0)
            {
                return;
            }

            if (rst.ResultSet.Tables[0].Rows.Count == 0)
            {
                this.lblError.Visible = true;
                this.lblError.Text = "No transactions found for the selected type or date range.";
                return;
            }

            this.lblError.Text = "";

            btnFirst.Visible = true;
            btnPrevious.Visible = true;
            btnNext.Visible = true;
            btnLast.Visible = true;
            lblCurrentPage.Visible = true;
            lbltotalPages.Visible = true;
            lblPageText1.Visible = true;
            lblPageText2.Visible = true;

            ViewState["TotalRows"] = rst.ResultSet.Tables[1].Rows[0][0];
            rst.ResultSet.Tables[1].Rows.Clear();

            if (Convert.ToInt32(ViewState["currentPageNumber"]) == 0)
            {
                ViewState["currentPageNumber"] = 1;
            }
            setPages();

            Session["GVTransaction"] = rst.ResultSet.Tables[0].Copy();
            this.gvTransactions.Visible = true;
            this.gvTransactions.DataSource = rst.ResultSet.Tables[0];
            this.gvTransactions.DataBind();
            this.btnSave.Visible = true;
        }
        else
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Unable to load transactions for the selected type and date range.";
            return;
        }
    }
    #endregion

    #region "Events"
    protected void Page_Load(object sender, EventArgs e)
    {
        STMBAL = new SetupTransactionModificationBAL();
        gvTransactions.AllowPaging = false;
        if (!IsPostBack)
        {
            this.btnSave.Visible = false;
            this.gvTransactions.Visible = false;
            ViewState["startRowIndex"] = 0;
            ViewState["currentPageNumber"] = 0;
            LoadStartupData();
            SetSearchMode();
        }
        else
        {
            pageSize = Convert.ToInt32(ViewState["pageSize"]);
        }
    }

    protected void ddlSearchMode_SelectedIndexChanged(object sender, EventArgs e)
    {
        SetSearchMode();
    }
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        ViewState["startRowIndex"] = 0;
        ViewState["currentPageNumber"] = 0;

        if (ddlSearchMode.SelectedValue == "TransactionID")
        {
            if (txtTransactionID.Text.Trim().Length == 0)
            {
                this.lblError.Visible = true;
                this.lblError.Text = "Transaction ID is required!";
                return;
            }
            fillGVForm();
        }
        else
        {
            fillGVList();
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (txtComments.Text.Trim().Length == 0)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Comment is required!";
            return;
        }

        DataTable dtOriginal = Session["GVTransaction"] as DataTable;
        if (dtOriginal == null)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "Please click View and load transactions before saving.";
            return;
        }

        int updatedCount = 0;
        Result rst = null;

        foreach (GridViewRow row in this.gvTransactions.Rows)
        {
            string transactionID = row.Cells[0].Text;
            string prefix = Convert.ToString(ViewState["Prefix"]);
            if (string.IsNullOrEmpty(prefix) || prefix.Length < 2)
            {
                prefix = transactionID.Substring(3, 2);
            }

            int isClosed = 0;
            if (((CheckBox)row.FindControl("chkIsClosedByID")).Checked == true)
            {
                isClosed = 1;
            }

            DataRow[] found = dtOriginal.Select("Transaction_ID = '" + transactionID.Replace("'", "''") + "'");
            if (found.Length == 0)
            {
                continue;
            }

            int originalClosed = Convert.ToInt32(found[0]["Is_Closed"]);
            if (originalClosed == isClosed)
            {
                continue;
            }

            rst = STMBAL.UpdateTransactionData(User.Identity.Name, transactionID, prefix, isClosed, txtComments.Text.Trim());

            if (!(bool)rst.IsSuccessful)
            {
                this.lblError.Visible = true;
                this.lblError.Text = "Unable to update the transaction.";
                return;
            }

            updatedCount++;
        }

        if (updatedCount == 0)
        {
            this.lblError.Visible = true;
            this.lblError.Text = "No Closed status changes were made.";
            return;
        }

        this.lblError.Text = "The record has been updated successfully.";
        this.gvTransactions.DataSource = null;
        this.gvTransactions.DataBind();
        clearFields();
    }
    #endregion
}