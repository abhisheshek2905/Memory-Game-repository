# Dark Mode Feature - Execution Plan & Testing Guide

**Project:** Memory Game  
**Feature:** Dark Mode Implementation (Execution Phase)  
**Date:** February 7, 2026  
**Status:** In Development

---

## 1. Overview

This document outlines the execution steps to deploy, test, and validate the dark mode feature that has been implemented in the Memory Game codebase. This execution plan covers deployment, testing, quality assurance, and rollout procedures.

---

## 2. Implementation Status Summary

### Completed Tasks (Phase 1-4)
✅ **Phase 1: CSS Setup**
- Added dark mode CSS custom properties to `:root`
- Created dark mode color overrides using `html[data-theme="dark"]` selector
- Implemented smooth transitions for all themed elements
- Updated all component backgrounds, text colors, and shadows

✅ **Phase 2: JavaScript Utilities**
- Created `ThemeManager` utility class with:
  - System preference detection via `prefers-color-scheme` media query
  - localStorage integration for user preferences
  - Real-time system preference change detection
  - Theme toggle and getter methods
  - Custom event dispatching for theme changes

✅ **Phase 3: UI Components**
- Added theme toggle button (circular, fixed position)
- Implemented icon switching (🌙 for light mode, ☀️ for dark mode)
- Made button responsive for mobile devices
- Added ARIA labels and accessibility attributes

✅ **Phase 4: Integration**
- Integrated ThemeManager initialization on page load
- Connected toggle button to theme switching logic
- Implemented theme icon updates based on current mode
- Added event listeners for theme changes

---

## 3. Execution Phase (Phase 5): Testing & Deployment

### 3.1 Local Testing Setup

#### Prerequisites
- Modern web browser (Chrome, Firefox, Safari, Edge)
- Text editor with HTML file access
- Developer tools knowledge for console inspection

#### Step 1: File Verification
```
✓ Check that memory-game.html contains:
  - CSS variables for dark mode (lines 8-33)
  - ThemeManager utility object (lines 336-420)
  - Theme toggle button HTML (lines 285-287)
  - Theme initialization function call (line 727)
```

#### Step 2: Open File in Browser
- **Option A: Direct File Open**
  ```
  1. Open file explorer
  2. Navigate to: C:\Users\ABHISHEK\memory-game-GHCP-main\
  3. Double-click memory-game.html
  4. File should open in default browser
  ```

- **Option B: VS Code Live Server (if installed)**
  ```
  1. Right-click memory-game.html
  2. Select "Open with Live Server"
  3. Browser opens at http://localhost:5500/memory-game.html
  ```

- **Option C: Simple HTTP Server with PowerShell**
  ```powershell
  # Option 1: Using PowerShell built-in web server
  cd "C:\Users\ABHISHEK\memory-game-GHCP-main"
  
  # Create a simple HTTP listener
  $listener = New-Object System.Net.HttpListener
  $listener.Prefixes.Add("http://localhost:8080/")
  $listener.Start()
  Write-Host "Server running at http://localhost:8080"
  
  while ($listener.IsListening) {
      $context = $listener.GetContext()
      $request = $context.Request
      $response = $context.Response
      
      $file = Join-Path (Get-Location) ($request.RawUrl.TrimStart('/'))
      if (Test-Path $file) {
          $bytes = [System.IO.File]::ReadAllBytes($file)
          $response.OutputStream.Write($bytes, 0, $bytes.Length)
      }
      $response.Close()
  }
  ```

---

### 3.2 Functional Testing Checklist

#### Test Case 1: Initial Load & System Preference Detection
**Objective:** Verify theme applies based on system preference on first load

| Step | Action | Expected Result | Status |
|------|--------|-----------------|--------|
| 1 | Open game in browser for first time | Light mode applies if system prefers light, dark mode if system prefers dark | ☐ |
| 2 | Check browser console (F12 → Console) | No JavaScript errors | ☐ |
| 3 | Verify theme toggle button visible | Moon or sun icon visible in top-right corner | ☐ |
| 4 | Check all text readable | Text color matches theme (dark gray light mode, light gray dark mode) | ☐ |

**Test Command (Console):**
```javascript
// Check system preference
console.log('System prefers dark:', window.matchMedia('(prefers-color-scheme: dark)').matches);

// Check current theme
console.log('Current theme:', document.documentElement.getAttribute('data-theme'));

// Check stored preference
console.log('Stored preference:', localStorage.getItem('memoryGameTheme'));
```

---

#### Test Case 2: Manual Theme Toggle
**Objective:** Verify theme toggle button works correctly

| Step | Action | Expected Result | Status |
|------|--------|-----------------|--------|
| 1 | Current theme is light mode | Moon icon (🌙) visible | ☐ |
| 2 | Click theme toggle button | Theme switches to dark instantly | ☐ |
| 3 | Check icon change | Icon shows sun (☀️) | ☐ |
| 4 | Click toggle again | Theme switches back to light | ☐ |
| 5 | Verify smooth transition | Color change is smooth (not jarring) | ☐ |
| 6 | Check button hover effect | Button scales slightly on hover | ☐ |

---

#### Test Case 3: Theme Persistence
**Objective:** Verify preference is saved and loads on refresh

| Step | Action | Expected Result | Status |
|------|--------|-----------------|--------|
| 1 | Set theme to dark mode | Dark theme applied | ☐ |
| 2 | Refresh page (F5) | Dark theme persists after refresh | ☐ |
| 3 | Close and reopen browser | Dark theme still applied on new session | ☐ |
| 4 | Check localStorage | `memoryGameTheme` key contains dark mode data | ☐ |
| 5 | Toggle to light mode | Light theme applied | ☐ |
| 6 | Refresh page | Light theme persists | ☐ |

**Test Command (Console):**
```javascript
// Check stored preference details
const stored = JSON.parse(localStorage.getItem('memoryGameTheme'));
console.log('Stored theme preference:', stored);
console.log('Theme mode:', stored.mode);
console.log('Saved at:', stored.timestamp);
```

---

#### Test Case 4: All UI Elements Themed Correctly
**Objective:** Verify all components adapt to theme

| Component | Light Mode Expected | Dark Mode Expected | Status |
|-----------|-------------------|-------------------|--------|
| Background | Light gray (#f5f5f5) | Very dark (#1a1a1a) | ☐ |
| Text color | Dark gray (#333333) | Light gray (#e0e0e0) | ☐ |
| Cards (back) | Blue (#1976d2) | Darker blue (#0d47a1) | ☐ |
| Cards (front) | White (#ffffff) | Dark gray (#2a2a2a) | ☐ |
| Buttons | Blue (#2196f3) | Light blue (#64b5f6) | ☐ |
| Controls panel | White background | Dark gray background | ☐ |
| Scores list | White background | Dark gray background | ☐ |
| Win modal | White background | Dark gray background | ☐ |
| Modal overlay | Semi-transparent dark | More opaque dark | ☐ |

---

#### Test Case 5: Game Functionality in Dark Mode
**Objective:** Verify game mechanics work correctly in both themes

| Step | Action | Expected Result | Status |
|------|--------|-----------------|--------|
| 1 | Set theme to dark mode | Dark theme applied | ☐ |
| 2 | Play 4x4 grid game | Cards flip correctly, symbols visible | ☐ |
| 3 | Match two cards | Matched pair stays flipped, others flip back | ☐ |
| 4 | Complete game | Win modal displays with correct styling | ☐ |
| 5 | Switch grid size | 6x6 grid loads and renders in dark mode | ☐ |
| 6 | Play again | New game initializes with current theme | ☐ |
| 7 | Switch to light mode | Theme changes, game continues normally | ☐ |

---

#### Test Case 6: Accessibility & Contrast
**Objective:** Verify WCAG AA compliance for color contrasts

**Manual Verification:**
```javascript
// Text should be readable in both modes
// Use Chrome DevTools Accessibility Inspector:
// 1. F12 → Elements → Select element → Accessibility panel
// 2. Check "Contrast ratio" should be 4.5:1 or higher for normal text
```

**Recommended Tools for Testing:**
- WebAIM Contrast Checker: https://webaim.org/resources/contrastchecker/
- Chrome DevTools Accessibility Inspector
- Firefox Accessibility Inspector

**Test Checklist:**
| Element | Light Mode Contrast | Dark Mode Contrast | Pass (4.5:1+) |
|---------|-------------------|-------------------|---|
| Body text on background | #333 on #f5f5f5 | #e0e0e0 on #1a1a1a | ☐ |
| Button text | #fff on #2196f3 | #fff on #64b5f6 | ☐ |
| Modal text | #333 on #fff | #e0e0e0 on #2a2a2a | ☐ |
| Card symbols | Emoji (varies) | Emoji (varies) | ☐ |

---

#### Test Case 7: Browser Compatibility
**Objective:** Test across different browsers

| Browser | Version | Light Mode | Dark Mode | Toggle | Persistence | Status |
|---------|---------|-----------|-----------|--------|------------|--------|
| Chrome | Latest | ☐ | ☐ | ☐ | ☐ | ☐ |
| Firefox | Latest | ☐ | ☐ | ☐ | ☐ | ☐ |
| Safari | Latest | ☐ | ☐ | ☐ | ☐ | ☐ |
| Edge | Latest | ☐ | ☐ | ☐ | ☐ | ☐ |

---

#### Test Case 8: Responsive Design
**Objective:** Verify dark mode works on all screen sizes

| Device | Screen Size | Toggle Visible | Usable | Cards Visible | Status |
|--------|-----------|----------------|--------|---------------|--------|
| Desktop | 1920x1080 | ☐ | ☐ | ☐ | ☐ |
| Tablet | 768x1024 | ☐ | ☐ | ☐ | ☐ |
| Mobile | 375x667 | ☐ | ☐ | ☐ | ☐ |
| Small Mobile | 320x568 | ☐ | ☐ | ☐ | ☐ |

**Testing Steps:**
```
1. F12 → Toggle device toolbar
2. Test different device presets (iPhone, iPad, etc.)
3. Verify toggle button stays in top-right corner
4. Verify text is readable
5. Verify cards are properly sized
```

---

#### Test Case 9: System Preference Changes
**Objective:** Verify app responds to system theme changes

**Chrome Testing:**
```
1. F12 → More tools → Rendering
2. Scroll to "Emulate CSS media feature prefers-color-scheme"
3. Select "prefers-color-scheme: light"
4. Verify theme is light (if no stored preference)
5. Select "prefers-color-scheme: dark"
6. Verify theme switches to dark
```

**Test Steps:**
| Step | Action | Expected Result | Status |
|------|--------|-----------------|--------|
| 1 | Clear localStorage | Game reverts to system preference detection | ☐ |
| 2 | Open DevTools → Rendering tab | Emulate light mode | ☐ |
| 3 | Refresh page | Light theme applies from system preference | ☐ |
| 4 | Change emulation to dark | Theme automatically switches to dark | ☐ |
| 5 | Set manual preference | System preference changes ignored | ☐ |

---

#### Test Case 10: Console & Developer Tools
**Objective:** Verify no errors or warnings in console

```javascript
// Run these commands in browser console to verify everything works:

// 1. Check ThemeManager is available
console.log('ThemeManager available:', typeof ThemeManager !== 'undefined');

// 2. Test theme switching
ThemeManager.setTheme('dark');
console.log('Theme set to:', ThemeManager.getCurrentTheme());

// 3. Check all CSS variables are defined
const styles = getComputedStyle(document.documentElement);
console.log('Primary color:', styles.getPropertyValue('--primary-color'));
console.log('Background color:', styles.getPropertyValue('--background-color'));

// 4. Verify listeners are working
window.dispatchEvent(new CustomEvent('themechange', { detail: { theme: 'light' } }));
```

**Expected Console Output:**
- No errors or warnings
- ThemeManager functions work correctly
- CSS variables apply properly
- Theme changes reflect in DOM

---

## 4. Performance Testing

### 4.1 Theme Switch Speed
```javascript
// Measure theme toggle speed
const start = performance.now();
ThemeManager.toggleTheme();
const end = performance.now();
console.log('Theme toggle time:', (end - start).toFixed(2), 'ms');
// Expected: < 100ms
```

### 4.2 Page Load Time
```javascript
// Check theme initialization impact
console.log('DOM Content Loaded:', performance.timing.domContentLoadedEventEnd - performance.timing.navigationStart, 'ms');
console.log('Page Load Complete:', performance.timing.loadEventEnd - performance.timing.navigationStart, 'ms');
// Should be minimal overhead
```

### 4.3 CSS Transition Performance
- Transitions should be smooth at 60 FPS
- No flickering or color jumps
- Smooth animation from one theme to another

---

## 5. Known Issues & Mitigation

| Issue | Impact | Mitigation | Status |
|-------|--------|-----------|--------|
| localStorage unavailable | Theme not persistent | Falls back to system preference | ✓ |
| System preference not supported | Cannot detect dark mode | Falls back to light mode | ✓ |
| CSS media query not supported | Cannot detect system changes | User must manually toggle | ✓ |

---

## 6. Sign-Off Checklist

### Development Team
- [ ] Code review completed
- [ ] No console errors or warnings
- [ ] All tests pass on primary browsers
- [ ] Performance acceptable (< 100ms toggle time)
- [ ] Accessibility standards met (WCAG AA)

### QA Team
- [ ] Full test suite executed
- [ ] Cross-browser testing completed
- [ ] Responsive design verified
- [ ] Edge cases tested
- [ ] User scenarios validated

### Product Team
- [ ] Feature meets PRD requirements
- [ ] User experience satisfactory
- [ ] Documentation complete
- [ ] Ready for production release

---

## 7. Rollout Plan

### Stage 1: Internal Testing (Current)
- Test on development machine
- Validate all test cases
- Check for any regressions

### Stage 2: Beta Release (Optional)
- Share with limited group of users
- Gather feedback on performance
- Identify any missed edge cases

### Stage 3: Production Release
- Deploy to live environment
- Monitor for errors
- Collect user feedback

---

## 8. Post-Launch Monitoring

### Metrics to Track
- Theme preference distribution (light vs dark)
- Feature adoption rate
- User engagement metrics
- Error rates in console
- Performance metrics

### Feedback Channels
- GitHub Issues
- User feedback form
- Email support
- Social media mentions

---

## 9. Rollback Plan

If critical issues are discovered:

```
1. Revert HTML to previous version
2. Clear all user localStorage for this feature
3. Communicate with users about the issue
4. Fix and re-test before re-deployment
```

---

## 10. Documentation Updates

- [ ] README.md updated with dark mode feature
- [ ] Code comments added to ThemeManager
- [ ] User guide created for theme switching
- [ ] Developer documentation created for future maintenance

---

## 11. Success Criteria

✅ **All Acceptance Criteria Met:**
- [ ] Dark mode applies automatically on system preference
- [ ] Manual toggle works instantly
- [ ] User preference persists across sessions
- [ ] All UI elements properly themed
- [ ] WCAG AA contrast ratios met
- [ ] No performance degradation
- [ ] Cross-browser compatible
- [ ] Responsive on all screen sizes
- [ ] No console errors

✅ **Performance Benchmarks:**
- [ ] Theme toggle: < 100ms
- [ ] Page load: No additional overhead
- [ ] Transitions: Smooth 60 FPS
- [ ] localStorage operations: < 10ms

✅ **User Experience:**
- [ ] Theme switch is intuitive
- [ ] Button is accessible
- [ ] Colors are comfortable to view
- [ ] No jarring transitions
- [ ] Preference is remembered

---

## 12. Next Steps

After successful execution:

1. ✓ Phase 5 Complete: Testing & Deployment
2. Document any issues found during testing
3. Gather user feedback post-launch
4. Plan for future improvements:
   - Theme customization
   - Additional color schemes
   - Per-component theme overrides

---

## Appendix: Quick Testing Commands

```javascript
// Check current state
ThemeManager.getCurrentTheme()

// Switch to dark mode
ThemeManager.setTheme('dark')

// Switch to light mode
ThemeManager.setTheme('light')

// Get system preference
ThemeManager.getSystemPreference()

// Force toggle
ThemeManager.toggleTheme()

// Clear preference (use system)
localStorage.removeItem('memoryGameTheme')
```

---

**Document Version:** 1.0  
**Last Updated:** February 7, 2026  
**Status:** Ready for Execution Phase Testing
