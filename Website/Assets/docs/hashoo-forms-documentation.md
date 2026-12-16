# Hashoo ERP - Standardized Form System Documentation

## Overview
This document provides guidance on using the centralized CSS and JavaScript system for consistent form styling across the Hashoo ERP application.

## Files Created
1. **CSS**: `/Assets/css/hashoo-forms-standard.css` - Centralized styling
2. **JavaScript**: `/Assets/js/hashoo-forms-standard.js` - Centralized functionality
3. **Master Page**: Updated `MasterPage.master` to include these files

## How to Use

### 1. Basic Page Structure
```html
<%@ Page Language="C#" MasterPageFile="~/MasterPageBS.master" ... %>

<asp:Content ID="Content1" ContentPlaceHolderID="BodyContentPlaceHolder" runat="Server">
    <!-- Main Content Container -->
    <div class="hashoo-main-content">
        <div class="hashoo-container">
            <!-- Page Header -->
            <div class="row hashoo-mb-3">
                <div class="col-12">
                    <h4 class="hashoo-page-title">Your Page Title</h4>
                    <p class="hashoo-page-subtitle">Optional subtitle text</p>
                </div>
            </div>

            <!-- Your content cards here -->
        </div>
    </div>
</asp:Content>
```

### 2. Form Cards
```html
<!-- Form Card -->
<div class="row hashoo-mb-3">
    <div class="col-lg-10 mx-auto">
        <div class="hashoo-card">
            <div class="hashoo-card-body">
                <!-- Form content -->
            </div>
        </div>
    </div>
</div>
```

### 3. Form Controls

#### Text Inputs
```html
<div class="hashoo-mb-4">
    <label class="hashoo-form-label required" for="textbox1">Field Name</label>
    <asp:TextBox ID="textbox1" runat="server" CssClass="hashoo-form-control" 
        placeholder="Enter value"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfv1" runat="server" 
        ControlToValidate="textbox1" 
        ErrorMessage="Field is required" 
        CssClass="hashoo-validation-error" 
        Display="Dynamic"></asp:RequiredFieldValidator>
</div>
```

#### Buttons
```html
<!-- Primary Button -->
<asp:Button ID="btnSave" runat="server" Text="Save" 
    CssClass="hashoo-btn hashoo-btn-primary" OnClick="btnSave_Click" />

<!-- Secondary Button -->
<asp:Button ID="btnReset" runat="server" Text="Reset" 
    CssClass="hashoo-btn hashoo-btn-secondary" OnClick="btnReset_Click" />

<!-- Small Button -->
<asp:Button ID="btnEdit" runat="server" Text="Edit" 
    CssClass="hashoo-btn hashoo-btn-sm hashoo-btn-outline" />
```

#### Switches/Toggles
```html
<div class="hashoo-d-flex hashoo-align-center">
    <asp:CheckBox ID="chkActive" runat="server" CssClass="hashoo-switch switch-success" />
    <label class="hashoo-switch-label" for="<%= chkActive.ClientID %>">Active</label>
</div>

<!-- Project switch (blue) -->
<asp:CheckBox ID="chkProject" runat="server" CssClass="hashoo-switch switch-primary" />
```

### 4. Data Tables
```html
<div class="hashoo-table-wrapper">
    <asp:GridView ID="gvData" runat="server" CssClass="hashoo-table" 
        AutoGenerateColumns="false">
        <Columns>
            <asp:BoundField DataField="ID" HeaderText="ID" />
            <asp:BoundField DataField="Name" HeaderText="Name" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton ID="lbtnEdit" runat="server" 
                        CssClass="hashoo-btn hashoo-btn-sm hashoo-btn-outline"
                        CommandName="Edit">
                        <i class="fas fa-edit"></i>
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>
```

### 5. Alert Messages
```html
<!-- Success Message -->
<div class="hashoo-alert hashoo-alert-success" id="successMsg" runat="server" visible="false">
    <asp:Label ID="lblSuccess" runat="server"></asp:Label>
</div>

<!-- Error Message -->
<div class="hashoo-alert hashoo-alert-danger" id="errorMsg" runat="server" visible="false">
    <asp:Label ID="lblError" runat="server"></asp:Label>
</div>
```

### 6. Badges/Status Indicators
```html
<!-- Success Badge -->
<span class="hashoo-badge hashoo-badge-success">Active</span>

<!-- Danger Badge -->
<span class="hashoo-badge hashoo-badge-danger">Inactive</span>

<!-- Warning Badge -->
<span class="hashoo-badge hashoo-badge-warning">Pending</span>
```

## CSS Classes Reference

### Layout Classes
- `hashoo-main-content` - Main content container
- `hashoo-container` - Page container
- `hashoo-card` - Card container
- `hashoo-card-body` - Card content area
- `hashoo-card-compact` - Smaller padding for cards

### Form Classes
- `hashoo-form-control` - Text inputs, selects, textareas
- `hashoo-form-label` - Form labels
- `hashoo-form-label.required` - Required field labels (adds *)

### Button Classes
- `hashoo-btn` - Base button class
- `hashoo-btn-primary` - Primary button (blue)
- `hashoo-btn-secondary` - Secondary button (gray)
- `hashoo-btn-success` - Success button (green)
- `hashoo-btn-danger` - Danger button (red)
- `hashoo-btn-outline` - Outline button
- `hashoo-btn-sm` - Small button

### Switch Classes
- `hashoo-switch` - Base switch class
- `switch-primary` - Blue switch
- `switch-success` - Green switch
- `hashoo-switch-label` - Switch label

### Table Classes
- `hashoo-table` - Data table
- `hashoo-table-wrapper` - Table container with scroll

### Alert Classes
- `hashoo-alert` - Base alert class
- `hashoo-alert-success` - Success message
- `hashoo-alert-danger` - Error message
- `hashoo-alert-warning` - Warning message
- `hashoo-alert-info` - Info message

### Badge Classes
- `hashoo-badge` - Base badge class
- `hashoo-badge-success` - Green badge
- `hashoo-badge-danger` - Red badge
- `hashoo-badge-warning` - Yellow badge
- `hashoo-badge-info` - Blue badge
- `hashoo-badge-secondary` - Gray badge

### Utility Classes
- `hashoo-text-center` - Center align text
- `hashoo-text-left` - Left align text
- `hashoo-text-right` - Right align text
- `hashoo-mb-1` to `hashoo-mb-5` - Margin bottom
- `hashoo-mt-1` to `hashoo-mt-5` - Margin top
- `hashoo-p-1` to `hashoo-p-5` - Padding
- `hashoo-w-25`, `hashoo-w-50`, `hashoo-w-75`, `hashoo-w-100` - Width
- `hashoo-d-none`, `hashoo-d-block`, `hashoo-d-flex` - Display
- `hashoo-text-primary`, `hashoo-text-danger`, etc. - Text colors

## JavaScript Functions

### Auto-Initialization
The JavaScript automatically initializes when the page loads and after UpdatePanel postbacks.

### Manual Functions
```javascript
// Reinitialize all components
HashooForms.reinitialize();

// Initialize specific components
HashooForms.initSwitches();
HashooForms.initButtons();
HashooForms.initFormControls();
HashooForms.initTables();

// Show messages
HashooForms.showMessage('Success message', 'success');
HashooForms.showMessage('Error message', 'danger');

// Apply styling to specific element
HashooForms.applyStandardStyling(document.getElementById('myElement'));
```

## Migration Guide

### From Old Forms to New System

1. **Replace the page structure**:
   ```html
   <!-- OLD -->
   <div class="content-header">
       <p>Page Title</p>
   </div>
   
   <!-- NEW -->
   <div class="hashoo-main-content">
       <div class="hashoo-container">
           <div class="row hashoo-mb-3">
               <div class="col-12">
                   <h4 class="hashoo-page-title">Page Title</h4>
               </div>
           </div>
       </div>
   </div>
   ```

2. **Replace table layouts with card layouts**:
   ```html
   <!-- OLD -->
   <table class="tbl-content">
       <tr>
           <td>Label</td>
           <td><asp:TextBox /></td>
       </tr>
   </table>
   
   <!-- NEW -->
   <div class="hashoo-card">
       <div class="hashoo-card-body">
           <div class="hashoo-mb-4">
               <label class="hashoo-form-label">Label</label>
               <asp:TextBox CssClass="hashoo-form-control" />
           </div>
       </div>
   </div>
   ```

3. **Update CSS classes**:
   - Replace `btn` with `hashoo-btn hashoo-btn-primary`
   - Replace `form-control` with `hashoo-form-control`
   - Replace `table` with `hashoo-table`
   - Add wrapper: `<div class="hashoo-table-wrapper">`

4. **Remove inline styles**:
   - Remove `Height="28px"` from textboxes
   - Remove `Style="background-color: #d9d5d5"` 
   - Remove table-based layouts

## Browser Support
- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+
- IE 11+ (limited support)

## Performance Notes
- CSS is optimized with `!important` rules to override legacy styles
- JavaScript uses event delegation for better performance
- Components are lazy-initialized to reduce initial load time

## Troubleshooting

### Common Issues

1. **Styles not applying**: Make sure the CSS file is loaded after other stylesheets
2. **Switches not working**: Ensure the `hashoo-switch` class is applied
3. **Tables not styled**: Add `hashoo-table` class and wrap in `hashoo-table-wrapper`
4. **UpdatePanel issues**: The system automatically handles UpdatePanel postbacks

### Debug Mode
```javascript
// Enable debug logging
HashooForms.setDebug(true);
```

## Examples

See the following files for complete examples:
- `/Users/SetupDepartmentBS_Simplified.aspx` - Full form with all components
- `/Users/changepasswordBS.aspx` - Simple form example

## Future Enhancements
- Dark theme support
- Additional component types
- Form validation framework
- Data export utilities
- Print-friendly styles