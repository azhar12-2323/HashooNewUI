/*
==============================================
HASHOO ERP - STANDARDIZED FORM SCRIPTS
==============================================
Version: 1.0
Last Updated: October 2025
Description: Centralized JavaScript for consistent form behavior across the application
==============================================
*/

var HashooForms = (function() {
    'use strict';

    // ==============================================
    // PRIVATE VARIABLES
    // ==============================================
    var initialized = false;
    var debug = true; // Set to false in production

    // ==============================================
    // UTILITY FUNCTIONS
    // ==============================================
    function log(message, data) {
        if (debug && console && console.log) {
            if (data) {
                console.log('[HashooForms] ' + message, data);
            } else {
                console.log('[HashooForms] ' + message);
            }
        }
    }

    function error(message, data) {
        if (console && console.error) {
            if (data) {
                console.error('[HashooForms ERROR] ' + message, data);
            } else {
                console.error('[HashooForms ERROR] ' + message);
            }
        }
    }

    // ==============================================
    // SWITCH/TOGGLE FUNCTIONALITY
    // ==============================================
    function initializeSwitches() {
        log('Initializing switches...');
        
        // Target all checkboxes inside form-switch containers
        var switches = document.querySelectorAll('.form-switch input[type="checkbox"]');
        log('Found switches by .form-switch:', switches.length);
        
        // Also find by partial ID match (ASP.NET generated IDs)
        if (switches.length === 0) {
            switches = document.querySelectorAll('input[id*="chk"][type="checkbox"]');
            log('Found switches by ID pattern:', switches.length);
        }
        
        switches.forEach(function(switchEl, index) {
            log('Processing switch ' + index + ':', switchEl.id);
            
            // Setup switch events
            setupSwitchEvents(switchEl);
            
            // Find associated label
            var labelId = switchEl.id;
            var label = document.querySelector('label[for="' + labelId + '"]');
            if (!label) {
                // Try partial match
                label = document.querySelector('label[for*="' + switchEl.id.split('_').pop() + '"]');
            }
            
            if (label) {
                log('Found label for switch:', switchEl.id);
                setupLabelEvents(label, switchEl);
            } else {
                log('No label found for switch:', switchEl.id);
            }
            
            // Initial visual update
            updateSwitchVisual(switchEl);
        });
    }
    
    function setupSwitchEvents(switchEl) {
        // Make sure it's clickable
        switchEl.style.pointerEvents = 'auto';
        switchEl.style.cursor = 'pointer';
        
        // Remove any existing listeners to avoid duplicates
        switchEl.removeEventListener('click', handleSwitchClick);
        switchEl.removeEventListener('change', handleSwitchChange);
        
        // Add fresh event listeners
        switchEl.addEventListener('click', handleSwitchClick);
        switchEl.addEventListener('change', handleSwitchChange);
    }
    
    function setupLabelEvents(label, switchEl) {
        label.style.cursor = 'pointer';
        
        // Use a named function reference we can remove later
        var clickHandler = function(e) {
            handleLabelClick(e, switchEl);
        };
        
        // Store reference for later removal
        if (!label._switchClickHandler) {
            label._switchClickHandler = clickHandler;
            label.addEventListener('click', clickHandler);
        }
    }
    
    function handleSwitchClick(e) {
        log('Switch clicked:', this.id, 'Checked:', this.checked);
        // CSS handles the visual change automatically via :checked pseudo-class
        setTimeout(function() {
            updateSwitchVisual(e.target);
        }, 50);
    }
    
    function handleSwitchChange(e) {
        log('Switch changed:', this.id, 'New state:', this.checked);
        updateSwitchVisual(this);
    }
    
    function handleLabelClick(e, switchEl) {
        e.preventDefault();
        e.stopPropagation();
        if (switchEl) {
            switchEl.checked = !switchEl.checked;
            log('Label clicked - Switch toggled:', switchEl.id, 'New state:', switchEl.checked);
            // Trigger change event
            var event = new Event('change', { bubbles: true });
            switchEl.dispatchEvent(event);
            updateSwitchVisual(switchEl);
        }
    }

    function updateSwitchVisual(switchElement) {
        if (!switchElement) return;
        
        log('Updating visual for:', switchElement.id, 'Checked:', switchElement.checked);
        
        // The CSS handles the visual state automatically via :checked pseudo-class
        // Force a repaint to ensure visual update
        switchElement.style.opacity = '0.99';
        setTimeout(function() {
            switchElement.style.opacity = '1';
        }, 1);
    }

    // ==============================================
    // BUTTON ENHANCEMENTS
    // ==============================================
    function initializeButtons() {
        log('Initializing buttons...');
        
        // Find all buttons that should be styled
        var buttons = document.querySelectorAll('input[type="submit"], input[type="button"], button, .btn, a[id*="btn"]');
        
        buttons.forEach(function(button) {
            // Add base hashoo-btn class if not already present (skip dropdown actions and tabs)
            if (!button.classList.contains('hashoo-btn') && !button.classList.contains('no-hashoo-style') && !button.classList.contains('dropdown-item') && !button.classList.contains('nav-link')) {
                button.classList.add('hashoo-btn');
                
                // Determine button type based on existing classes or attributes
                if (button.classList.contains('btn-primary') || button.id.toLowerCase().includes('save') || button.id.toLowerCase().includes('submit')) {
                    button.classList.add('hashoo-btn-primary');
                } else if (button.classList.contains('btn-secondary') || button.id.toLowerCase().includes('reset') || button.id.toLowerCase().includes('clear')) {
                    button.classList.add('hashoo-btn-secondary');
                } else if (button.classList.contains('btn-success')) {
                    button.classList.add('hashoo-btn-success');
                } else if (button.classList.contains('btn-danger') || button.id.toLowerCase().includes('delete')) {
                    button.classList.add('hashoo-btn-danger');
                } else {
                    button.classList.add('hashoo-btn-primary'); // Default
                }
            }
        });
        
        log('Buttons initialized:', buttons.length);
    }

    // ==============================================
    // FORM CONTROL ENHANCEMENTS
    // ==============================================
    function initializeFormControls() {
        log('Initializing form controls...');
        
        // Find all form controls
        var textInputs = document.querySelectorAll('input[type="text"], input[type="password"], input[type="email"], input[type="number"], textarea, select');
        
        textInputs.forEach(function(input) {
            // Add hashoo-form-control class if not already present
            if (!input.classList.contains('hashoo-form-control') && !input.classList.contains('no-hashoo-style')) {
                input.classList.add('hashoo-form-control');
            }
            
            // Add readonly styling if needed
            if (input.readOnly || input.disabled) {
                input.classList.add('readonly');
            }
        });
        
        // Find all labels and add required styling
        var labels = document.querySelectorAll('label, .form-label');
        labels.forEach(function(label) {
            if (!label.classList.contains('hashoo-form-label') && !label.classList.contains('no-hashoo-style')) {
                label.classList.add('hashoo-form-label');
                
                // Check if this is a required field
                var forAttr = label.getAttribute('for');
                if (forAttr) {
                    var targetInput = document.getElementById(forAttr);
                    if (targetInput) {
                        var validator = document.querySelector('[controltovalidate="' + forAttr + '"][errormessage*="required"]');
                        if (validator || label.innerHTML.indexOf('*') !== -1) {
                            label.classList.add('required');
                        }
                    }
                }
            }
        });
        
        log('Form controls initialized:', textInputs.length, 'Labels:', labels.length);
    }

    // ==============================================
    // TABLE/GRID ENHANCEMENTS
    // ==============================================
    function initializeTables() {
        log('Initializing tables...');
        
        var tables = document.querySelectorAll('table, .GridView');
        
        tables.forEach(function(table) {
            if (!table.classList.contains('hashoo-table') && !table.classList.contains('no-hashoo-style')) {
                table.classList.add('hashoo-table');
                
                // Wrap table in responsive container if not already wrapped
                if (!table.parentElement.classList.contains('hashoo-table-wrapper')) {
                    var wrapper = document.createElement('div');
                    wrapper.className = 'hashoo-table-wrapper';
                    table.parentNode.insertBefore(wrapper, table);
                    wrapper.appendChild(table);
                }
            }
            
            // Fix edit buttons in tables
            fixTableEditButtons(table);
        });
        
        log('Tables initialized:', tables.length);
    }

    function fixTableEditButtons(table) {
        var editButtons = table.querySelectorAll('a[id*="Edit"], a[id*="lbtn"], .btn');
        
        editButtons.forEach(function(btn) {
            // Ensure button is clickable
            btn.style.pointerEvents = 'auto';
            btn.style.cursor = 'pointer';
            btn.style.position = 'relative';
            btn.style.zIndex = '10';
            
            // Add hashoo styling if it's an action button
            if (btn.id && (btn.id.includes('Edit') || btn.id.includes('lbtn'))) {
                if (!btn.classList.contains('hashoo-btn')) {
                    btn.classList.add('hashoo-btn', 'hashoo-btn-sm', 'hashoo-btn-outline');
                }
            }
        });
    }

    // ==============================================
    // ALERT/MESSAGE STYLING
    // ==============================================
    function initializeAlerts() {
        log('Initializing alerts...');
        
        // Find common alert/message elements
        var alertSelectors = [
            '[id*="Message"]', '[id*="Error"]', '[id*="Success"]', 
            '[id*="lblError"]', '[id*="lblMessage"]', '.alert', 
            '[id*="dvMsg"]', '[class*="message"]'
        ];
        
        alertSelectors.forEach(function(selector) {
            var elements = document.querySelectorAll(selector);
            elements.forEach(function(element) {
                if (element.style.display !== 'none' && element.offsetParent !== null) {
                    if (!element.classList.contains('hashoo-alert') && !element.classList.contains('no-hashoo-style')) {
                        element.classList.add('hashoo-alert');
                        
                        // Determine alert type based on content or classes
                        var text = element.textContent.toLowerCase();
                        if (text.includes('success') || text.includes('saved') || text.includes('updated')) {
                            element.classList.add('hashoo-alert-success');
                        } else if (text.includes('error') || text.includes('invalid') || text.includes('failed')) {
                            element.classList.add('hashoo-alert-danger');
                        } else if (text.includes('warning') || text.includes('caution')) {
                            element.classList.add('hashoo-alert-warning');
                        } else {
                            element.classList.add('hashoo-alert-info');
                        }
                    }
                }
            });
        });
    }

    // ==============================================
    // PAGINATION HANDLING
    // ==============================================
    function initializePagination() {
        log('Initializing pagination...');
        
        // Remove duplicate pagination elements
        removeDuplicatePagination();
        
        // Style pagination buttons
        var paginationButtons = document.querySelectorAll('[id*="pagination"] .btn, [id*="pager"] .btn, [id*="Page"] .btn');
        paginationButtons.forEach(function(btn) {
            if (!btn.classList.contains('hashoo-btn')) {
                btn.classList.add('hashoo-btn', 'hashoo-btn-sm', 'hashoo-btn-outline');
            }
        });
    }

    function removeDuplicatePagination() {
        var paginationElements = document.querySelectorAll('.pagination, .pager, [class*="pager"], [id*="pager"], [class*="pagination"]');
        var mainPagination = document.querySelector('[id*="paginationDiv"], .hashoo-pagination');
        
        paginationElements.forEach(function(element) {
            if (element !== mainPagination && mainPagination && !mainPagination.contains(element)) {
                log('Removing duplicate pagination element:', element);
                element.style.display = 'none';
            }
        });
    }

    // ==============================================
    // JQUERY PLUGIN COMPATIBILITY
    // ==============================================
    function ensureJQueryCompatibility() {
        if (typeof $ !== 'undefined') {
            // Create stub functions for common missing plugins
            var pluginStubs = ['blockUI', 'unblockUI', 'chosen', 'select2', 'datepicker', 'tooltip', 'modal'];
            
            pluginStubs.forEach(function(plugin) {
                if (typeof $.fn[plugin] === 'undefined') {
                    $.fn[plugin] = function(options) {
                        log('Stub called for missing plugin: ' + plugin);
                        return this;
                    };
                }
            });
            
            // Create global stubs
            if (typeof $.blockUI === 'undefined') {
                $.blockUI = function() { log('Global blockUI stub called'); };
                $.unblockUI = function() { log('Global unblockUI stub called'); };
            }
            
            log('jQuery compatibility ensured');
        }
    }

    // ==============================================
    // VALIDATION ENHANCEMENTS
    // ==============================================
    function initializeValidation() {
        log('Initializing validation...');
        
        // Find all validation messages
        var validators = document.querySelectorAll('[id*="rfv"], [id*="rev"], [id*="cv"], [id*="Validator"], .validation-error');
        
        validators.forEach(function(validator) {
            if (!validator.classList.contains('hashoo-validation-error') && !validator.classList.contains('no-hashoo-style')) {
                validator.classList.add('hashoo-validation-error');
            }
        });
        
        // Find validation summaries
        var summaries = document.querySelectorAll('[id*="ValidationSummary"], .validation-summary');
        summaries.forEach(function(summary) {
            if (!summary.classList.contains('hashoo-validation-summary') && !summary.classList.contains('no-hashoo-style')) {
                summary.classList.add('hashoo-validation-summary');
            }
        });
        
        log('Validation initialized - Validators:', validators.length, 'Summaries:', summaries.length);
    }

    // ==============================================
    // LAYOUT INITIALIZATION
    // ==============================================
    function initializeLayout() {
        log('Initializing layout...');
        
        // Find main content area and apply standardized classes
        var mainContent = document.querySelector('.main-content, .content-wrapper, #main-content');
        if (mainContent && !mainContent.classList.contains('hashoo-main-content')) {
            mainContent.classList.add('hashoo-main-content');
        }
        
        // Find container and apply standardized classes
        var containers = document.querySelectorAll('.container, .container-fluid');
        containers.forEach(function(container) {
            if (!container.classList.contains('hashoo-container') && !container.classList.contains('no-hashoo-style')) {
                container.classList.add('hashoo-container');
            }
        });
        
        // Find cards and apply standardized classes
        var cards = document.querySelectorAll('.card, .panel, .widget');
        cards.forEach(function(card) {
            if (!card.classList.contains('hashoo-card') && !card.classList.contains('no-hashoo-style')) {
                card.classList.add('hashoo-card');
                
                var cardBody = card.querySelector('.card-body, .panel-body, .widget-body');
                if (cardBody && !cardBody.classList.contains('hashoo-card-body')) {
                    cardBody.classList.add('hashoo-card-body');
                }
            }
        });
        
        log('Layout initialized');
    }

    // ==============================================
    // ASPNET UPDATEPANEL HANDLING
    // ==============================================
    function setupUpdatePanelHandlers() {
        if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
            var prm = Sys.WebForms.PageRequestManager.getInstance();
            if (prm != null) {
                prm.add_endRequest(function(sender, e) {
                    log('UpdatePanel postback completed, reinitializing...');
                    
                    // Reinitialize components after UpdatePanel refresh
                    setTimeout(function() {
                        initializeAll();
                    }, 100);
                });
                
                log('UpdatePanel handlers registered');
            }
        }
    }

    // ==============================================
    // MAIN INITIALIZATION FUNCTION
    // ==============================================
    function initializeAll() {
        try {
            ensureJQueryCompatibility();
            initializeLayout();
            initializeFormControls();
            initializeButtons();
            initializeSwitches();
            initializeTables();
            initializeAlerts();
            initializeValidation();
            initializePagination();
            
            log('All components initialized successfully');
        } catch (e) {
            error('Error during initialization:', e);
        }
    }

    // ==============================================
    // PUBLIC API
    // ==============================================
    return {
        // Main initialization
        init: function() {
            if (initialized) {
                log('Already initialized, skipping...');
                return;
            }
            
            log('Initializing HashooForms...');
            
            // Initialize immediately if DOM is ready
            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', function() {
                    initializeAll();
                    setupUpdatePanelHandlers();
                });
            } else {
                initializeAll();
                setupUpdatePanelHandlers();
            }
            
            initialized = true;
            log('HashooForms initialization complete');
        },
        
        // Reinitialize specific components
        reinitialize: function() {
            log('Reinitializing HashooForms...');
            initializeAll();
        },
        
        // Individual component initializers
        initSwitches: initializeSwitches,
        initButtons: initializeButtons,
        initFormControls: initializeFormControls,
        initTables: initializeTables,
        initAlerts: initializeAlerts,
        initValidation: initializeValidation,
        initPagination: initializePagination,
        
        // Utility functions
        updateSwitch: updateSwitchVisual,
        removeDuplicatePagination: removeDuplicatePagination,
        
        // Configuration
        setDebug: function(enabled) {
            debug = enabled;
            log('Debug mode ' + (enabled ? 'enabled' : 'disabled'));
        },
        
        // Manual styling functions
        applyStandardStyling: function(element) {
            if (!element) return;
            
            if (element.tagName === 'INPUT' || element.tagName === 'TEXTAREA' || element.tagName === 'SELECT') {
                element.classList.add('hashoo-form-control');
            } else if (element.tagName === 'BUTTON' || element.type === 'submit' || element.type === 'button') {
                element.classList.add('hashoo-btn', 'hashoo-btn-primary');
            } else if (element.tagName === 'TABLE') {
                element.classList.add('hashoo-table');
            }
        },
        
        // Page functions for common operations
        showMessage: function(message, type) {
            type = type || 'info';
            var alertClass = 'hashoo-alert hashoo-alert-' + type;
            
            var alertDiv = document.createElement('div');
            alertDiv.className = alertClass;
            alertDiv.innerHTML = message;
            alertDiv.style.position = 'fixed';
            alertDiv.style.top = '20px';
            alertDiv.style.right = '20px';
            alertDiv.style.zIndex = '9999';
            alertDiv.style.minWidth = '300px';
            
            document.body.appendChild(alertDiv);
            
            // Auto-remove after 5 seconds
            setTimeout(function() {
                if (alertDiv.parentNode) {
                    alertDiv.parentNode.removeChild(alertDiv);
                }
            }, 5000);
        }
    };
})();

// ==============================================
// LEGACY FUNCTION SUPPORT
// ==============================================
// For backward compatibility with existing code
function pageLoad() {
    HashooForms.reinitialize();
}

// Auto-initialize when script loads
HashooForms.init();