# Hashoo Forms Standard UI - Developer Usage Guide

## Overview
This centralized CSS and JavaScript system provides consistent UI components across all ERP forms using the `hashoo-` prefix naming convention.

## Files Structure
```
/Assets/css/hashoo-forms-standard.css  - Centralized CSS with maximum specificity
/Assets/js/hashoo-forms-standard.js    - Centralized JavaScript framework
```

## Setup Instructions

### 1. Master Page Integration (Already Done)
The files are included in `MasterPageBS.master`:
```html
<link href="<%=ResolveUrl("~/Assets/css/hashoo-forms-standard.css")%>" rel="stylesheet" type="text/css" />
<script src="<%=ResolveUrl("~/Assets/js/hashoo-forms-standard.js")%>" type="text/javascript"></script>
```

### 2. Basic Form Structure
Replace existing table-based layouts with this structure:
```html
<div class="hashoo-main-content">
    <div class="hashoo-container">
        <h4 class="hashoo-page-title">Your Page Title</h4>
        <div class="hashoo-card">
            <div class="hashoo-card-header">
                <i class="fas fa-cog"></i> Form Title
            </div>
            <div class="hashoo-card-body">
                <!-- Your form content here -->
            </div>
        </div>
    </div>
</div>
```

## Component Reference

### 1. Forms and Inputs
```html
<!-- Text Input -->
<label class="hashoo-form-label">Field Name</label>
<input type="text" class="hashoo-form-control" id="txtField" />

<!-- Dropdown -->
<select class="hashoo-form-control" id="ddlField">
    <option>Select...</option>
</select>

<!-- Required Field Indicator -->
<span class="hashoo-required">*</span>
```

### 2. Buttons
```html
<!-- Primary Button -->
<input type="button" class="hashoo-btn hashoo-btn-primary" value="Save" />

<!-- Secondary Button -->
<input type="button" class="hashoo-btn hashoo-btn-secondary" value="Cancel" />

<!-- Success Button -->
<input type="button" class="hashoo-btn hashoo-btn-success" value="Submit" />

<!-- Danger Button -->
<input type="button" class="hashoo-btn hashoo-btn-danger" value="Delete" />
```

### 3. Messages and Alerts
```html
<!-- Success Message -->
<div class="hashoo-alert hashoo-alert-success">
    <i class="fas fa-check-circle"></i>
    Record saved successfully!
</div>

<!-- Error Message -->
<div class="hashoo-alert hashoo-alert-danger">
    <i class="fas fa-exclamation-circle"></i>
    Please fill required fields.
</div>
```

### 4. Data Tables
```html
<div class="hashoo-table-container">
    <table class="hashoo-table">
        <thead class="hashoo-table-header">
            <tr>
                <th>Column 1</th>
                <th>Column 2</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Data 1</td>
                <td>Data 2</td>
                <td>
                    <button class="hashoo-btn hashoo-btn-sm hashoo-btn-primary">Edit</button>
                </td>
            </tr>
        </tbody>
    </table>
</div>
```

### 5. Switches and Toggles
```html
<label class="hashoo-switch">
    <input type="checkbox" />
    <span class="hashoo-slider"></span>
</label>
```

### 6. Badges and Status
```html
<span class="hashoo-badge hashoo-badge-success">Active</span>
<span class="hashoo-badge hashoo-badge-danger">Inactive</span>
<span class="hashoo-badge hashoo-badge-warning">Pending</span>
```

## Utility Classes

### Text Alignment
- `hashoo-text-center` - Center align text
- `hashoo-text-left` - Left align text  
- `hashoo-text-right` - Right align text

### Spacing
- `hashoo-mb-1` to `hashoo-mb-5` - Margin bottom (0.25rem to 3rem)
- `hashoo-mt-1` to `hashoo-mt-5` - Margin top (0.25rem to 3rem)
- `hashoo-p-1` to `hashoo-p-5` - Padding (0.25rem to 3rem)

### Width
- `hashoo-w-25` - 25% width
- `hashoo-w-50` - 50% width
- `hashoo-w-75` - 75% width
- `hashoo-w-100` - 100% width

### Display
- `hashoo-d-none` - Hide element
- `hashoo-d-block` - Block display
- `hashoo-d-flex` - Flex display
- `hashoo-flex-column` - Flex column direction
- `hashoo-justify-center` - Center justify content

### Text Colors
- `hashoo-text-primary` - Primary blue text
- `hashoo-text-success` - Success green text
- `hashoo-text-danger` - Danger red text
- `hashoo-text-warning` - Warning orange text
- `hashoo-text-muted` - Muted gray text

## Migration Steps for Existing Forms

### Step 1: Remove Old Styles
Remove or comment out:
- Table-based layouts (`<table class="tbl-content">`)
- Inline styles (`style="..."`)
- Old CSS classes

### Step 2: Add Main Structure
```html
<div class="hashoo-main-content">
    <div class="hashoo-container">
        <!-- Your converted content -->
    </div>
</div>
```

### Step 3: Convert Components
- Replace `<table>` layouts with `<div class="hashoo-card">`
- Update button classes to `hashoo-btn hashoo-btn-*`
- Update input classes to `hashoo-form-control`
- Add `hashoo-form-label` to labels

### Step 4: Update Messages
Replace existing error/success divs:
```html
<!-- Old -->
<div id="dvMsg" runat="server">
    <asp:Label ID="lblError" runat="server"></asp:Label>
</div>

<!-- New -->
<div id="dvMsg" runat="server" class="hashoo-alert">
    <asp:Label ID="lblError" runat="server"></asp:Label>
</div>
```

### Step 5: Code-Behind Updates
Update message display code:
```vb
' Success Message
dvMsg.Attributes("class") = "hashoo-alert hashoo-alert-success"
lblError.Text = "<i class='fas fa-check-circle'></i> Record saved successfully!"

' Error Message  
dvMsg.Attributes("class") = "hashoo-alert hashoo-alert-danger"
lblError.Text = "<i class='fas fa-exclamation-circle'></i> Please fill required fields."
```

## JavaScript Features

The centralized JavaScript automatically:
- Initializes all hashoo components on page load
- Handles UpdatePanel postbacks
- Provides form validation helpers
- Manages component interactions

### Manual Initialization (if needed)
```javascript
// Reinitialize after UpdatePanel postback
HashooForms.reinitialize();

// Initialize specific components
HashooForms.initButtons();
HashooForms.initSwitches();
HashooForms.initTables();
```

## Best Practices

### 1. Always Use Prefixed Classes
✅ Use: `hashoo-btn hashoo-btn-primary`
❌ Avoid: `btn btn-primary` or custom styles

### 2. Maintain Consistent Structure
Always follow the main-content → container → card pattern

### 3. Use Semantic HTML
Combine hashoo classes with proper HTML elements:
```html
<button class="hashoo-btn hashoo-btn-primary" type="button">
<input type="submit" class="hashoo-btn hashoo-btn-success" value="Save" />
```

### 4. Responsive Design
The system is mobile-first responsive. Test on different screen sizes.

### 5. Override Protection
The CSS uses maximum specificity (`html body form div.class`) to override existing themes.

## Browser Compatibility
- Chrome 60+
- Firefox 55+
- Edge 16+
- Safari 11+
- IE 11 (basic support)

## Troubleshooting

### CSS Not Loading
1. Check file paths in master page
2. Verify `ResolveUrl()` is used correctly
3. Clear browser cache
4. Check for existing CSS conflicts

### JavaScript Errors
1. Ensure jQuery is loaded before hashoo-forms-standard.js
2. Check browser console for errors
3. Verify UpdatePanel compatibility

### Style Conflicts
The system uses maximum CSS specificity to override existing styles. If conflicts persist, the old styles may need to be removed manually.

## Example: Complete Form Conversion

### Before (Old Style)
```html
<table class="tbl-content">
    <tr>
        <td>Name:</td>
        <td><input type="text" id="txtName" /></td>
    </tr>
    <tr>
        <td colspan="2">
            <input type="button" value="Save" style="background-color: blue;" />
        </td>
    </tr>
</table>
```

### After (Hashoo Style)
```html
<div class="hashoo-main-content">
    <div class="hashoo-container">
        <div class="hashoo-card">
            <div class="hashoo-card-header">
                <i class="fas fa-edit"></i> User Information
            </div>
            <div class="hashoo-card-body">
                <div class="hashoo-mb-3">
                    <label class="hashoo-form-label">Name <span class="hashoo-required">*</span></label>
                    <input type="text" class="hashoo-form-control" id="txtName" />
                </div>
                <div class="hashoo-text-center">
                    <input type="button" class="hashoo-btn hashoo-btn-primary" value="Save" />
                </div>
            </div>
        </div>
    </div>
</div>
```

This centralized system ensures consistent UI across all ERP forms while maintaining compatibility with existing ASP.NET Web Forms architecture.