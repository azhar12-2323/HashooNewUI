<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Dashboard" Theme="Main" %>


<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2c3e50;
            --accent-color: #e74c3c;
            --success-color: #2ecc71;
            --warning-color: #f39c12;
            --info-color: #9b59b6;
            --receipt-color: #16a085;
            --light-bg: #f8f9fa;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);	
            --initiator-color: #3498db;
            --approver-color: #2ecc71;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
        }
        
        /* Main content offset to clear the master page's fixed 280px sidebar */
        .main-content {
            padding: 20px;
            margin-left: 280px;
        }
        
        @media (max-width: 991.98px) {
            .main-content {
                margin-left: 0;
            }
        }
        
        .search-bar {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
            margin-bottom: 20px;
        }
        
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
        }
        
        .card-header.card-header-initiator {
            background-color: #3498db !important;
            color: #ffffff !important;
            border-radius: 10px 10px 0 0 !important;
            font-weight: 600;
            padding: 10px 16px;
            display: flex !important;
            align-items: center;
            justify-content: space-between;
        }

        .card-header.card-header-initiator .header-title {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9rem;
            white-space: nowrap;
            color: #ffffff;
        }

        .card-header.card-header-initiator .header-title i {
            color: #ffffff;
        }

        select.header-filter-select,
        .header-filter-select {
            color: #212529 !important;
            background-color: #ffffff !important;
            border: none !important;
            border-radius: 6px !important;
            font-size: 0.82rem !important;
            font-weight: 500 !important;
            padding: 5px 10px !important;
            width: auto !important;
            max-width: 190px;
            min-width: 150px;
            cursor: pointer;
            box-shadow: 0 1px 4px rgba(0,0,0,0.18);
            outline: none;
            flex-shrink: 0;
        }

        select.header-filter-select:focus {
            box-shadow: 0 0 0 3px rgba(255,255,255,0.45) !important;
            outline: none !important;
        }

        select.header-filter-select option {
            color: #212529 !important;
            background-color: #ffffff !important;
        }

        #activityLoader {
            display: none;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 36px 0;
            font-size: 0.92rem;
            font-weight: 500;
            color: #3498db;
        }

        #activityLoader .ld-ring {
            display: inline-block;
            width: 28px;
            height: 28px;
            border: 3px solid #d0e8f8;
            border-top-color: #3498db;
            border-radius: 50%;
            animation: ld-spin 0.7s linear infinite;
        }

        @keyframes ld-spin {
            to { transform: rotate(360deg); }
        }

        .table thead.activity-thead th {
            background-color: #3498db !important;
            color: #ffffff !important;
            font-weight: 600;
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 10px 12px;
            border: none;
            white-space: nowrap;
        }

        .table.activity-table tbody tr:hover {
            background-color: #f0f7ff;
        }

        .table.activity-table td {
            vertical-align: middle;
            font-size: 0.88rem;
            padding: 10px 12px;
        }
        
        .card-header-approver {
            background-color: var(--approver-color) !important;
            color: white !important;
            border-radius: 10px 10px 0 0 !important;
            font-weight: 600;
            padding: 10px 16px;
            display: flex !important;
            align-items: center;
            gap: 8px;
        }
        
        .quick-action-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8eb 100%);
        }
        
        .quick-action-item {
            padding: 15px;
            border-radius: 8px;
            background-color: white;
            margin-bottom: 10px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .quick-action-item:hover {
            background-color: var(--primary-color);
            color: white;
            transform: translateX(5px);
        }
        
        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .badge-pending {
            background-color: #f39c12;
            color: white;
        }
        
        .badge-approved {
            background-color: #2ecc71;
            color: white;
        }
        
        .badge-rejected {
            background-color: var(--accent-color);
            color: white;
        }
        
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .user-profile {
            display: flex;
            align-items: center;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
        }
        
        .role-badge {
            padding: 3px 8px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }
        
        .badge-initiator {
            background-color: var(--initiator-color);
            color: white;
        }
        
        .badge-approver {
            background-color: var(--approver-color);
            color: white;
        }
        
        /* Hidden by default */
        .approver-content, .initiator-content, .analytics-content {
            display: none;
        }
        
        /* Show based on role */
        .show-approver .approver-content {
            display: block;
        }
        
        .show-initiator .initiator-content {
            display: block;
        }
        
        .show-analytics .analytics-content {
            display: block;
        }
        
        /* Dashboard content shown by default */
        .dashboard-content {
            display: block;
        }
        
        .role-switcher {
            margin-bottom: 20px;
            background: white;
            padding: 10px;
            border-radius: 8px;
            box-shadow: var(--card-shadow);
        }
        
        /* Chart containers */
        .chart-container {
            position: relative;
            height: 300px;
            margin: 15px;
        }
        
        .small-chart-container {
            position: relative;
            height: 250px;
            margin: 15px;
        }
        
        /* Analytics Dashboard Styles */
        .dashboard-container {
            max-width: 1600px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .dashboard-header-analytics {
            background: linear-gradient(90deg, var(--secondary-color) 0%, var(--primary-color) 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: var(--card-shadow);
        }
        
        .role-tabs {
            display: flex;
            background: white;
            border-radius: 10px;
            overflow-x: auto;
            margin-bottom: 20px;
            box-shadow: var(--card-shadow);
        }
        
        .role-tab {
            padding: 15px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            border-bottom: 4px solid transparent;
            white-space: nowrap;
            flex-shrink: 0;
        }
        
        .role-tab.active {
            background-color: var(--light-bg);
            border-bottom: 4px solid var(--primary-color);
            font-weight: 600;
        }
        
        .role-tab:hover:not(.active) {
            background-color: #eaeaea;
        }
        
        .analytics-dashboard-content {
            display: none;
            animation: fadeIn 0.5s ease-out;
        }
        
        .analytics-dashboard-content.active {
            display: block;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .card-header-creator {
            background-color: var(--primary-color);
            color: white;
            padding: 12px 20px;
            font-weight: 600;
            border-radius: 10px 10px 0 0 !important;
        }
        
        .card-header-approver {
            background-color: var(--success-color);
            color: white;
            padding: 12px 20px;
            font-weight: 600;
            border-radius: 10px 10px 0 0 !important;
        }
        
        .card-header-manager {
            background-color: var(--info-color);
            color: white;
            padding: 12px 20px;
            font-weight: 600;
            border-radius: 10px 10px 0 0 !important;
        }
        
        .card-header-prcreator {
            background-color: var(--warning-color);
            color: white;
            padding: 12px 20px;
            font-weight: 600;
            border-radius: 10px 10px 0 0 !important;
        }
        
        .card-header-receipt {
            background-color: var(--receipt-color);
            color: white;
            padding: 12px 20px;
            font-weight: 600;
            border-radius: 10px 10px 0 0 !important;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }
        
        @media (max-width: 768px) {
            .stats-grid {
                grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
            }
        }
        
        .stat-card {
            background: white;
            border-radius: 8px;
            padding: 15px;
            text-align: center;
            box-shadow: var(--card-shadow);
            transition: all 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
        }
        
        .stat-value {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 10px 0;
            color: var(--secondary-color);
        }
        
        .stat-label {
            font-size: 0.9rem;
            color: #666;
        }
        
        .table-responsive {
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .table th {
            background-color: var(--secondary-color);
            color: white;
        }
        
        .progress {
            height: 10px;
            border-radius: 5px;
        }
        
        .kpi-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .kpi-good {
            background-color: #e8f5e9;
            color: #2e7d32;
        }
        
        .kpi-warning {
            background-color: #fff8e1;
            color: #f57c00;
        }
        
        .kpi-poor {
            background-color: #ffebee;
            color: #c62828;
        }
        
        .upcoming-deliveries {
            max-height: 300px;
            overflow-y: auto;
        }
        
        .delivery-item {
            padding: 10px 15px;
            border-bottom: 1px solid #eee;
            transition: background-color 0.3s;
        }
        
        .delivery-item:hover {
            background-color: #f5f5f5;
        }
        
        .delivery-item:last-child {
            border-bottom: none;
        }
        
        @media (max-width: 1200px) {
            .role-tabs {
                overflow-x: auto;
            }
        }

        /* Spend Overview Section */
        .spend-overview {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
            margin-bottom: 20px;
        }

        .spend-overview h5 {
            margin-bottom: 20px;
            color: var(--secondary-color);
            font-weight: 600;
        }

        .spend-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .spend-stat {
            text-align: center;
            padding: 15px;
            border-radius: 8px;
            background: var(--light-bg);
        }

        .spend-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--secondary-color);
            margin: 10px 0;
        }

        .spend-label {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 5px;
        }

        .spend-desc {
            font-size: 0.8rem;
            color: #999;
        }
        
        /* Enhanced Report Popup Styles */
        .report-popup {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
            border-radius: 16px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.25);
            z-index: 1100;
            width: 90%;
            max-width: 1000px;
            max-height: 85vh;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .report-popup.active {
            display: flex;
            flex-direction: column;
            animation: fadeInUp 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        
        .report-popup-header {
            background: linear-gradient(135deg, var(--secondary-color) 0%, var(--primary-color) 100%);
            color: white;
            padding: 25px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .report-popup-header-content {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .report-popup-header i {
            font-size: 1.8rem;
            background: rgba(255, 255, 255, 0.2);
            padding: 12px;
            border-radius: 12px;
        }
        
        .report-popup-header h2 {
            margin: 0;
            font-weight: 700;
            font-size: 1.8rem;
        }
        
        .report-popup-header p {
            margin: 5px 0 0 0;
            opacity: 0.9;
            font-size: 0.95rem;
        }
        
        .report-popup-body {
            padding: 0;
            flex: 1;
            display: flex;
            overflow: hidden;
        }
        
        .report-categories {
            width: 280px;
            background: #f8f9fa;
            border-right: 1px solid #e9ecef;
            padding: 20px 0;
            overflow-y: auto;
        }
        
        .report-category-item {
            padding: 15px 25px;
            cursor: pointer;
            transition: all 0.3s;
            border-left: 4px solid transparent;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .report-category-item:hover {
            background: rgba(52, 152, 219, 0.05);
        }
        
        .report-category-item.active {
            background: rgba(52, 152, 219, 0.1);
            border-left: 4px solid var(--primary-color);
            color: var(--primary-color);
            font-weight: 600;
        }
        
        .report-category-item i {
            width: 20px;
            text-align: center;
            font-size: 1.1rem;
        }
        
        .report-content {
            flex: 1;
            padding: 25px 30px;
            overflow-y: auto;
            background: white;
        }
        
        .report-section {
            display: none;
            animation: fadeIn 0.3s ease;
        }
        
        .report-section.active {
            display: block;
        }
        
        .report-section h3 {
            color: var(--secondary-color);
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e9ecef;
            font-weight: 600;
        }
        
        .report-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 15px;
        }
        
        .report-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
            transition: all 0.3s;
            border: 1px solid #f1f3f4;
            cursor: pointer;
        }
        
        .report-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            border-color: var(--primary-color);
        }
        
        .report-card-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }
        
        .report-card-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--primary-color), #5dade2);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.1rem;
        }
        
        .report-card-title {
            font-weight: 600;
            color: var(--secondary-color);
            margin: 0;
        }
        
        .report-card-desc {
            color: #6c757d;
            font-size: 0.9rem;
            margin: 0;
            line-height: 1.5;
        }
        
        .report-sub-list {
            margin-top: 15px;
            padding-left: 0;
            list-style: none;
        }
        
        .report-sub-list li {
            padding: 8px 0;
            border-bottom: 1px solid #f8f9fa;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }
        
        .report-sub-list li:before {
            content: "•";
            color: var(--primary-color);
            font-weight: bold;
        }
        
        .report-sub-list li:hover {
            color: var(--primary-color);
            transform: translateX(5px);
        }
        
        .report-sub-list li:last-child {
            border-bottom: none;
        }
        
        .popup-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(5px);
            z-index: 1099;
        }
        
        .popup-overlay.active {
            display: block;
        }
        
        .report-close-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .report-close-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: rotate(90deg);
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translate(-50%, -40%);
            }
            to {
                opacity: 1;
                transform: translate(-50%, -50%);
            }
        }
        
        /* PR Form Styles */
        .pr-form-content {
            display: none;
            animation: fadeIn 0.5s ease-out;
        }
        
        .pr-form-content.active {
            display: block;
        }
        
        /* Form Styles from Purchase Request Form UI */
        .form-container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
            overflow: hidden;
        }
        
        .form-header {
            background: linear-gradient(135deg, var(--secondary-color) 0%, var(--primary-color) 100%);
            color: white;
            padding: 20px 30px;
        }
        
        .form-header h1 {
            margin: 0;
            font-weight: 600;
            font-size: 1.8rem;
        }
        
        .form-header p {
            margin: 5px 0 0 0;
            opacity: 0.9;
        }
        
        .form-body {
            padding: 30px;
        }
        
        .section-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            border: 1px solid #e9ecef;
        }
        
        .section-header {
            background-color: var(--light-bg);
            padding: 15px 20px;
            border-bottom: 1px solid #e9ecef;
            font-weight: 600;
            color: var(--secondary-color);
            display: flex;
            align-items: center;
        }
        
        .section-header i {
            margin-right: 10px;
            color: var(--primary-color);
        }
        
        .section-body {
            padding: 20px;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--secondary-color);
            margin-bottom: 8px;
        }
        
        .required:after {
            content: " *";
            color: var(--accent-color);
        }
        
        .form-control, .form-select {
            border-radius: 6px;
            padding: 10px 15px;
            border: 1px solid #ddd;
            transition: all 0.3s;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
        }
        
        .search-box {
            position: relative;
        }
        
        .search-box .form-control {
            padding-left: 45px;
        }
        
        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        
        .info-text {
            font-size: 0.85rem;
            color: #6c757d;
            margin-top: 5px;
        }
        
        .form-footer {
            background-color: var(--light-bg);
            padding: 20px 30px;
            border-top: 1px solid #e9ecef;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .mandatory-note {
            font-size: 0.9rem;
            color: #6c757d;
        }
        
        .mandatory-note span {
            color: var(--accent-color);
        }
        
        .table th {
            background-color: var(--secondary-color);
            color: white;
            font-weight: 600;
            border: none;
            padding: 12px 15px;
        }
        
        .table td {
            padding: 12px 15px;
            vertical-align: middle;
        }
        
        .table tbody tr:hover {
            background-color: rgba(0, 0, 0, 0.02);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            padding: 10px 20px;
            font-weight: 600;
            border-radius: 6px;
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
            border-color: #2980b9;
        }
        
        .btn-outline-secondary {
            border-radius: 6px;
            padding: 10px 20px;
            font-weight: 500;
        }
        
        /* Back to Dashboard Button */
        .back-to-dashboard {
            position: fixed;
            top: 70px;
            left: 300px;
            z-index: 1000;
            background-color: white;
            border-radius: 50px;
            padding: 10px 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            color: var(--secondary-color);
            transition: all 0.3s;
        }
        
        .back-to-dashboard:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.2);
            text-decoration: none;
            color: var(--primary-color);
        }
        
        @media (max-width: 768px) {
            .form-body {
                padding: 20px;
            }
            
            .form-footer {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
            
            .btn-group {
                width: 100%;
            }
            
            .btn-group .btn {
                flex: 1;
            }
            
            .back-to-dashboard {
                top: 70px;
                left: 10px;
                padding: 8px 15px;
                font-size: 0.9rem;
            }
        }
        
        @media (max-width: 768px) {
            .dashboard-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .user-profile {
                margin-top: 10px;
            }
            
            .role-switcher {
                text-align: center;
            }
            
            .role-switcher .btn {
                margin-bottom: 5px;
                width: 100%;
            }
            
            .chart-container, .small-chart-container {
                height: 250px;
                margin: 10px 0;
            }
            
            .table th, .table td {
                padding: 8px 4px;
                font-size: 0.85rem;
            }
            
            .table .btn {
                padding: 4px 8px;
                font-size: 0.8rem;
            }
            
            .card-body .row.text-center .col-md-6 {
                margin-bottom: 10px;
            }
            
            .spend-stats {
                grid-template-columns: 1fr;
            }
            
            .dashboard-container {
                padding: 10px;
            }
            
            .dashboard-header-analytics h1 {
                font-size: 1.5rem;
            }
            
            .report-popup {
                width: 95%;
                height: 90vh;
                flex-direction: column;
            }
            
            .report-popup-body {
                flex-direction: column;
            }
            
            .report-categories {
                width: 100%;
                border-right: none;
                border-bottom: 1px solid #e9ecef;
                padding: 15px 0;
                overflow-x: auto;
                display: flex;
            }
            
            .report-category-item {
                flex: 0 0 auto;
                padding: 12px 20px;
                border-left: none;
                border-bottom: 3px solid transparent;
            }
            
            .report-category-item.active {
                border-left: none;
                border-bottom: 3px solid var(--primary-color);
            }
            
            .report-content {
                padding: 20px;
            }
            
            .report-grid {
                grid-template-columns: 1fr;
            }
            
            .report-popup-header {
                padding: 20px;
            }
            
            .report-popup-header h2 {
                font-size: 1.5rem;
            }
        }
        
        @media (max-width: 576px) {
            .main-content {
                padding: 10px;
            }
            
            .card-header {
                padding: 10px 15px;
                font-size: 0.9rem;
            }
            
            .stat-value {
                font-size: 1.5rem;
            }
            
            .role-tab {
                padding: 10px 15px;
                font-size: 0.9rem;
            }
        }

        /* Custom scroll for pending approvals table */
        .pending-approvals-scroll {
            max-height: 300px;
            overflow-y: auto;
        }

        /* Enhanced My Requisitions UI */
        .summary-cards {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
        }
        .summary-card {
            flex: 1;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            padding: 20px;
            color: white;
            display: flex;
            align-items: center;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .summary-card:first-child {
            background: linear-gradient(135deg, #3498db, #5dade2);
        }
        .summary-card:last-child {
            background: linear-gradient(135deg, #f39c12, #f1c40f);
        }
        .summary-card:hover {
            transform: translateY(-5px);
        }
        .summary-icon {
            font-size: 3rem;
            margin-right: 15px;
            opacity: 0.8;
        }
        .summary-content h4 {
            margin: 0;
            font-size: 1rem;
            font-weight: 400;
            opacity: 0.9;
        }
        .summary-content .summary-number {
            font-size: 2.5rem;
            font-weight: 700;
            line-height: 1.2;
        }

        .transactions-table {
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .transactions-table .table {
            margin-bottom: 0;
        }
        .transactions-table .table th {
            background-color: #2c3e50;
            color: white;
            font-weight: 600;
            border: none;
            padding: 15px;
        }
        .transactions-table .table td {
            padding: 12px 15px;
            vertical-align: middle;
            border-bottom: 1px solid #edf2f7;
        }
        .transactions-table .table tbody tr {
            transition: background-color 0.2s;
        }
        .transactions-table .table tbody tr:hover {
            background-color: #f8fafc;
        }
        .transaction-type {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .transaction-type i {
            width: 28px;
            height: 28px;
            background: #e9ecef;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #2c3e50;
            font-size: 0.9rem;
        }
        .badge-count {
            background-color: #f39c12;
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .badge-count.dash {
            background-color: #e9ecef;
            color: #6c757d;
        }
        a.badge-count.badge-link {
            display: inline-block;
            text-decoration: none;
            cursor: pointer;
            transition: background-color 0.2s, transform 0.1s, box-shadow 0.2s;
        }
        a.badge-count.badge-link:hover {
            background-color: #e67e22;
            color: white;
            text-decoration: none;
            transform: scale(1.08);
            box-shadow: 0 3px 8px rgba(243,156,18,0.45);
        }
        .btn-view {
            border-radius: 20px;
            padding: 4px 12px;
            font-size: 0.85rem;
            border-color: #3498db;
            color: #3498db;
        }
        .btn-view:hover {
            background-color: #3498db;
            color: white;
        }
        .btn-view i {
            margin-right: 4px;
        }
        .btn-action-sm {
            padding: 3px 10px !important;
            font-size: 0.75rem !important;
            font-weight: 600 !important;
            border-radius: 4px !important;
            line-height: 1.4 !important;
        }
        .pa-btn {
            display: inline-block;
            padding: 5px 14px;
            font-size: 0.75rem;
            font-weight: 700;
            border-radius: 50px;
            line-height: 1.5;
            text-decoration: none !important;
            text-align: center;
            cursor: pointer;
            border: none;
            letter-spacing: 0.03em;
            transition: background-color 0.18s, box-shadow 0.18s, transform 0.12s;
        }
        .pa-btn:hover { transform: translateY(-1px); text-decoration: none !important; }
        .pa-btn-approve {
            background-color: #1a9e5c;
            color: #fff !important;
            box-shadow: 0 3px 8px rgba(26,158,92,0.35);
        }
        .pa-btn-approve:hover {
            background-color: #157a47;
            box-shadow: 0 5px 12px rgba(26,158,92,0.45);
            color: #fff !important;
        }
        .pa-btn-reject {
            background-color: #e02444;
            color: #fff !important;
            box-shadow: 0 3px 8px rgba(224,36,68,0.35);
        }
        .pa-btn-reject:hover {
            background-color: #b81d37;
            box-shadow: 0 5px 12px rgba(224,36,68,0.45);
            color: #fff !important;
        }
        .pending-approvals-scroll table td { vertical-align: middle; font-size: 0.85rem; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="BodyContentPlaceHolder" runat="server">
<div id="dashboardWrapper" class="show-approver">
    <!-- Report Popup -->
    <div class="popup-overlay" id="reportOverlay"></div>
    

    <div class="main-content">
        <!-- Back to Dashboard Button (shown only in PR form view) -->
        <a href="#" class="back-to-dashboard" onclick="showDashboard()" style="display: none;" id="backToDashboard">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
        
     
        
        <!-- P2P Dashboard Content (Default) -->
        <div class="dashboard-content" id="dashboardContent">
           
            
            <!-- Spend Overview Section -->
            <div class="spend-overview">
                <h2><i class="fas fa-chart-pie"></i> Spend Overview</h2>
                <div class="spend-stats">
                    <div class="spend-stat">
                        <div class="spend-label">Total Annual Spend</div>
                        <div class="spend-value"><asp:Literal ID="litAnnualSpend" runat="server" Text="-"></asp:Literal></div>
                    </div>
                    <div class="spend-stat">
                        <div class="spend-label">Catalogue Spend</div>
                        <div class="spend-value"><asp:Literal ID="litCatalogueSpend" runat="server" Text="-"></asp:Literal></div>
                    </div>
                    <div class="spend-stat">
                        <div class="spend-label">Non-Catalogue Spend</div>
                        <div class="spend-value"><asp:Literal ID="litNonCatalogueSpend" runat="server" Text="-"></asp:Literal></div>
                    </div>
                    <div class="spend-stat">
                        <div class="spend-label">OPEX Spend</div>
                        <div class="spend-value"><asp:Literal ID="litOpexSpend" runat="server" Text="-"></asp:Literal></div>
                    </div>
                    <div class="spend-stat">
                        <div class="spend-label">CAPEX Spend</div>
                        <div class="spend-value"><asp:Literal ID="litCapexSpend" runat="server" Text="-"></asp:Literal></div>
                    </div>
                </div>
            </div>
            
            <!-- INITIATOR DASHBOARD CONTENT (Enhanced My Requisitions + new chart) -->
            <div class="initiator-content">
             
                <!-- New Annual Spend by PR Type card for Initiator -->
                
                <div class="row mt-3">
                    <div class="col-md-12">
                        <div class="card">
                            <div class="card-header card-header-initiator">
                                <i class="fas fa-history"></i> My Pending List &amp; Activity
                                <small style="font-weight:400; opacity:0.85; margin-left:6px;">(Last 10 Transactions)</small>
                            </div>
                            <div class="card-body">
                                <div class="d-flex align-items-center mb-3" style="gap:10px;">
                                    <i class="fas fa-filter" style="color:#3498db;"></i>
                                    <label class="mb-0 fw-semibold text-muted" style="white-space:nowrap; font-size:0.87rem;">Filter by Type:</label>
                                    <asp:DropDownList ID="ddlRecentTypeFilter" runat="server"
                                        CssClass="form-select form-select-sm"
                                        style="max-width:220px; color:#212529;"
                                        AutoPostBack="true" OnSelectedIndexChanged="ddlRecentTypeFilter_SelectedIndexChanged">
                                        <asp:ListItem Value="PendingPR" Selected="True">Pending PR / PO</asp:ListItem>
                                        <asp:ListItem Value="MyPR">My PR(s)</asp:ListItem>
                                        <asp:ListItem Value="HistoryPR">PR Approval History</asp:ListItem>
                                        <asp:ListItem Value="HistoryPO">PO Approval History</asp:ListItem>
                                        <asp:ListItem Value="PendingRec">Pending Receipt Note</asp:ListItem>
                                        <asp:ListItem Value="PendingIR">Pending Issue Request</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div id="activityLoader">
                                    <span class="ld-ring"></span>
                                    <span>Loading, please wait...</span>
                                </div>
                                <asp:UpdatePanel ID="upRecentActivity" runat="server" UpdateMode="Conditional">
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlRecentTypeFilter" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                    <ContentTemplate>

                                        <%-- === PENDING PR / PO: full 9-column table === --%>
                                        <asp:Panel ID="pnlPendingPR" runat="server" Visible="true">
                                            <div class="table-responsive">
                                                <table class="table activity-table mb-0" style="font-size:0.82rem;">
                                                    <thead class="activity-thead">
                                                        <tr>
                                                            <th>PR ID</th>
                                                            <th>PR Type</th>
                                                            <th>Prepared By</th>
                                                            <th>Required For Department</th>
                                                            <th>Subject</th>
                                                            <th>Sent By</th>
                                                            <th style="text-align:right;">Total Price</th>
                                                            <th>Pending Action</th>
                                                            <th>Received On</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <asp:Repeater ID="rptPendingPR" runat="server">
                                                            <ItemTemplate>
                                                                <tr>
                                                                    <td>
                                                                        <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&SentTo=" + Page.User.Identity.Name + "&AMRID=" + Eval("AMRID") %>' target="_blank" style="color:#3498db; font-weight:600;">
                                                                            <%# Eval("TransactionID") %>
                                                                        </a>
                                                                    </td>
                                                                    <td><%# Eval("PRType") %></td>
                                                                    <td><%# Eval("PreparedBy") %></td>
                                                                    <td><%# Eval("Department") %></td>
                                                                    <td><%# Eval("Subject") %></td>
                                                                    <td><%# Eval("SentBy") %></td>
                                                                    <td style="text-align:right;"><%# string.Format("{0:N0}", Eval("TotalPrice")) %></td>
                                                                    <td><span class="badge bg-warning text-dark"><%# Eval("PendingAction") %></span></td>
                                                                    <td><%# Eval("ReceivedOn") %></td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <asp:Panel runat="server" Visible='<%# rptPendingPR.Items.Count == 0 %>'>
                                                                    <tr><td colspan="9" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No pending PR / PO found.</td></tr>
                                                                </asp:Panel>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </asp:Panel>

                                        <%-- === MY PR(s): full 8-column table === --%>
                                        <asp:Panel ID="pnlMyPR" runat="server" Visible="false">
                                            <div class="table-responsive">
                                                <table class="table activity-table mb-0" style="font-size:0.82rem;">
                                                    <thead class="activity-thead">
                                                        <tr>
                                                            <th>PR ID</th>
                                                            <th>PR Type</th>
                                                            <th>Prepared By</th>
                                                            <th>Required For Department</th>
                                                            <th>Subject</th>
                                                            <th>Pending At</th>
                                                            <th>Pending Action</th>
                                                            <th>Sent On</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <asp:Repeater ID="rptMyPR" runat="server">
                                                            <ItemTemplate>
                                                                <tr>
                                                                    <td>
                                                                        <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&AMRTransactionID=" + Eval("TransactionID") %>' target="_blank" style="color:#3498db; font-weight:600;">
                                                                            <%# Eval("TransactionID") %>
                                                                        </a>
                                                                    </td>
                                                                    <td><%# Eval("PRType") %></td>
                                                                    <td><%# Eval("PreparedBy") %></td>
                                                                    <td><%# Eval("Department") %></td>
                                                                    <td><%# Eval("Subject") %></td>
                                                                    <td><%# Eval("PendingAt") %></td>
                                                                    <td><span class="badge bg-warning text-dark"><%# Eval("PendingAction") %></span></td>
                                                                    <td><%# Eval("SentOn") %></td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <asp:Panel runat="server" Visible='<%# rptMyPR.Items.Count == 0 %>'>
                                                                    <tr><td colspan="8" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No PR(s) found.</td></tr>
                                                                </asp:Panel>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </asp:Panel>

                                        <%-- === PR/PO APPROVAL HISTORY: 6-column table === --%>
                                        <asp:Panel ID="pnlHistory" runat="server" Visible="false">
                                            <div class="table-responsive">
                                                <table class="table activity-table mb-0" style="font-size:0.82rem;">
                                                    <thead class="activity-thead">
                                                        <tr>
                                                            <th>PR ID</th>
                                                            <th>Property</th>
                                                            <th>Request For Department</th>
                                                            <th style="text-align:right;">Total Price</th>
                                                            <th>Approval Status</th>
                                                            <th>Approval Date</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <asp:Repeater ID="rptHistory" runat="server">
                                                            <ItemTemplate>
                                                                <tr>
                                                                    <td>
                                                                        <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&AMRTransactionID=" + Eval("TransactionID") %>' target="_blank" style="color:#3498db; font-weight:600;">
                                                                            <%# Eval("TransactionID") %>
                                                                        </a>
                                                                    </td>
                                                                    <td><%# Eval("Property") %></td>
                                                                    <td><%# Eval("Department") %></td>
                                                                    <td style="text-align:right;"><%# string.Format("{0:N0}", Eval("TotalPrice")) %></td>
                                                                    <td>
                                                                        <span class='<%# Eval("ApprovalStatus").ToString().ToLower() == "approved" ? "badge bg-success" : Eval("ApprovalStatus").ToString().ToLower() == "disapproved" ? "badge bg-danger" : "badge bg-warning text-dark" %>'>
                                                                            <%# Eval("ApprovalStatus") %>
                                                                        </span>
                                                                    </td>
                                                                    <td><%# Eval("ApprovalDate") %></td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <asp:Panel runat="server" Visible='<%# rptHistory.Items.Count == 0 %>'>
                                                                    <tr><td colspan="6" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No approval history found.</td></tr>
                                                                </asp:Panel>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </asp:Panel>

                                        <%-- === OTHER FILTERS: standard 4-column table === --%>
                                        <asp:Panel ID="pnlStandardActivity" runat="server" Visible="false">
                                            <div class="table-responsive">
                                                <table class="table activity-table mb-0">
                                                    <thead class="activity-thead">
                                                        <tr>
                                                            <th><asp:Literal ID="litColDate"   runat="server" Text="Date" /></th>
                                                            <th><asp:Literal ID="litColRef"    runat="server" Text="Reference" /></th>
                                                            <th><asp:Literal ID="litColStatus" runat="server" Text="Status" /></th>
                                                            <th><asp:Literal ID="litColAmount" runat="server" Text="Amount" /></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <asp:Repeater ID="rptRecentActivity" runat="server">
                                                            <ItemTemplate>
                                                                <tr>
                                                                    <td><%# Eval("Date") %></td>
                                                                    <td><%# Eval("TransactionID") %></td>
                                                                    <td><span class="badge bg-warning text-dark"><%# Eval("Status") %></span></td>
                                                                    <td><%# string.Format("{0:N0}", Eval("Amount")) %></td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <asp:Panel runat="server" Visible='<%# rptRecentActivity.Items.Count == 0 %>'>
                                                                    <tr><td colspan="4" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No records found.</td></tr>
                                                                </asp:Panel>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </asp:Panel>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- APPROVER DASHBOARD CONTENT -->
            <div class="approver-content">
                <!-- My Requisitions card -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="card">
                            <div class="card-header card-header-approver">
                                <i class="fas fa-chart-line"></i> My Requisitions
                            </div>
                            <div class="card-body">
                                <div class="summary-cards">
                                    <div class="summary-card">
                                        <div class="summary-icon">
                                            <i class="fas fa-file-alt"></i>
                                        </div>
                                        <div class="summary-content">
                                            <h4>PRs Awaiting Approval</h4>
                                            <div class="summary-number"><asp:Literal ID="litAwaitingApproval" runat="server" Text="-" /></div>
                                        </div>
                                    </div>
                                    <div class="summary-card">
                                        <div class="summary-icon">
                                            <i class="fas fa-hourglass-half"></i>
                                        </div>
                                        <div class="summary-content">
                                            <h4>PRs Rejected</h4>
                                            <div class="summary-number"><asp:Literal ID="litRejectedPR" runat="server" Text="-" /></div>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Dynamic transaction table -->
                                <h1 class="mb-3">My Transactions</h1>
                                <div class="transactions-table">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>Transaction Type</th>
                                                <th>Pending Your Action</th>
                                                <th>Pending Next Level</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptApproverTransactions" runat="server">
                                                <ItemTemplate>
                                                    <tr>
                                                        <td class="transaction-type"><%# Eval("Transaction_Name") %></td>
                                                        <td>
                                                            <%# Convert.ToInt32(Eval("Count")) == 0
                                                                ? "<span class='badge-count dash'>-</span>"
                                                                : "<a href='" + ResolveUrl(GetTxnUrl(Eval("Transaction_Name"), "pending")) + "' class='badge-count badge-link' title='View pending items'>" + Eval("Count") + "</a>" %>
                                                        </td>
                                                        <td>
                                                            <%# Convert.ToInt32(Eval("Pending_Next_Level_Action")) == 0
                                                                ? "<span class='badge-count dash'>-</span>"
                                                                : "<a href='" + ResolveUrl(GetTxnUrl(Eval("Transaction_Name"), "nextlevel")) + "' class='badge-count badge-link' title='View next level items'>" + Eval("Pending_Next_Level_Action") + "</a>" %>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Panel runat="server" Visible='<%# rptApproverTransactions.Items.Count == 0 %>'>
                                                        <tr><td colspan="3" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No transactions found.</td></tr>
                                                    </asp:Panel>
                                                </FooterTemplate>
                                            </asp:Repeater>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Existing approver content (pending approvals and monthly trend) -->
                <div class="row mt-3">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header card-header-approver" style="background-color:#2ecc71 !important; color:#fff !important; border-radius:10px 10px 0 0 !important; font-weight:600; padding:10px 16px;">
                                <i class="fas fa-tasks"></i> Pending Approvals
                            </div>
                            <div class="card-body">
                                <div class="alert alert-info">
                                    <i class="fas fa-info-circle"></i> You have <strong><asp:Literal ID="litPendingCount" runat="server" Text="0" /></strong> items waiting for your approval.
                                </div>
                                <!-- Scrollable table wrapper -->
                                <div class="pending-approvals-scroll">
                                    <table class="table table-hover">
                                        <thead>
                                            <tr>
                                                <th>Type</th>
                                                <th>ID</th>
                                                <th>Requestor</th>
                                                <th>Date</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptPendingApprovals" runat="server">
                                                <ItemTemplate>
                                                    <tr>
                                                        <td><%# Eval("PRType") %></td>
                                                        <td>
                                                            <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&SentTo=" + Page.User.Identity.Name + "&AMRID=" + Eval("AMRID") %>' target="_blank" style="color:#3498db;font-weight:600;">
                                                                <%# Eval("TransactionID") %>
                                                            </a>
                                                        </td>
                                                        <td><%# Eval("PreparedBy") %></td>
                                                        <td><%# Eval("ReceivedOn") %></td>
                                                        <td style="white-space:nowrap;">
                                                            <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&SentTo=" + Page.User.Identity.Name + "&AMRID=" + Eval("AMRID") + "&Action=Approve" %>' target="_blank" class="pa-btn pa-btn-approve"><i class="fas fa-check me-1"></i>Approve</a>
                                                            <a href='<%# "Procurement/Transaction/AdministrativeMaterialRequestBS.aspx?OperationMode=Edit&SentTo=" + Page.User.Identity.Name + "&AMRID=" + Eval("AMRID") + "&Action=Reject" %>'  target="_blank" class="pa-btn pa-btn-reject"><i class="fas fa-times me-1"></i>Reject</a>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Panel runat="server" Visible='<%# rptPendingApprovals.Items.Count == 0 %>'>
                                                        <tr><td colspan="5" class="text-center text-muted py-3"><i class="fas fa-inbox"></i> No pending approvals found.</td></tr>
                                                    </asp:Panel>
                                                </FooterTemplate>
                                            </asp:Repeater>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header card-header-approver" style="background-color:#2ecc71 !important; color:#fff !important; border-radius:10px 10px 0 0 !important; font-weight:600; padding:10px 16px;">
                                <i class="fas fa-chart-line"></i> Yearly Approval Trend
                            </div>
                            <div class="card-body">
                                <asp:HiddenField ID="hfApprovalTrend" runat="server" Value="[]" />
                                <div class="small-chart-container">
                                    <canvas id="monthlyApprovalChartApprover"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Approval Statistics section removed -->
            </div>
        </div>
        
        <!-- Analytics Dashboard Content (Fully restored, with renamed tab) -->
        <div class="analytics-content">
            <div class="dashboard-container">
                <div class="dashboard-header-analytics">
                    <h1><i class="fas fa-chart-line"></i> Procurement Analytics Dashboard</h1>
                    <p class="mb-0">Comprehensive view of procurement metrics and performance indicators</p>
                </div>
                
                <div class="role-tabs">
                    <!-- Changed "Creator Level" to "PO Creator Level" -->
                    <div class="role-tab active" data-role="creator">
                        <i class="fas fa-user-edit"></i> PO Creator Level
                    </div>
                    <div class="role-tab" data-role="prcreator">
                        <i class="fas fa-file-alt"></i> PR Creator Level
                    </div>
                    <div class="role-tab" data-role="receipt">
                        <i class="fas fa-receipt"></i> Receipt Creator
                    </div>
                    <div class="role-tab" data-role="approver">
                        <i class="fas fa-user-check"></i> Approver Level
                    </div>
                    <div class="role-tab" data-role="manager">
                        <i class="fas fa-user-tie"></i> Material Manager
                    </div>
                </div>
                
                <!-- Creator Level Dashboard (content unchanged) -->
                <div class="analytics-dashboard-content active" id="creator-dashboard">
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-label">Total Annual Spend</div>
                            <div class="stat-value">$8.4B</div>
                            <div class="stat-desc">FY 2023-24</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Catalogue Spend</div>
                            <div class="stat-value">$3.2B</div>
                            <div class="stat-desc">38% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Non-Catalogue Spend</div>
                            <div class="stat-value">$5.2B</div>
                            <div class="stat-desc">62% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">OPEX Spend</div>
                            <div class="stat-value">$6.7B</div>
                            <div class="stat-desc">80% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">CAPEX Spend</div>
                            <div class="stat-value">$1.7B</div>
                            <div class="stat-desc">20% of total</div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-creator">
                                    <i class="fas fa-chart-pie"></i> Annual Spend by PR Type
                                </div>
                                <div class="card-body">
                                    <div class="chart-container">
                                        <canvas id="prTypeChart"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-creator">
                                    <i class="fas fa-shopping-cart"></i> Catalogue vs Non-Catalogue Spend
                                </div>
                                <div class="card-body">
                                    <div class="chart-container">
                                        <canvas id="catalogueChart"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-creator">
                                    <i class="fas fa-money-bill-wave"></i> OPEX vs CAPEX Spend
                                </div>
                                <div class="card-body">
                                    <div class="chart-container">
                                        <canvas id="opexCapexChartCreator"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-creator">
                                    <i class="fas fa-truck"></i> Upcoming Deliveries (Next 7 Days)
                                </div>
                                <div class="card-body">
                                    <div class="upcoming-deliveries">
                                        <div class="delivery-item">
                                            <div class="d-flex justify-content-between">
                                                <strong>PO-2023-1001</strong>
                                                <span class="badge bg-warning">Tomorrow</span>
                                            </div>
                                            <div>Supplier: Murree Brewery Co. Ltd.</div>
                                            <div>Value: $2,450,000</div>
                                        </div>
                                        <div class="delivery-item">
                                            <div class="d-flex justify-content-between">
                                                <strong>PO-2023-1025</strong>
                                                <span class="badge bg-info">In 2 days</span>
                                            </div>
                                            <div>Supplier: K&N's Foods (Pvt) Limited</div>
                                            <div>Value: $1,780,500</div>
                                        </div>
                                        <div class="delivery-item">
                                            <div class="d-flex justify-content-between">
                                                <strong>PO-2023-1089</strong>
                                                <span class="badge bg-info">In 3 days</span>
                                            </div>
                                            <div>Supplier: Nestle Pakistan Limited</div>
                                            <div>Value: $3,125,000</div>
                                        </div>
                                        <div class="delivery-item">
                                            <div class="d-flex justify-content-between">
                                                <strong>PO-2023-1124</strong>
                                                <span class="badge bg-info">In 5 days</span>
                                            </div>
                                            <div>Supplier: M.H ENTERPRISES</div>
                                            <div>Value: $4,250,000</div>
                                        </div>
                                        <div class="delivery-item">
                                            <div class="d-flex justify-content-between">
                                                <strong>PO-2023-1156</strong>
                                                <span class="badge bg-info">In 6 days</span>
                                            </div>
                                            <div>Supplier: Attack Petroleum Limited</div>
                                            <div>Value: $1,950,000</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- New row for POs Pending Supplier Approval -->
                    <div class="row mt-3">
                        <div class="col-md-12">
                            <div class="card">
                                <div class="card-header card-header-creator">
                                    <i class="fas fa-clock"></i> POs Pending Supplier Approval
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-hover">
                                            <thead>
                                                <tr>
                                                    <th>PO ID</th>
                                                    <th>Supplier</th>
                                                    <th>Value</th>
                                                    <th>Days Pending</th>
                                                    <th>Status</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td>PO-2023-2012</td>
                                                    <td>ABC Suppliers Ltd.</td>
                                                    <td>$125,000</td>
                                                    <td>5</td>
                                                    <td><span class="badge bg-warning">Pending</span></td>
                                                </tr>
                                                <tr>
                                                    <td>PO-2023-1987</td>
                                                    <td>Global Trade Inc.</td>
                                                    <td>$78,500</td>
                                                    <td>3</td>
                                                    <td><span class="badge bg-warning">Pending</span></td>
                                                </tr>
                                                <tr>
                                                    <td>PO-2023-1943</td>
                                                    <td>Tech Distributors</td>
                                                    <td>$210,000</td>
                                                    <td>7</td>
                                                    <td><span class="badge bg-danger">Overdue</span></td>
                                                </tr>
                                                <tr>
                                                    <td>PO-2023-1901</td>
                                                    <td>Office Solutions Co.</td>
                                                    <td>$42,300</td>
                                                    <td>2</td>
                                                    <td><span class="badge bg-warning">Pending</span></td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- PR Creator Level Dashboard -->
                <div class="analytics-dashboard-content" id="prcreator-dashboard">
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-label">Total Annual Spend</div>
                            <div class="stat-value">$8.4B</div>
                            <div class="stat-desc">FY 2023-24</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Catalogue Spend</div>
                            <div class="stat-value">$3.2B</div>
                            <div class="stat-desc">38% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Non-Catalogue Spend</div>
                            <div class="stat-value">$5.2B</div>
                            <div class="stat-desc">62% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">OPEX Spend</div>
                            <div class="stat-value">$6.7B</div>
                            <div class="stat-desc">80% of total</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">CAPEX Spend</div>
                            <div class="stat-value">$1.7B</div>
                            <div class="stat-desc">20% of total</div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-prcreator">
                                    <i class="fas fa-chart-pie"></i> Annual Spend by PR Type
                                </div>
                                <div class="card-body">
                                    <div class="chart-container">
                                        <canvas id="prTypeChartPR"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="card">
                                <div class="card-header card-header-prcreator">
                                    <i class="fas fa-shopping-cart"></i> Catalogue vs Non-Catalogue Spend
                                </div>
                                <div class="card-body">
                                    <div class="chart-container">
                                        <canvas id="catalogueChartPR"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
             
                </div>
                
                <!-- Receipt Creator Level Dashboard -->
      
                
                <!-- Approver Level Dashboard -->
        
                
                    
            
                
        </div>
        
        <!-- PR Form Content (Fully restored) -->
     
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            showDashboard();
        });
        
        function showDashboard() {
            var wrapper = document.getElementById('dashboardWrapper');
            wrapper.classList.remove('show-analytics');
            wrapper.classList.add('show-initiator');
            document.querySelector('.dashboard-content').style.display = 'block';
            document.querySelector('.analytics-content').style.display = 'none';
            document.querySelector('.pr-form-content').style.display = 'none';
            document.getElementById('dashboardHeader').style.display = 'flex';
            document.getElementById('backToDashboard').style.display = 'none';
            
            if (!window.chartsInitialized) {
                initializeAllCharts();
                window.chartsInitialized = true;
            }
        }
        
        function showCreatePRForm() {
            document.querySelector('.dashboard-content').style.display = 'none';
            document.querySelector('.analytics-content').style.display = 'none';
            document.querySelector('.pr-form-content').style.display = 'block';
            document.getElementById('dashboardHeader').style.display = 'none';
            document.getElementById('backToDashboard').style.display = 'flex';
        }
        
        function showAnalytics() {
            var wrapper = document.getElementById('dashboardWrapper');
            wrapper.classList.remove('show-initiator', 'show-approver');
            wrapper.classList.add('show-analytics');
            document.querySelector('.dashboard-content').style.display = 'none';
            document.querySelector('.analytics-content').style.display = 'block';
            document.querySelector('.pr-form-content').style.display = 'none';
            document.getElementById('dashboardHeader').style.display = 'flex';
            document.getElementById('backToDashboard').style.display = 'none';
            
            if (!window.analyticsChartsInitialized) {
                initializeAnalyticsRoleTabs();
                window.analyticsChartsInitialized = true;
            }
        }
        
        
        
        function showReportPopup() {
            document.getElementById('reportPopup').classList.add('active');
            document.getElementById('reportOverlay').classList.add('active');
        }
        
        function closeReportPopup() {
            document.getElementById('reportPopup').classList.remove('active');
            document.getElementById('reportOverlay').classList.remove('active');
        }
        
        document.getElementById('reportOverlay').addEventListener('click', closeReportPopup);
        
        function initializeReportCategories() {
            const categoryItems = document.querySelectorAll('.report-category-item');
            categoryItems.forEach(item => {
                item.addEventListener('click', function() {
                    categoryItems.forEach(i => i.classList.remove('active'));
                    this.classList.add('active');
                    document.querySelectorAll('.report-section').forEach(section => {
                        section.classList.remove('active');
                });
            const category = this.getAttribute('data-category');
            document.getElementById(`${category}-section`).classList.add('active');
        });
        });
        }
        
        function initializeAnalyticsRoleTabs() {
            document.querySelectorAll('.role-tab').forEach(tab => {
                tab.addEventListener('click', function() {
                    document.querySelectorAll('.role-tab').forEach(t => t.classList.remove('active'));
                    this.classList.add('active');
                    document.querySelectorAll('.analytics-dashboard-content').forEach(content => {
                        content.classList.remove('active');
                });
            const role = this.getAttribute('data-role');
            document.getElementById(`${role}-dashboard`).classList.add('active');
        });
        });
        }
        
        function initializeAllCharts() {
            // Helper to safely create chart
            function createChart(id, config) {
                const canvas = document.getElementById(id);
                if (canvas) {
                    return new Chart(canvas.getContext('2d'), config);
                }
                return null;
            }
            
            // Monthly Approval Trend for Approver - dynamic data from server
            var approvalTrendData = JSON.parse(document.getElementById('<%= hfApprovalTrend.ClientID %>').value || '[]');
            createChart('monthlyApprovalChartApprover', {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                    datasets: [{
                        label: 'Approvals',
                        data: approvalTrendData,
                        backgroundColor: 'rgba(46, 204, 113, 0.2)',
                        borderColor: 'rgba(46, 204, 113, 1)',
                        borderWidth: 2,
                        tension: 0.3,
                        fill: true
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: { y: { beginAtZero: true, title: { display: true, text: 'Number of Approvals' } } }
                }
            });
            
            // OPEX vs CAPEX for Creator
            createChart('opexCapexChartCreator', {
                type: 'pie',
                data: {
                    labels: ['OPEX', 'CAPEX'],
                    datasets: [{
                        data: [6700, 1700],
                        backgroundColor: ['rgba(52,152,219,0.7)', 'rgba(231,76,60,0.7)'],
                        borderColor: ['rgba(52,152,219,1)', 'rgba(231,76,60,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // PR Type Chart for Creator
            createChart('prTypeChart', {
                type: 'bar',
                data: {
                    labels: ['Normal', 'Urgent', 'Emergency', 'Market List', 'CER', 'Petty Cash'],
                    datasets: [{
                        label: 'Spend Value (M)',
                        data: [1466.78, 72.18, 10.86, 138.74, 10.59, 0.0015],
                        backgroundColor: ['rgba(52,152,219,0.7)','rgba(46,204,113,0.7)','rgba(231,76,60,0.7)','rgba(155,89,182,0.7)','rgba(241,196,15,0.7)','rgba(230,126,34,0.7)'],
                        borderColor: ['rgba(52,152,219,1)','rgba(46,204,113,1)','rgba(231,76,60,1)','rgba(155,89,182,1)','rgba(241,196,15,1)','rgba(230,126,34,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Amount ($ Million)' } } } }
            });
            
            // Catalogue vs Non-Catalogue
            createChart('catalogueChart', {
                type: 'doughnut',
                data: {
                    labels: ['Catalogue', 'Non-Catalogue'],
                    datasets: [{
                        data: [3241.51, 5156.74],
                        backgroundColor: ['rgba(52,152,219,0.7)', 'rgba(46,204,113,0.7)'],
                        borderColor: ['rgba(52,152,219,1)', 'rgba(46,204,113,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // PR Type Chart for PR Creator
            createChart('prTypeChartPR', {
                type: 'bar',
                data: {
                    labels: ['Normal', 'Urgent', 'Emergency', 'Market List', 'CER', 'Petty Cash'],
                    datasets: [{
                        label: 'Spend Value (M)',
                        data: [1466.78, 72.18, 10.86, 138.74, 10.59, 0.0015],
                        backgroundColor: ['rgba(52,152,219,0.7)','rgba(46,204,113,0.7)','rgba(231,76,60,0.7)','rgba(155,89,182,0.7)','rgba(241,196,15,0.7)','rgba(230,126,34,0.7)'],
                        borderColor: ['rgba(52,152,219,1)','rgba(46,204,113,1)','rgba(231,76,60,1)','rgba(155,89,182,1)','rgba(241,196,15,1)','rgba(230,126,34,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Amount ($ Million)' } } } }
            });
            
            // Catalogue vs Non-Catalogue for PR Creator
            createChart('catalogueChartPR', {
                type: 'doughnut',
                data: {
                    labels: ['Catalogue', 'Non-Catalogue'],
                    datasets: [{
                        data: [3241.51, 5156.74],
                        backgroundColor: ['rgba(52,152,219,0.7)', 'rgba(46,204,113,0.7)'],
                        borderColor: ['rgba(52,152,219,1)', 'rgba(46,204,113,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // OPEX vs CAPEX for PR Creator
            createChart('opexCapexChartPR', {
                type: 'pie',
                data: {
                    labels: ['OPEX', 'CAPEX'],
                    datasets: [{
                        data: [6700, 1700],
                        backgroundColor: ['rgba(52,152,219,0.7)', 'rgba(231,76,60,0.7)'],
                        borderColor: ['rgba(52,152,219,1)', 'rgba(231,76,60,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // PR Status Chart
            createChart('prStatusChart', {
                type: 'doughnut',
                data: {
                    labels: ['Approved', 'Pending', 'Rejected', 'Draft'],
                    datasets: [{
                        data: [1245, 87, 42, 56],
                        backgroundColor: ['rgba(46,204,113,0.7)', 'rgba(241,196,15,0.7)', 'rgba(231,76,60,0.7)', 'rgba(52,152,219,0.7)'],
                        borderColor: ['rgba(46,204,113,1)', 'rgba(241,196,15,1)', 'rgba(231,76,60,1)', 'rgba(52,152,219,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // Receipt by PO Type
            createChart('receiptByPOTypeChart', {
                type: 'bar',
                data: {
                    labels: ['Normal', 'Urgent', 'Emergency', 'Market List'],
                    datasets: [{
                        label: 'Receipt Count',
                        data: [1850, 342, 128, 138],
                        backgroundColor: 'rgba(22,160,133,0.7)',
                        borderColor: 'rgba(22,160,133,1)',
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Number of Receipts' } } } }
            });
            
            // Monthly Receipt Trend
            createChart('monthlyReceiptChart', {
                type: 'line',
                data: {
                    labels: ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'],
                    datasets: [{
                        label: 'Receipts',
                        data: [180,195,210,198,225,240,260,280,275,290,305,320],
                        backgroundColor: 'rgba(22,160,133,0.2)',
                        borderColor: 'rgba(22,160,133,1)',
                        borderWidth: 2,
                        tension: 0.3,
                        fill: true
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Number of Receipts' } } } }
            });
            
            // Receipt Category Chart
            createChart('receiptCategoryChart', {
                type: 'pie',
                data: {
                    labels: ['Food','Beverage','Engineering','General','Other'],
                    datasets: [{
                        data: [1050,620,380,280,128],
                        backgroundColor: ['rgba(231,76,60,0.7)','rgba(46,204,113,0.7)','rgba(52,152,219,0.7)','rgba(241,196,15,0.7)','rgba(155,89,182,0.7)'],
                        borderColor: ['rgba(231,76,60,1)','rgba(46,204,113,1)','rgba(52,152,219,1)','rgba(241,196,15,1)','rgba(155,89,182,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
            });
            
            // Over Group Chart for Approver
            createChart('overGroupChart', {
                type: 'bar',
                data: {
                    labels: ['Food','Engineering','General','Beverage','Other'],
                    datasets: [{
                        label: 'Spend Value (M)',
                        data: [4156.06,1389.47,1216.07,1042.73,593.92],
                        backgroundColor: 'rgba(46,204,113,0.7)',
                        borderColor: 'rgba(46,204,113,1)',
                        borderWidth: 1
                    }]
                },
                options: { indexAxis: 'y', responsive: true, maintainAspectRatio: false, scales: { x: { beginAtZero: true, title: { display: true, text: 'Amount ($ Million)' } } } }
            });
            
            // Manager Over Group
            createChart('managerOverGroupChart', {
                type: 'bar',
                data: {
                    labels: ['Food','Engineering','General','Beverage','Other'],
                    datasets: [{
                        label: 'Spend Value (M)',
                        data: [4156.06,1389.47,1216.07,1042.73,593.92],
                        backgroundColor: 'rgba(155,89,182,0.7)',
                        borderColor: 'rgba(155,89,182,1)',
                        borderWidth: 1
                    }]
                },
                options: { indexAxis: 'y', responsive: true, maintainAspectRatio: false, scales: { x: { beginAtZero: true, title: { display: true, text: 'Amount ($ Million)' } } } }
            });
            
            // Buyer Workload
            createChart('buyerWorkloadChart', {
                type: 'bar',
                data: {
                    labels: ['Hammad Abbasi','Raja Babur Khan','Manzoor Hussain','Dost Muhammad'],
                    datasets: [
                        { label: 'PRs Pending', data: [35,28,15,9], backgroundColor: 'rgba(231,76,60,0.7)', borderColor: 'rgba(231,76,60,1)', borderWidth: 1 },
                        { label: 'POs Created', data: [3679,1271,257,46], backgroundColor: 'rgba(46,204,113,0.7)', borderColor: 'rgba(46,204,113,1)', borderWidth: 1 }
                    ]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Count' } } } }
            });

            // Annual Spend by PR Type - values from server
            <%--var prTypeData = [
                parseFloat(document.getElementById('<%= hfNormal.ClientID %>').value)    || 0,
                parseFloat(document.getElementById('<%= hfUrgent.ClientID %>').value)    || 0,
                parseFloat(document.getElementById('<%= hfEmergency.ClientID %>').value) || 0,
                parseFloat(document.getElementById('<%= hfMarketList.ClientID %>').value)|| 0,
                parseFloat(document.getElementById('<%= hfCER.ClientID %>').value)       || 0,
                parseFloat(document.getElementById('<%= hfPettyCash.ClientID %>').value) || 0
            ];--%>
            createChart('prTypeChartInitiator', {
                type: 'bar',
                data: {
                    labels: ['Normal', 'Urgent', 'Emergency', 'Market List', 'CER', 'Petty Cash'],
                    datasets: [{
                        label: 'Spend Value (M)',
                        data: prTypeData,
                        backgroundColor: ['rgba(52,152,219,0.7)','rgba(46,204,113,0.7)','rgba(231,76,60,0.7)','rgba(155,89,182,0.7)','rgba(241,196,15,0.7)','rgba(230,126,34,0.7)'],
                        borderColor: ['rgba(52,152,219,1)','rgba(46,204,113,1)','rgba(231,76,60,1)','rgba(155,89,182,1)','rgba(241,196,15,1)','rgba(230,126,34,1)'],
                        borderWidth: 1
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false, scales: { y: { beginAtZero: true, title: { display: true, text: 'Amount (Million)' } } } }
            });
        }
        
        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            initializeAnalyticsRoleTabs();
            initializeReportCategories();
            initializeAllCharts();
            window.chartsInitialized = true;
        });

        // Activity loader — fires on UpdatePanel async postback
        Sys.WebForms.PageRequestManager.getInstance().add_beginRequest(function(sender, args) {
            var srcID = args.get_postBackElement().id;
            var ddlID = '<%= ddlRecentTypeFilter.ClientID %>';
            if (srcID === ddlID) {
                var loader  = document.getElementById('activityLoader');
                var panel   = document.getElementById('<%= upRecentActivity.ClientID %>');
                if (loader)  { loader.style.display  = 'flex'; }
                if (panel)   { panel.style.visibility = 'hidden'; panel.style.height = '0'; panel.style.overflow = 'hidden'; }
            }
        });

        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function(sender, args) {
            var loader = document.getElementById('activityLoader');
            var panel  = document.getElementById('<%= upRecentActivity.ClientID %>');
            if (loader) { loader.style.display = 'none'; }
            if (panel)  { panel.style.visibility = ''; panel.style.height = ''; panel.style.overflow = ''; }
        });
    </script>
</div>
</asp:Content>