using System;
using Modules.Common;
using Procurement_Lib.DAL;

namespace Procurement_Lib.BAL
{
    public class SetupTransactionModificationBAL
    {
        #region "Decleration"
        SetupTransactionModificationDAL STMDAL = new SetupTransactionModificationDAL(Connections.Procurement);
        #endregion

        #region "Procedure"
        public Result GetStartupData(string UserID)
        {
            return STMDAL.GetStartupData(UserID);
        }

        public Result GetTransactionsData(string TransactionType, string StartDate, string EndDate, string UserID, string TransactionID, int StartRecord)
        {
            return STMDAL.GetTransactionsData(TransactionType, StartDate, EndDate, UserID, TransactionID, StartRecord);
        }

        public Result UpdateTransactionData(string User_ID, string Transaction_ID, string Prefix, int Is_Closed, string Comments)
        {
            return STMDAL.UpdateTransactionData(User_ID, Transaction_ID, Prefix, Is_Closed, Comments);
        }
        #endregion
    }
}
