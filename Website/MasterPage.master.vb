Imports System.Xml
Imports System.Drawing
Imports System.Data
Imports System.Text
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Diagnostics
Imports Modules.Common
Imports Security.SecurityBOL
Imports SecurityCS.BAL
Imports System.Globalization
Imports System.Web.Security


Partial Class MasterHome
    Inherits System.Web.UI.MasterPage
#Region "Declaration"
    Private AntiXsrfTokenKey As String = "__AntiXsrfToken"
    Private AntiXsrfUserNameKey As String = "__AntiXsrfUserName"
    Private _antiXsrfTokenValue As String
    Private Shared tokengenerated As Boolean = False
    Private Shared UserIsAuthentic As Boolean = True
    Dim currentuser As MembershipUser
    Dim CVBO As CatalogViewBO
    Private level1Counter As Integer = 0
    Private level2Counter As Integer = 0
    Private level3Counter As Integer = 0
    Private sessionContextCompanyId As Integer = 0

    Protected Overrides Sub OnInit(e As EventArgs)
        MyBase.OnInit(e)
        ' Content Page_Load runs before Master Page_Load. Pages such as
        ' ItemGroupMappingWIthCOA Convert.ToInt32(SelectedCompanyID) there,
        ' so company/session context must be restored during Init.
        EnsureSessionContext()
        ' Set the SiteMapProvider for our menu
        If MainMenuDataSource IsNot Nothing Then
            MainMenuDataSource.SiteMapProvider = "WebsitemapProvider"
        End If
        ' Reset counters on each page load
        level1Counter = 0
        level2Counter = 0
        level3Counter = 0
    End Sub
#End Region
    Private _currentPath As String = ""

#Region "Sidebar Menu"
    ' Builds the sidebar HTML just before the page is rendered
    ' (by then Page_Load has already filled Session("SecurityUserRights")).
    Protected Overrides Sub OnPreRender(e As EventArgs)
        MyBase.OnPreRender(e)
        litSidebar.Text = BuildSidebarHtml()
    End Sub

    Private Function BuildSidebarHtml() As String
        If Not Context.User.Identity.IsAuthenticated Then Return ""

        Dim provider As SiteMapProvider = SiteMap.Providers("WebsitemapProvider")
        If provider Is Nothing OrElse provider.RootNode Is Nothing Then Return ""

        Dim sidebarTimer As Stopwatch = Stopwatch.StartNew()
        EnsureSessionContext()
        EnsureUserRights()
        _currentPath = Request.Url.AbsolutePath

        Dim sb As New StringBuilder()
        sb.AppendLine("<div class=""p2p-sidebar"" id=""p2pSidebar"" role=""navigation"" aria-label=""Main navigation"">")
        sb.AppendLine("<ul class=""p2p-menu"">")

        For Each node As SiteMapNode In GetVisibleChildren(provider.RootNode)
            Dim hasActive As Boolean = False
            sb.Append(BuildNodeHtml(node, 0, hasActive))
        Next

        sb.AppendLine("</ul>")
        sb.AppendLine("</div>")
        Dim sidebarHtml As String = sb.ToString()
        sidebarTimer.Stop()
        AddServerTiming("sidebar-render", sidebarTimer.Elapsed.TotalMilliseconds)
        Return sidebarHtml
    End Function

#Region "Menu Helper Functions"
    Protected Function HasChildren(ByVal dataItem As Object) As Boolean
        If TypeOf dataItem Is SiteMapNode Then
            Return CType(dataItem, SiteMapNode).HasChildNodes
        End If
        Return False
    End Function

    Protected Function GetMenuIcon(ByVal title As String) As String
        ' Icon mapping for Font Awesome 4.x
        Select Case title.ToLower()
            Case "dashboard"
                Return "fa fa-tachometer"
            Case "catalogue"
                Return "fa fa-book"
            Case "transaction"
                Return "fa fa-exchange"
            Case "report"
                Return "fa fa-bar-chart"
            Case "settings"
                Return "fa fa-cog"
            Case "purchase request"
                Return "fa fa-shopping-cart"
            Case "purchase order"
                Return "fa fa-file-text"
            Case "master catalogue"
                Return "fa fa-book"
            Case "supplier management", "supplier"
                Return "fa fa-building"
            Case "invoice management", "invoicing"
                Return "fa fa-file-text-o"
            Case "inventory management", "inventory"
                Return "fa fa-cubes"
            Case "gate pass"
                Return "fa fa-unlock-alt"
            Case "article request"
                Return "fa fa-clipboard"
            Case "catalogue report"
                Return "fa fa-file-text-o"
            Case "transaction reports"
                Return "fa fa-line-chart"
            Case "inventory report"
                Return "fa fa-cubes"
            Case "financial reports"
                Return "fa fa-usd"
            Case "reports"
                Return "fa fa-bar-chart"
            Case Else
                Return "fa fa-circle-o" ' Default icon
        End Select
    End Function

    Protected Function GetCleanTitle(ByVal title As String) As String
        ' Remove HTML tags from title (like the FA icon spans)
        If String.IsNullOrEmpty(title) Then Return ""

        ' If this is an icon group (contains FA icon HTML), return a generic name based on position
        If title.Contains("fa-clone") Then
            Return "Purchase Management"
        ElseIf title.Contains("fa-file-text-o") Then
            Return "Order Management"
        ElseIf title.Contains("fa-list-alt") Then
            Return "Catalogue Management"
        ElseIf title.Contains("fa-") Then
            Return "Operations"
        End If

        Return title
    End Function

    Protected Function GetSubMenuHtml(dataItem As Object, parentId As String, level As Integer) As String
        Dim siteMapNode As SiteMapNode = CType(dataItem, SiteMapNode)
        If siteMapNode Is Nothing OrElse Not siteMapNode.HasChildNodes Then
            Return ""
        End If

        Dim html As New StringBuilder()
        Dim marginClass As String = "ms-" & Math.Max(2, level + 1).ToString()

        html.AppendLine("<div class=""collapse"" id=""" & parentId & """>")
        html.AppendLine("<ul class=""nav nav-pills flex-column " & marginClass & """>")

        Dim childIndex As Integer = 0
        For Each childNode As SiteMapNode In siteMapNode.ChildNodes
            childIndex += 1
            Dim childId As String = parentId & "_child" & childIndex.ToString()
            Dim title As String = If(level = 1, GetCleanTitle(childNode.Title), childNode.Title)
            Dim icon As String = GetSubMenuIcon(level, title)

            html.AppendLine("<li class=""nav-item"">")

            ' Debug: let's see what we're dealing with
            Dim hasUrl As Boolean = Not String.IsNullOrEmpty(childNode.Url) AndAlso childNode.Url.Trim() <> ""
            Dim hasChildren As Boolean = childNode.HasChildNodes

            If hasChildren AndAlso Not hasUrl Then
                ' Has children but no URL - show as collapsible
                html.AppendLine("<a href=""#"" class=""nav-link py-1"" data-bs-toggle=""collapse"" data-bs-target=""#" & childId & """>")
                html.AppendLine("<i class=""" & icon & " me-2 small""></i>")
                html.AppendLine("<span>" & title & "</span>")
                html.AppendLine("<i class=""fa fa-chevron-down""></i>")
                html.AppendLine("</a>")
                html.AppendLine(GetSubMenuHtml(childNode, childId, level + 1))
            Else
                ' Has URL - navigate directly (NO collapse behavior at all)
                html.AppendLine("<a href=""" & ResolveUrl(childNode.Url) & """ class=""nav-link py-1"">")
                html.AppendLine("<i class=""" & icon & " me-2 small""></i>")
                html.AppendLine("<span>" & title & "</span>")
                html.AppendLine("</a>")
                ' If it has children, render them as separate items
                If hasChildren Then
                    html.AppendLine("</li>")
                    For Each subChild As SiteMapNode In childNode.ChildNodes
                        html.AppendLine("<li class=""nav-item"">")
                        html.AppendLine("<a href=""" & ResolveUrl(subChild.Url) & """ class=""nav-link py-1 ms-3"">")
                        html.AppendLine("<i class=""fa fa-angle-right me-2 small""></i>")
                        html.AppendLine("<span>" & subChild.Title & "</span>")
                        html.AppendLine("</a>")
                        html.AppendLine("</li>")
                    Next
                    Continue For ' Skip the normal </li> since we handled it
                End If
            End If

            html.AppendLine("</li>")
        Next

        html.AppendLine("</ul>")
        html.AppendLine("</div>")

        Return html.ToString()
    End Function

    Protected Function GetSubMenuIcon(level As Integer, title As String) As String
        ' Known group headings get a dedicated icon
        Dim groupIcon As String = GetGroupMenuIcon(title)
        If Not String.IsNullOrEmpty(groupIcon) Then
            Return groupIcon
        End If
        ' First check if we can get a specific icon for this menu item
        Dim specificIcon As String = GetSpecificMenuIcon(title)
        If Not String.IsNullOrEmpty(specificIcon) Then
            Return specificIcon
        End If

        ' Fallback to level-based icons (Font Awesome 4.x)
        Select Case level
            Case 1
                Return "fa fa-folder"
            Case 2
                Return "fa fa-circle-o"
            Case 3
                Return "fa fa-circle"
            Case Else
                Return "fa fa-angle-right"
        End Select
    End Function

    Private Function GetGroupMenuIcon(title As String) As String
        Select Case title.Trim().ToLower()
            Case "setup"
                Return "fa fa-sliders"
            Case "item management"
                Return "fa fa-cubes"
            Case "workflow routing"
                Return "fa fa-road"
            Case "workflow management"
                Return "fa fa-sitemap"
            Case "general settings"
                Return "fa fa-cog"
            Case "user management"
                Return "fa fa-users"
            Case "gate pass settings"
                Return "fa fa-ticket"
            Case "financial integration", "financial integration report"
                Return "fa fa-link"
            Case "catalogue report"
                Return "fa fa-file-text-o"
            Case "pr / po report"
                Return "fa fa-bar-chart"
            Case "inventory report"
                Return "fa fa-cubes"
            Case "payment advice report"
                Return "fa fa-money"
            Case "gate pass report"
                Return "fa fa-ticket"
            Case "purchase request"
                Return "fa fa-shopping-cart"
            Case "purchase order"
                Return "fa fa-file-text"
            Case "master catalogue"
                Return "fa fa-book"
            Case "supplier"
                Return "fa fa-building"
            Case "invoice"
                Return "fa fa-file-text-o"
            Case "inventory"
                Return "fa fa-cubes"
            Case "gate pass"
                Return "fa fa-ticket"
            Case "article request"
                Return "fa fa-clipboard"
            Case "recipe costing"
                Return "fa fa-cutlery"
        End Select
        Return ""
    End Function

    ' level 0 = top categories (Dashboard, Transaction, Report, Settings)
    Private Function BuildNodeHtml(node As SiteMapNode, level As Integer, ByRef containsActive As Boolean) As String
        Dim hasUrl As Boolean = HasRealUrl(node)
        Dim kids As List(Of SiteMapNode) = GetVisibleChildren(node)
        Dim title As String = GetPlainTitle(node.Title)
        If title = "" Then title = "Menu"
        Dim icon As String = If(level = 0, GetMenuIcon(title), GetSubMenuIcon(level, title))
        Dim selfActive As Boolean = hasUrl AndAlso IsCurrentPage(node.Url)

        ' Children first, so we know whether this group must be open
        Dim childActive As Boolean = False
        Dim childHtml As New StringBuilder()
        For Each child As SiteMapNode In kids
            Dim ca As Boolean = False
            childHtml.Append(BuildNodeHtml(child, level + 1, ca))
            If ca Then childActive = True
        Next
        containsActive = selfActive OrElse childActive

        Dim safeTitle As String = HttpUtility.HtmlEncode(title)
        Dim html As New StringBuilder()
        Dim topClass As String = If(level = 0, "p2p-top", "p2p-leaf")
        Dim activeClass As String = If(selfActive OrElse childActive, " has-active", "")

        If kids.Count > 0 AndAlso Not hasUrl Then
            ' Collapsible group (no page of its own)
            Dim liClass As String = (topClass & If(childActive, " open", "") & activeClass).Trim()
            html.AppendLine("<li class=""" & liClass & """>")
            html.AppendLine("<a href=""#"" class=""p2p-toggle"" aria-expanded=""" & If(childActive, "true", "false") & """>")
            html.AppendLine("<i class=""" & icon & " p2p-ico"" aria-hidden=""true""></i>")
            html.AppendLine("<span>" & safeTitle & "</span>")
            html.AppendLine("<i class=""fa fa-chevron-down p2p-chev"" aria-hidden=""true""></i>")
            html.AppendLine("</a>")
            html.AppendLine("<ul class=""p2p-sub"">")
            html.Append(childHtml.ToString())
            html.AppendLine("</ul>")
            html.AppendLine("</li>")

        ElseIf hasUrl Then
            ' Normal link; if it also has children, they are always shown underneath
            Dim aClass As String = If(selfActive, " class=""active"" aria-current=""page""", "")
            html.AppendLine("<li class=""" & (topClass & activeClass).Trim() & """>")
            html.AppendLine("<a href=""" & HttpUtility.HtmlAttributeEncode(ResolveUrl(node.Url)) & """" & aClass & ">")
            html.AppendLine("<i class=""" & icon & " p2p-ico"" aria-hidden=""true""></i>")
            html.AppendLine("<span>" & safeTitle & "</span>")
            html.AppendLine("</a>")
            If kids.Count > 0 Then
                html.AppendLine("<ul class=""p2p-sub p2p-static"">")
                html.Append(childHtml.ToString())
                html.AppendLine("</ul>")
            End If
            html.AppendLine("</li>")

        ElseIf String.Equals(title, "Catalogue", StringComparison.OrdinalIgnoreCase) Then
            ' Opens catalogue popup via MasterPage.master script (href="#")
            html.AppendLine("<li class=""" & topClass & """>")
            html.AppendLine("<a href=""#"" class=""p2p-catalogue"" onclick=""return ShowConfirmPopup();"">")
            html.AppendLine("<i class=""" & icon & " p2p-ico"" aria-hidden=""true""></i>")
            html.AppendLine("<span>" & safeTitle & "</span>")
            html.AppendLine("</a>")
            html.AppendLine("</li>")
        End If

        Return html.ToString()
    End Function

    ' Returns the visible children of a node.
    ' Icon-only group nodes (title is just an icon, no text) are NOT shown as a menu of their own:
    ' their children are placed directly under the parent, e.g.
    '   Transaction > [icon group] > Purchase Request   becomes   Transaction > Purchase Request
    Private Function GetVisibleChildren(node As SiteMapNode) As List(Of SiteMapNode)
        Dim items As New List(Of SiteMapNode)()
        If node.HasChildNodes Then
            For Each child As SiteMapNode In node.ChildNodes
                If IsNodeVisible(child) Then
                    If IsIconOnlyWrapper(child) Then
                        items.AddRange(GetVisibleChildren(child))
                    Else
                        items.Add(child)
                    End If
                End If
            Next
        End If
        Return items
    End Function

    Private Function IsIconOnlyWrapper(node As SiteMapNode) As Boolean
        Return node.HasChildNodes AndAlso Not HasRealUrl(node) AndAlso GetPlainTitle(node.Title) = ""
    End Function

    ' Removes HTML tags (like <span class="fa fa-clone"></span>) and returns only the visible text
    Private Function GetPlainTitle(rawTitle As String) As String
        If String.IsNullOrEmpty(rawTitle) Then Return ""
        Dim text As String = System.Text.RegularExpressions.Regex.Replace(rawTitle, "<[^>]*>", "")
        text = HttpUtility.HtmlDecode(text)
        text = text.Replace(ChrW(160), " "c)
        Return text.Trim()
    End Function

    ' A node is shown if the user has rights to it AND (it has a page, or at least one visible child)
    Private Function IsNodeVisible(node As SiteMapNode) As Boolean
        If Not IsNodeAllowed(node) Then Return False
        ' Top-level Catalogue opens the popup (no sitemap URL/children)
        If String.Equals(GetPlainTitle(node.Title), "Catalogue", StringComparison.OrdinalIgnoreCase) Then Return True
        If node.HasChildNodes Then
            For Each child As SiteMapNode In node.ChildNodes
                If IsNodeVisible(child) Then Return True
            Next
        End If
        Return HasRealUrl(node)
    End Function

    ' Same rights check the old LoggedInMenu_MenuItemDataBound used
    Private Function IsNodeAllowed(node As SiteMapNode) As Boolean
        ' Sitemap uses FormID / formID / formid — try common casings
        Dim formid As String = node("formid")
        If String.IsNullOrWhiteSpace(formid) Then formid = node("FormID")
        If String.IsNullOrWhiteSpace(formid) Then formid = node("formID")
        If String.IsNullOrWhiteSpace(formid) Then Return True

        Dim userType As String = Convert.ToString(Session("UserType"))
        If userType = "E" AndAlso UtilityMethods.IsRightAllowed(Session("SecurityUserRights"), CInt(formid), "CanView") = False Then
            Return False
        ElseIf userType = "S" AndAlso UtilityMethods.IsRightAllowed(Session("SecurityUserRights"), CInt(formid), "CanPrepare") = False Then
            Return False
        End If
        Return True
    End Function

    ' Report BAL/DAL uses Connections.Procurement = UserProfileInfo.GetProfile.ConnectionString.
    ' After MasterPage UI work, company/connection context can be missing even though
    ' the old .cs report logic is unchanged — restore it here before content Page_Load.
    Private Sub EnsureSessionContext()
        If Not Context.User.Identity.IsAuthenticated Then Return

        Try
            Dim companyId As Integer = 0
            Integer.TryParse(Convert.ToString(AppUtility.SelectedCompanyID), companyId)

            If companyId <= 0 Then
                Try
                    companyId = UserProfileInfo.GetProfile.CompanyID
                Catch
                End Try
            End If

            If companyId <= 0 Then
                Dim membershipCs As String = ConfigurationManager.ConnectionStrings("MembershipConnectionString").ConnectionString
                Dim cubo As New CompanyUserBusinessObject(membershipCs)
                Dim rstCo As Result = cubo.GetUserCompaniesData(Context.User.Identity.Name)
                If rstCo IsNot Nothing AndAlso rstCo.IsSuccessful AndAlso rstCo.ResultSet IsNot Nothing _
                    AndAlso rstCo.ResultSet.Tables.Count > 0 AndAlso rstCo.ResultSet.Tables(0).Rows.Count > 0 Then
                    Integer.TryParse(rstCo.ResultSet.Tables(0).Rows(0)(0).ToString(), companyId)
                End If
            End If

            If companyId > 0 Then
                AppUtility.SelectedCompanyID = companyId.ToString()
                UserProfileInfo.GetProfile.CompanyID = companyId
                If sessionContextCompanyId <> companyId Then
                    Dim connectionTimer As Stopwatch = Stopwatch.StartNew()
                    UserProfileInfo.GetProfile.SetConnectionStringByCompanyID(companyId)
                    connectionTimer.Stop()
                    AddServerTiming("company-context", connectionTimer.Elapsed.TotalMilliseconds)
                    sessionContextCompanyId = companyId
                End If
            End If

            Dim unusedEmp As String = AppUtility.GetEmployeeID
        Catch
            ' Never break page render for session restore
        End Try
    End Sub

    Private Sub EnsureUserRights()
        ' Menu filtering needs SecurityUserRights. UserType alone is not enough —
        ' if rights were never loaded (or were dropped), reload both.
        If Session("SecurityUserRights") IsNot Nothing AndAlso Session("UserType") IsNot Nothing Then Return

        Dim userBO As New LoginBusinessObject()
        Dim rightsTimer As Stopwatch = Stopwatch.StartNew()
        Dim rst As Result = userBO.GetUserRightsNew(Context.User.Identity.Name)
        rightsTimer.Stop()
        AddServerTiming("user-rights", rightsTimer.Elapsed.TotalMilliseconds)
        If rst.IsSuccessful Then
            If rst.ResultSet.Tables(0).Rows.Count > 0 Then
                Session("SecurityUserRights") = rst.ResultSet.Tables(0)
                Session("UserRights") = rst.ResultSet.Tables(0)
                Session("UserType") = rst.ResultSet.Tables(1).Rows(0)("UserType")
            End If
        End If
    End Sub

    Private Function HasRealUrl(node As SiteMapNode) As Boolean
        Dim u As String = node.Url
        If String.IsNullOrWhiteSpace(u) Then Return False
        u = u.Trim()
        If u.StartsWith("#") OrElse u.StartsWith("javascript", StringComparison.OrdinalIgnoreCase) Then Return False
        Return True
    End Function

    Protected Function GetSpecificMenuIcon(title As String) As String
        If String.IsNullOrEmpty(title) Then Return ""

        Dim lowerTitle As String = title.ToLower().Trim()

        ' Transaction submenu icons (Font Awesome 4.x)
        If lowerTitle.Contains("purchase request") Then
            Return "fa fa-shopping-cart"
        ElseIf lowerTitle.Contains("purchase order") Then
            Return "fa fa-file-text"
        ElseIf lowerTitle.Contains("master catalogue") Or lowerTitle.Contains("master catalog") Then
            Return "fa fa-book"
        ElseIf lowerTitle.Contains("supplier management") Or (lowerTitle.Contains("supplier") And Not lowerTitle.Contains("report")) Then
            Return "fa fa-building"
        ElseIf lowerTitle.Contains("invoice management") Or (lowerTitle.Contains("invoice") And Not lowerTitle.Contains("report")) Then
            Return "fa fa-file-text-o"
        ElseIf lowerTitle.Contains("inventory management") Or (lowerTitle.Contains("inventory") And Not lowerTitle.Contains("report")) Then
            Return "fa fa-cubes"
        ElseIf lowerTitle.Contains("gate pass") Then
            Return "fa fa-unlock-alt"
        ElseIf lowerTitle.Contains("article request") Then
            Return "fa fa-clipboard"

            ' Report submenu icons (Font Awesome 4.x)
        ElseIf lowerTitle.Contains("catalogue report") Or lowerTitle.Contains("catalog report") Then
            Return "fa fa-file-text-o"
        ElseIf lowerTitle.Contains("transaction report") Then
            Return "fa fa-line-chart"
        ElseIf lowerTitle.Contains("inventory report") Then
            Return "fa fa-cubes"
        ElseIf lowerTitle.Contains("financial report") Then
            Return "fa fa-usd"

            ' Setup category icons (Font Awesome 4.x)
        ElseIf lowerTitle.Contains("password") Then
            Return "fa fa-key"
        ElseIf lowerTitle.Contains("currency") Then
            Return "fa fa-usd"
        ElseIf lowerTitle.Contains("credit") Then
            Return "fa fa-credit-card"
        ElseIf lowerTitle.Contains("department") Then
            Return "fa fa-building"
        ElseIf lowerTitle.Contains("employee") Then
            Return "fa fa-users"
        ElseIf lowerTitle.Contains("expense") Or lowerTitle.Contains("budget") Then
            Return "fa fa-calculator"
        ElseIf lowerTitle.Contains("company") Or lowerTitle.Contains("hashoo") Then
            Return "fa fa-industry"
        ElseIf lowerTitle.Contains("property") Or lowerTitle.Contains("branch") Then
            Return "fa fa-map-marker"
        ElseIf lowerTitle.Contains("store") Then
            Return "fa fa-home"
        ElseIf lowerTitle.Contains("measurement") Or lowerTitle.Contains("units") Then
            Return "fa fa-balance-scale"
        ElseIf lowerTitle.Contains("financial") Or lowerTitle.Contains("balance") Then
            Return "fa fa-line-chart"
        ElseIf lowerTitle.Contains("designation") Then
            Return "fa fa-user"
        ElseIf lowerTitle.Contains("transaction") And Not lowerTitle.Contains("report") Then
            Return "fa fa-exchange"
        ElseIf lowerTitle.Contains("category") Then
            Return "fa fa-tags"
        ElseIf lowerTitle.Contains("item") Or lowerTitle.Contains("article") Then
            Return "fa fa-cube"
        ElseIf lowerTitle.Contains("catalogue") Or lowerTitle.Contains("catalog") Then
            Return "fa fa-book"
        ElseIf lowerTitle.Contains("stock") Or lowerTitle.Contains("level") Then
            Return "fa fa-cubes"
        ElseIf lowerTitle.Contains("workflow") Then
            Return "fa fa-sitemap"
        ElseIf lowerTitle.Contains("routing") Then
            Return "fa fa-road"
        ElseIf lowerTitle.Contains("role") Then
            Return "fa fa-user-secret"
        ElseIf lowerTitle.Contains("rights") Then
            Return "fa fa-lock"
        ElseIf lowerTitle.Contains("assignment") Then
            Return "fa fa-check"
        ElseIf lowerTitle.Contains("user") Or lowerTitle.Contains("management") Then
            Return "fa fa-users"
        ElseIf lowerTitle.Contains("gate") Or lowerTitle.Contains("pass") Then
            Return "fa fa-unlock-alt"
        ElseIf lowerTitle.Contains("integration") Then
            Return "fa fa-link"
        ElseIf lowerTitle.Contains("mapping") Then
            Return "fa fa-sitemap"
        ElseIf lowerTitle.Contains("general") Or lowerTitle.Contains("terms") Then
            Return "fa fa-cog"
        Else
            Return ""
        End If
    End Function
    Private Function IsCurrentPage(url As String) As Boolean
        If String.IsNullOrEmpty(url) Then Return False
        Dim p As String = ResolveUrl(url)
        Dim q As Integer = p.IndexOf("?"c)
        Dim nodePath As String = If(q >= 0, p.Substring(0, q), p)
        If Not String.Equals(nodePath, _currentPath, StringComparison.OrdinalIgnoreCase) Then
            Return False
        End If

        Dim requestStatus As String = If(Request.QueryString("Status"), "")
        If q < 0 Then
            ' The same page can back several menu entries (e.g. Pending PO vs Check PO Status).
            ' The entry without a Status filter only matches when no Status was requested.
            Return String.IsNullOrEmpty(requestStatus)
        End If

        Dim nodeStatus As String = ""
        For Each part As String In p.Substring(q + 1).Split("&"c)
            Dim kv() As String = part.Split("="c)
            If kv.Length = 2 AndAlso String.Equals(kv(0), "Status", StringComparison.OrdinalIgnoreCase) Then
                nodeStatus = kv(1)
            End If
        Next

        If nodeStatus <> "" Then
            Return String.Equals(nodeStatus, requestStatus, StringComparison.OrdinalIgnoreCase)
        End If
        ' Other query values (e.g. OperationMode=Add) do not change the active menu entry.
        Return True
    End Function

#End Region
#End Region

#Region "Procedure"
    Private Shared Function UppercaseFirst(value As String) As String
        Return CultureInfo.CurrentCulture.TextInfo.ToTitleCase(value.ToLower())
    End Function

    Private Sub loadStatupdata()
        If CVBO Is Nothing Then CVBO = New CatalogViewBO()
        Dim rst As New Result()
        Dim catalogTimer As Stopwatch = Stopwatch.StartNew()
        rst = CVBO.CatalogViewStartUpData()
        catalogTimer.Stop()
        AddServerTiming("catalog-startup", catalogTimer.Elapsed.TotalMilliseconds)
        If rst IsNot Nothing AndAlso rst.IsSuccessful AndAlso rst.ResultSet IsNot Nothing AndAlso rst.ResultSet.Tables.Count > 0 Then
            ddlList.DataSource = rst.ResultSet.Tables(0)
            ddlList.DataTextField = "Category_Name"
            ddlList.DataValueField = "Category_ID"
            ddlList.DataBind()
            ddlList.Items.Insert(0, New ListItem("---Select---", "0"))
        End If
    End Sub

    Private Sub AddServerTiming(metricName As String, elapsedMilliseconds As Double)
        If Context.User.Identity.IsAuthenticated AndAlso Request.QueryString("perftrace") = "1" Then
            Response.AppendHeader("Server-Timing", metricName & ";dur=" & elapsedMilliseconds.ToString("0.0", CultureInfo.InvariantCulture))
        End If
    End Sub
#End Region

#Region "Events"
    Sub LoginStatus_LoggingOut(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.LoginCancelEventArgs)
        HashooLogoutHelper.SignOutAndRedirect(Context, AntiXsrfTokenKey)
        e.Cancel = True
        Response.Redirect("~/login.aspx")
    End Sub

    ' NOTE: LoggedInMenu_MenuItemDataBound was removed. The old asp:Menu is gone and
    ' its rights check now lives in IsNodeAllowed() in the "Sidebar Menu" region above.

    Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
        Try
            Dim membershipTimer As Stopwatch = Stopwatch.StartNew()
            currentuser = Membership.GetUser(Context.User.Identity.Name)
            membershipTimer.Stop()
            AddServerTiming("membership-user", membershipTimer.Elapsed.TotalMilliseconds)

            'First, check for the existence of the Anti-XSS cookie
            Dim requestCookie = Request.Cookies(AntiXsrfTokenKey)
            Dim requestCookieGuidValue As Guid
            'If the CSRF cookie is found, parse the token from the cookie.
            'Then, set the global page variable and view state user
            'key. The global variable will be used to validate that it matches in the view state form field in the Page.PreLoad
            'method.
            If requestCookie IsNot Nothing AndAlso Guid.TryParse(requestCookie.Value, requestCookieGuidValue) Then
                'Set the global token variable so the cookie value can be
                'validated against the value in the view state form field in
                'the Page.PreLoad method.
                _antiXsrfTokenValue = requestCookie.Value

                'Set the view state user key, which will be validated by the
                'framework during each request
                Page.ViewStateUserKey = _antiXsrfTokenValue
            Else
                'Generate a new Anti-XSRF token
                _antiXsrfTokenValue = Guid.NewGuid().ToString("N")


                Page.ViewStateUserKey = _antiXsrfTokenValue

                Dim responseCookie = New HttpCookie(AntiXsrfTokenKey) With {
                    .HttpOnly = True,
                    .Value = _antiXsrfTokenValue
                }

                'If we are using SSL, the cookie should be set to secure to
                'prevent it from being sent over HTTP connections
                If FormsAuthentication.RequireSSL AndAlso Request.IsSecureConnection Then
                    responseCookie.Secure = True
                End If

                'Add the CSRF cookie to the response
                Response.Cookies.[Set](responseCookie)

            End If
            master_Page_PreLoad(sender, e)
        Catch ex As Exception
            'Response.Write(e.ToString())
            Response.Redirect("login.aspx")
        End Try


    End Sub
    Protected Sub master_Page_PreLoad(sender As Object, e As EventArgs)

        If Not IsPostBack Then

            Session(AntiXsrfTokenKey) = Page.ViewStateUserKey


            Session(AntiXsrfUserNameKey) = If(Context.User.Identity.Name, [String].Empty)

        Else

            If (Session(AntiXsrfTokenKey) <> _antiXsrfTokenValue Or Session(AntiXsrfUserNameKey) <> (If(Context.User.Identity.Name, [String].Empty))) Then
                If tokengenerated = False Then
                    Throw New InvalidOperationException("Validation of Anti-XSRF token failed.")
                    'Response.Redirect("~/login.aspx")
                Else
                    Response.Redirect("~/Dashboard.aspx")
                End If
            End If

        End If

    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Must run before content Page_Load (reports Convert.ToInt32 CompanyID/EmployeeID)
        EnsureSessionContext()
        EnsureUserRights()

        If Not IsPostBack AndAlso Context.User.Identity.IsAuthenticated Then
            Try
                CVBO = New CatalogViewBO()
                loadStatupdata()
            Catch
                ' Catalogue dropdown is optional — never break page load
            End Try
        ElseIf Context.User.Identity.IsAuthenticated Then
            If CVBO Is Nothing Then CVBO = New CatalogViewBO()
        End If

        'Try
        '    If AppUtility.SelectedCompanyID = 1 Then
        '        HyperLink1.Visible = True
        '        Image1.ImageUrl = "~/Images/newImageAssets/layout_01.png"

        '    Else
        '        'HyperLink2.Visible = False
        '        HyperLink1.Visible = True
        '        Image1.ImageUrl = "~/Images/newImageAssets/header_01.jpg"
        '        Image1.Width = "80"

        '    End If

        '    Dim blnLogin As Boolean = False
        '    Dim LoginBO As New LoginBusinessObject(UtilityMethods.GetConnectionStringByUserID(Context.User.Identity.Name))
        '    CVBO = New CatalogViewBO()
        '    Dim rst1 As Result = LoginBO.GetUserSessionId(Context.User.Identity.Name)
        '    Dim getusersession As String = rst1.ResultSet.Tables(0).Rows(0)(0).ToString()
        '    getusersession = CryptorEngine.Decrypt(getusersession, True)



        '    Dim UserSessionId As String = Request.Cookies("UserSessionId").Value
        '    If getusersession <> UserSessionId Then
        '        'UserIsAuthentic = False
        '        'Session.Clear()
        '        'Session.Abandon()
        '        'Session.RemoveAll()
        '        ''ScriptManager.RegisterStartupScript(Me.Page, Me.GetType, "click1", "alert('Someone is already logged in with same User ID or Your session may be expired, please try to re-login!')", True)
        '        'Response.Cookies("UserSessionId").Expires = DateTime.Now.AddMonths(-20)
        '        'Response.Cookies("ERPSystem.ASPXAUTH").Expires = DateTime.Now.AddMonths(-20)
        '        'Response.Cookies(AntiXsrfTokenKey).Value = String.Empty
        '        'Response.Cookies(AntiXsrfTokenKey).Expires = DateTime.Now.AddMonths(-20)
        '        'Response.Redirect("~/login.aspx")
        '        Dim userBOA As New LoginBusinessObject()
        '        Dim rst2 As Result = userBOA.GetUserRightsNew(HttpContext.Current.User.Identity.Name)
        '        If rst2.ResultSet.Tables(1).Rows(0)("UserType") = "S" Then
        '            'CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome <u> " + strEmpName + "</u>  to P2P <br/> Vendor Module"
        '            CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '            CType(LoginView3.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '            Dim userCom = LoginBO.GetUserCompaniesDetailData(HttpContext.Current.User.Identity.Name, AppUtility.SelectedCompanyID)
        '            Dim LinkLogout As HtmlAnchor
        '            LinkLogout = CType(Master.FindControl("viewprofile"), HtmlAnchor)
        '            LinkLogout.Attributes.Add("onclick", "return false;")
        '            If (userCom.ResultSet.Tables(0).Rows.Count > 1) Then
        '                LblCompanyName.Visible = True
        '                LinkCompany.Visible = True
        '                LblCompanyName.Text = "Switch to" + " " + userCom.ResultSet.Tables(1).Rows(0)(1) '"Hashwani Hotels Limited"
        '                txtCompany_ID.Text = userCom.ResultSet.Tables(1).Rows(0)(0)
        '                Session("Company_ID") = userCom.ResultSet.Tables(1).Rows(0)(0)
        '            End If
        '            'lblUsrName.Text = strEmpName
        '        Else
        '            'CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome <u> " + strEmpName + " </u>  to P2P <br/> Buyer Module"
        '            CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '            CType(LoginView3.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '            Dim userCom = LoginBO.GetUserCompaniesDetailData(HttpContext.Current.User.Identity.Name, AppUtility.SelectedCompanyID)

        '            If (userCom.ResultSet.Tables(0).Rows.Count > 1) Then
        '                LblCompanyName.Visible = True
        '                LinkCompany.Visible = True
        '                LblCompanyName.Text = "Switch to" + " " + userCom.ResultSet.Tables(1).Rows(0)(1) '"Hashwani Hotels Limited"
        '                txtCompany_ID.Text = userCom.ResultSet.Tables(1).Rows(0)(0)
        '                Session("Company_ID") = userCom.ResultSet.Tables(1).Rows(0)(0)
        '            End If
        '            'lblUsrName.Text = strEmpName
        '        End If
        '        Exit Sub

        '    Else
        '        UserIsAuthentic = True
        '        If Not Page.IsPostBack Then
        '            Me.Page.Title = "..:: Procure-To-Pay ::.."
        '            If Not LoginView2 Is Nothing Then
        '                If Context.User.Identity.IsAuthenticated Then
        '                    loadStatupdata()

        '                    Dim userBOA As New LoginBusinessObject()
        '                    Dim rst2 As Result = userBOA.GetUserRightsNew(HttpContext.Current.User.Identity.Name)
        '                    If rst2.IsSuccessful Then

        '                        If rst2.ResultSet.Tables(0).Rows.Count > 0 Then
        '                            Dim strEmpName As String


        '                            strEmpName = rst2.ResultSet.Tables(1).Rows(0)(0).ToString()

        '                            strEmpName = UppercaseFirst(strEmpName)


        '                            If rst2.ResultSet.Tables(1).Rows(0)("UserType") = "S" Then
        '                                'CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome <u> " + strEmpName + "</u>  to P2P <br/> Vendor Module"
        '                                CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '                                CType(LoginView3.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '                                viewProfile.Attributes.Add("style", "display:none;")

        '                                'lblUsrName.Text = strEmpName
        '                            Else
        '                                'CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome <u> " + strEmpName + " </u>  to P2P <br/> Buyer Module"
        '                                CType(LoginView2.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '                                CType(LoginView3.FindControl("lblLoginEmployeeName"), Label).Text = "Welcome " + HttpContext.Current.User.Identity.Name
        '                                'lblUsrName.Text = strEmpName
        '                            End If
        '                        End If

        '                        'Added By Ahmer, Check If User haven't change password till 45 Days?
        '                        Dim Days As Integer = ConfigurationManager.AppSettings("PasswordExpiryDays")
        '                        Dim LastPassChangeDate As Date = currentuser.LastPasswordChangedDate.Date
        '                        Dim PasswordExpiry As Integer = (DateTime.Now.Date - LastPassChangeDate).TotalDays

        '                        If PasswordExpiry = Days Or PasswordExpiry > Days Then
        '                            Dim path As String = HttpContext.Current.Request.Url.AbsolutePath
        '                            ScriptManager.RegisterClientScriptBlock(Me.Page, Me.GetType, "click1", "alert('Your password has expired! You must change your password.')", True)
        '                            If path <> "/Users/changepassword.aspx" Then
        '                                Response.Redirect("~/Users/changepassword.aspx")
        '                            End If
        '                        End If
        '                        If HttpContext.Current.Session("forceRouttoChangePassword") = Nothing Then
        '                            Dim LoginBO1 As New LoginBusinessObject()
        '                            Dim rstPassValidate As Result
        '                            rstPassValidate = LoginBO1.ValidateIs_Pass_Reset(Context.User.Identity.Name)
        '                            HttpContext.Current.Session("forceRouttoChangePassword") = IIf(rstPassValidate.ResultSet.Tables(0).Rows(0)(0).ToString() = "False", 0, 1)
        '                        End If

        '                        If HttpContext.Current.Session("forceRouttoChangePassword") = "1" Then
        '                            Dim path As String = HttpContext.Current.Request.Url.AbsolutePath
        '                            ScriptManager.RegisterClientScriptBlock(Me.Page, Me.GetType, "click1", "alert('Your password has expired! You must change your password.')", True)
        '                            If path <> "/Users/changepassword.aspx" Then
        '                                Response.Redirect("~/Users/changepassword.aspx")
        '                            End If
        '                        End If


        '                    End If

        '                    If Session("SecurityUserRights") Is Nothing Then
        '                        Session("UserName") = HttpContext.Current.User.Identity.Name
        '                        'Dim blnLogin As Boolean = False
        '                        Dim userBO As New LoginBusinessObject()
        '                        Dim rst As Result
        '                        rst = userBO.GetUserRightsNew(HttpContext.Current.User.Identity.Name)
        '                        If rst.IsSuccessful Then
        '                            If rst.ResultSet.Tables(0).Rows.Count > 0 Then
        '                                Session("SecurityUserRights") = rst.ResultSet.Tables(0)
        '                                blnLogin = True
        '                            Else
        '                                blnLogin = False
        '                            End If
        '                        End If
        '                        If blnLogin = False Then
        '                            Response.Write("<Script Language=JavaScript>alert('Access restricted or your session has expired!')</Script>")
        '                            Exit Sub
        '                        End If
        '                    End If
        '                    Me.FillCatalogView()
        '                End If
        '            End If

        '            Dim userCom = LoginBO.GetUserCompaniesDetailData(HttpContext.Current.User.Identity.Name, AppUtility.SelectedCompanyID)

        '            If (userCom.ResultSet.Tables(0).Rows.Count > 1) Then
        '                LblCompanyName.Visible = True
        '                LinkCompany.Visible = True
        '                LblCompanyName.Text = "Switch to" + " " + userCom.ResultSet.Tables(1).Rows(0)(1) '"Hashwani Hotels Limited"
        '                txtCompany_ID.Text = userCom.ResultSet.Tables(1).Rows(0)(0)
        '                Session("Company_ID") = userCom.ResultSet.Tables(1).Rows(0)(0)
        '            End If
        '            If AppUtility.SelectedCompanyID = String.Empty Then
        '                FormsAuthentication.RedirectToLoginPage()
        '            End If
        '            'Dim ddlCompany As DropDownList = CType(LoginView2.FindControl("ddlCompany"), DropDownList)
        '            If ddlCompany.Items.Count = 0 Then
        '                Dim CUBO As New CompanyUserBusinessObject(ConfigurationManager.ConnectionStrings("MembershipConnectionString").ConnectionString)
        '                Dim rstUser As New Result
        '                rstUser = CUBO.GetUserCompaniesData(HttpContext.Current.User.Identity.Name)
        '                If rstUser.IsSuccessful Then
        '                    ddlCompany.DataSource = rstUser.ResultSet.Tables(0)
        '                    ddlCompany.DataTextField = "CompanyName"
        '                    ddlCompany.DataValueField = "CompanyID"
        '                    ddlCompany.DataBind()
        '                    ddlCompany.SelectedValue = AppUtility.SelectedCompanyID
        '                End If
        '            End If


        '        End If
        '    End If
        'Catch ex As Exception
        '    Alert.Show(ex.ToString())

        'End Try
    End Sub

    Protected Sub ddlList_SelectedIndexChanged(sender As Object, e As EventArgs)
        Me.FillCatalogView()
    End Sub

    Protected Sub FillCatalogView()
        If CVBO Is Nothing Then CVBO = New CatalogViewBO()
        Dim value As Integer = 0
        Integer.TryParse(ddlList.SelectedValue, value)
        Dim employee_id As Integer = AppUtility.GetEmployeeID
        Dim rst = CVBO.CatalogViewGETITEMS(value, employee_id)
        If rst IsNot Nothing AndAlso rst.IsSuccessful AndAlso rst.ResultSet IsNot Nothing AndAlso rst.ResultSet.Tables.Count > 0 Then
            rptddllist.DataSource = rst.ResultSet.Tables(0)
            rptddllist.DataBind()
        Else
            rptddllist.DataSource = Nothing
            rptddllist.DataBind()
        End If
    End Sub

    Protected Sub ddlCompany_SelectedIndexChanged(sender As Object, e As System.EventArgs)
        Dim ddlCompany As DropDownList = CType(sender, DropDownList)
        Dim selectedCompanyId As Integer
        If Integer.TryParse(ddlCompany.SelectedValue, selectedCompanyId) Then
            UserProfileInfo.GetProfile.SetConnectionStringByCompanyID(selectedCompanyId)
            AppUtility.SelectedCompanyID = selectedCompanyId.ToString()
            UserProfileInfo.GetProfile.CompanyID = selectedCompanyId
            sessionContextCompanyId = selectedCompanyId
        End If
        Response.Redirect("~/Dashboard.aspx")
    End Sub
#End Region


End Class
