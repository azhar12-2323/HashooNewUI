using System;
using System.Data;
using System.Data.SqlClient;
using Modules.Common;

namespace Procurement_Lib.DAL
{
    class SetupTransactionModificationDAL
    {
        #region "Decleration"
        private SqlDataAccessLayer objDataBase;

        public SetupTransactionModificationDAL(string connectionString)
        {
            objDataBase = new SqlDataAccessLayer(connectionString);
        }

        public SqlConnection GetConnection()
        {
            return objDataBase.Connection;
        }
        #endregion

        #region "Procedures"
        public Result GetStartupData(string UserID)
        {
            Result rst = new Result();
            SqlCommand objCommand = new SqlCommand();
            try
            {
                objCommand.Parameters.Add("@UserID", SqlDbType.NVarChar).Value = UserID;
                rst = objDataBase.FillDataSet("SP_MODIFY_TRANSACTIONS_STARTUP_DATA", objCommand);
                return rst;
            }
            catch (SqlException ex)
            {
                rst.IsSuccessful = false;
                rst.Message = ex.Message;
                return rst;
            }
        }

        public Result GetTransactionsData(string TransactionType, string StartDate, string EndDate, string UserID, string TransactionID, int StartRecord)
        {
            Result rst = new Result();
            SqlCommand objCommand = new SqlCommand();
            try
            {
                objCommand.Parameters.Add("@TransactionType", SqlDbType.VarChar).Value = TransactionType;

                if (string.IsNullOrEmpty(StartDate))
                {
                    objCommand.Parameters.Add("@FromDate", SqlDbType.DateTime).Value = DBNull.Value;
                }
                else
                {
                    objCommand.Parameters.Add("@FromDate", SqlDbType.DateTime).Value = StartDate;
                }

                if (string.IsNullOrEmpty(EndDate))
                {
                    objCommand.Parameters.Add("@ToDate", SqlDbType.DateTime).Value = DBNull.Value;
                }
                else
                {
                    objCommand.Parameters.Add("@ToDate", SqlDbType.DateTime).Value = EndDate;
                }

                objCommand.Parameters.Add("@UserID", SqlDbType.NVarChar).Value = UserID;
                objCommand.Parameters.Add("@Transaction_ID", SqlDbType.NVarChar).Value =
                    string.IsNullOrEmpty(TransactionID) ? (object)DBNull.Value : TransactionID;
                objCommand.Parameters.Add("@StartRecord", SqlDbType.Int).Value = StartRecord;

                rst = objDataBase.FillDataSet("SP_TRANSCATION_MODIFICATION_DATA_DETAIL", objCommand);
                return rst;
            }
            catch (SqlException ex)
            {
                rst.IsSuccessful = false;
                rst.Message = ex.Message;
                return rst;
            }
        }

        public Result UpdateTransactionData(string User_ID, string Transaction_ID, string Prefix, int Is_Closed, string Comments)
        {
            Result rst = new Result();
            SqlCommand objCommand = new SqlCommand();

            try
            {
                objCommand.Parameters.Add("@User_ID", SqlDbType.VarChar).Value = User_ID;
                objCommand.Parameters.Add("@Transaction_ID", SqlDbType.VarChar).Value = Transaction_ID;
                objCommand.Parameters.Add("@Prefix", SqlDbType.VarChar).Value = Prefix;
                objCommand.Parameters.Add("@Is_Closed", SqlDbType.Int).Value = Is_Closed;
                objCommand.Parameters.Add("@Comments", SqlDbType.VarChar).Value = Comments;

                rst = objDataBase.ExecuteScalar("SP_TRANSACTION_MODIFICATION_UPDATE_DATA", objCommand, false);
                return rst;
            }
            catch (SqlException ex)
            {
                rst.IsSuccessful = false;
                rst.Message = ex.Message;
                return rst;
            }
            finally
            {
                objCommand = null;
            }
        }
        #endregion
    }
}
