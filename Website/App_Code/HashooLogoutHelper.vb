Imports System
Imports System.Web
Imports System.Web.Security
Imports Modules.Common
Imports Security.SecurityBOL

Public Class HashooLogoutHelper

    Public Shared Sub SignOutAndRedirect(context As HttpContext, antiXsrfTokenKey As String)
        If context Is Nothing Then Return

        Dim userName As String = String.Empty
        Try
            If context.User IsNot Nothing AndAlso context.User.Identity IsNot Nothing Then
                userName = context.User.Identity.Name
            End If
        Catch
        End Try

        Dim connectionString As String = Nothing
        If Not String.IsNullOrWhiteSpace(userName) Then
            Try
                connectionString = UtilityMethods.GetConnectionStringByUserID(userName)
            Catch
                connectionString = Nothing
            End Try
        End If

        If Not String.IsNullOrWhiteSpace(userName) Then
            Dim sessionId As String = String.Empty
            Try
                Dim sessionCookie As HttpCookie = context.Request.Cookies("UserSessionId")
                If sessionCookie IsNot Nothing Then sessionId = sessionCookie.Value
            Catch
                sessionId = String.Empty
            End Try

            If Not String.IsNullOrWhiteSpace(connectionString) AndAlso Not String.IsNullOrWhiteSpace(sessionId) Then
                Try
                    Dim loginBO As New LoginBusinessObject(connectionString)
                    loginBO.ValidateIsUserLoggedIn(userName, sessionId, True)
                Catch
                End Try
            End If

            Try
                Dim currentUser As MembershipUser = Membership.GetUser(userName)
                If currentUser IsNot Nothing Then
                    currentUser.Comment = String.Empty
                    Membership.UpdateUser(currentUser)
                End If
            Catch
            End Try

            If Not String.IsNullOrWhiteSpace(connectionString) Then
                Try
                    Dim logoutBO As New LogoutBusinessObject(connectionString)
                    logoutBO.UserID = userName
                    logoutBO.LogoutDate = DateTime.Now
                    logoutBO.UpdateUserLogDetailRecord()
                Catch
                End Try
            End If
        End If

        Try
            FormsAuthentication.SignOut()
        Catch
        End Try

        Try
            context.Session.Clear()
            context.Session.RemoveAll()
            context.Session.Abandon()
        Catch
        End Try

        ExpireCookie(context, "UserSessionId")
        ExpireCookie(context, FormsAuthentication.FormsCookieName)
        ExpireCookie(context, "ERPSystem.ASPXAUTH")
        ExpireCookie(context, antiXsrfTokenKey)
        ExpireCookie(context, "__AntiXsrfUserName")
        ExpireCookie(context, "ASP.NET_SessionId")
    End Sub

    Private Shared Sub ExpireCookie(context As HttpContext, cookieName As String)
        If context Is Nothing OrElse String.IsNullOrWhiteSpace(cookieName) Then Return
        Try
            Dim cookie As New HttpCookie(cookieName, String.Empty)
            Dim applicationPath As String = context.Request.ApplicationPath
            cookie.Path = If(String.IsNullOrWhiteSpace(applicationPath), "/", applicationPath)
            cookie.Expires = DateTime.UtcNow.AddYears(-20)
            context.Response.Cookies.Set(cookie)
        Catch
        End Try
    End Sub

End Class
