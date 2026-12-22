<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Login.aspx.vb" Inherits="Login" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Src="~/UserControls/ucLogin.ascx" TagName="ucLogin" TagPrefix="asp1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>.::: Procure-To-Pay :::.</title>
    <link href="~/App_Themes/Main/CSS/new-gui.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="Scripts/jquery-1.7.2.min.js"></script>
    <style type="text/css">
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            overflow-x: hidden;
        }

        .login-main-container {
            display: flex;
            min-height: 100vh;
            width: 100%;
        }

        /* Left Side - Welcome Section with Background Image */
        .left-welcome-section {
            flex: 1;
            background: url('./App_Themes/Main/SliderImages/PC_Hotel.jpg') center/cover;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px;
        }

        .left-welcome-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(44, 62, 80, 0.75);
            z-index: 1;
        }

        .welcome-content {
            position: relative;
            z-index: 2;
            max-width: 700px;
            color: white;
        }

        .welcome-content h1 {
            font-size: 3rem;
            font-weight: 400;
            margin-bottom: 50px;
            line-height: 1.2;
        }

        .welcome-content h1 .welcome-text {
            color: white;
            font-weight: 500;
        }

        .welcome-content h1 .highlight {
            color: #5dade2;
            font-weight: 600;
        }

        .welcome-content ul {
            list-style: none;
            margin-top: 40px;
        }

        .welcome-content ul li {
            font-size: 1.15rem;
            margin: 25px 0;
            padding-left: 35px;
            position: relative;
            line-height: 1.6;
            color: white;
        }

        .welcome-content ul li::before {
            content: '●';
            position: absolute;
            left: 0;
            color: #5dade2;
            font-size: 1.3rem;
        }

        /* Right Side - Login Panel WITH CURVED EDGE */
        .right-login-section {
            width: 520px;
            background: white;
            display: flex;
            flex-direction: column;
            position: relative;
            border-radius: 250px 0 0 250px;
            box-shadow: -10px 0 30px rgba(0, 0, 0, 0.2);
        }

        .login-panel-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            padding: 50px 45px;
        }

        .login-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .login-logo {
            margin-bottom: 30px;
        }

        .login-logo img {
            max-width: 200px;
            height: auto;
        }

        .login-title {
            font-size: 1.75rem;
            color: #2c3e50;
            margin: 0;
            font-weight: 400;
        }

        .AHUsercontrol {
            flex: 1;
        }

        /* Contact Section at Bottom of Right Panel */
        .contact-section-right {
            border-top: 1px solid #e8e8e8;
            padding: 30px 45px;
            background: #fafafa;
        }

        .contact-section-right h4 {
            color: #2c3e50;
            font-size: 1rem;
            margin-bottom: 15px;
            font-weight: 600;
            text-align: center;
        }

        .contact-list {
            margin: 0;
            padding: 0;
            list-style: none;
        }

        .contact-list li {
            color: #555;
            font-size: 0.95rem;
            margin: 8px 0;
            text-align: center;
        }

        .contact-list li strong {
            color: #2c3e50;
            font-weight: 600;
        }

        .contact-list li a {
            color: #0066b2;
            text-decoration: none;
        }

        .contact-list li a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .login-main-container {
                flex-direction: column;
            }

            .left-welcome-section {
                min-height: 50vh;
                padding: 40px 30px;
            }

            .welcome-content h1 {
                font-size: 2.5rem;
            }

            .right-login-section {
                width: 100%;
            }
        }

        @media (max-width: 768px) {
            .left-welcome-section {
                padding: 30px 20px;
            }

            .welcome-content h1 {
                font-size: 2rem;
            }

            .welcome-content ul li {
                font-size: 1rem;
            }

            .login-panel-wrapper {
                padding: 30px 25px;
            }

            .contact-section-right {
                padding: 20px 25px;
            }
        }

        /* Loader */
        .AHLoaderWrapper {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.95);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .AHLoader {
            border: 5px solid #f3f3f3;
            border-top: 5px solid #0066b2;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="AHLoaderWrapper">
        <div class="AHLoader"></div>
    </div>

    <form id="mainForm" runat="server">
        <asp:ToolkitScriptManager ID="tsmMain" runat="server"></asp:ToolkitScriptManager>

        <!-- Main Login Container -->
        <div class="login-main-container">
            <!-- Left Welcome Section -->
            <div class="left-welcome-section">
                <div class="welcome-content">
                    <h1><span class="welcome-text">Welcome to</span> <span class="highlight">PSL P2P</span></h1>
                    <ul>
                        <li>Contribute positively to the communities we operate in.</li>
                        <li>Customer First & Honesty of Purpose.</li>
                        <li>Teamwork, Excellence, Meritocracy.</li>
                        <li>Most innovative and fastest growing hotel in targeted businesses.</li>
                    </ul>
                </div>
            </div>

            <!-- Right Login Panel - STRAIGHT EDGE -->
            <div class="right-login-section">
                <div class="login-panel-wrapper">
                    <div class="login-header">
                        <div class="login-logo">
                             <asp:Image ID="imglogo" runat="server" ImageUrl="~/images/newimageassets/Hashoo Hotels Pvt Ltd.png" Height="110px" Width="99px" />
                        </div>
                        <h3 class="login-title">Sign in</h3>
                    </div>

                    <div class="AHUsercontrol">
                        <asp1:ucLogin ID="ucLogin" runat="server" />
                        <div class="AHFooter">
                            
                        </div>
                    </div>
                </div>

                <!-- Contact Section at Bottom of Right Panel -->
                <div class="contact-section-right">
                    <h4>For further assistance please contact:</h4>
                    <ul class="contact-list">
                        <li>Islamabad: <strong>051-4573238-41</strong></li>
                        <li>Karachi: <strong>021-32271841-4</strong></li>
                        <li>Lahore: <strong>042-36311848</strong></li>
                        <li>Email: <a href="mailto:support.tejari@zahdangroup.com">support.tejari@zahdangroup.com</a></li>
                    </ul>
                </div>
            </div>
        </div>

    </form>

    <script type="text/javascript">
        $(window).load(function () {
            // PAGE IS FULLY LOADED - FADE OUT LOADER
            $('.AHLoaderWrapper').fadeOut();
        });
    </script>
</body>
</html>
