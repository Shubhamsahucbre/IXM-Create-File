# Test Reporting Guide

## Overview
This framework generates professional, emailable HTML test reports similar to enterprise test management systems.

## Generated Reports

### 1. Email Report (`reports/email-report.html`)
**Purpose**: Professional report for sharing via email with stakeholders
- ✅ Clean, modern design matching CBRE branding
- 📊 Executive summary with key metrics
- 🤖 AI-powered failure analysis
- 🎯 Risk level assessment
- 📧 Optimized for email clients

### 2. Enhanced Report (`reports/enhanced-report.html`)
**Purpose**: Detailed Bootstrap-styled report with full test breakdown
- 📈 Detailed scenario breakdown
- ⏱️ Timing information
- 📸 Screenshot support
- 🔍 Searchable and filterable

### 3. Standard Reports
- `reports/index.html` - Standard Cucumber HTML report
- `reports/cucumber-report.json` - JSON data (used by report generator)
- `reports/cucumber-report.xml` - JUnit XML for CI/CD integration

## How to Use

### Option 1: Run Tests and Generate Report
```bash
# Run all IXM tests and generate report
npm run test:report
```

### Option 2: Generate Report from Existing Test Results
```bash
# Generate report from existing JSON
npm run report
```

### Option 3: Manual Test Run + Report
```bash
# Run specific tests
npx cucumber-js --profile ixm --exit

# Then generate report
npm run report
```

## Opening Reports

### For Email Sharing
```bash
# macOS
open reports/email-report.html

# Windows
start reports/email-report.html

# Linux
xdg-open reports/email-report.html
```

### Sending via Email
1. Open `reports/email-report.html` in your browser
2. Right-click and select "Save As" or press `Ctrl+S` / `Cmd+S`
3. Attach the HTML file to your email
4. Or copy the HTML content and paste directly into email body (for most email clients)

## Report Features

### Test Execution Summary
- **Total Tests**: Count of all scenarios executed
- **Passed/Failed/Skipped**: Breakdown of test results
- **Pass Rate**: Percentage of successful tests
- **Duration**: Total execution time

### AI Analysis Section
- **Risk Level**: Automatic risk assessment (HIGH/MEDIUM/LOW)
  - HIGH: Pass rate < 85%
  - MEDIUM: Pass rate 85-95%
  - LOW: Pass rate > 95%
- **Executive Summary**: Overview of test run
- **Key Findings**: Top issues and patterns detected

### Failure Analysis
- First 10 failures shown with full details
- Error categorization:
  - Permission/Access errors (403)
  - Not Found errors (404)
  - Validation errors (400)
  - Server errors (500)
  - Performance/timeout issues

## Customization

### Modify Report Branding
Edit `generate-report.js`:
```javascript
// Line ~15: Change metadata
metadata: {
  'App Name': 'Your App Name',
  'Test Type': 'API Automation',
  // ...
}

// Line ~120: Change logo
<div class="logo">YOUR COMPANY</div>
```

### Adjust Risk Thresholds
Edit `generate-report.js`:
```javascript
// Line ~102: Modify risk calculation
const riskLevel = data.passRate >= 95 ? 'LOW' : 
                  data.passRate >= 85 ? 'MEDIUM' : 'HIGH';
```

## CI/CD Integration

### GitHub Actions
```yaml
- name: Run Tests and Generate Report
  run: npm run test:report

- name: Upload Report
  uses: actions/upload-artifact@v3
  with:
    name: test-report
    path: reports/email-report.html
```

### Jenkins
```groovy
stage('Test & Report') {
  steps {
    sh 'npm run test:report'
    publishHTML([
      reportDir: 'reports',
      reportFiles: 'email-report.html',
      reportName: 'Test Report'
    ])
  }
}
```

## Troubleshooting

### Report Not Generated
**Error**: "JSON report not found"
**Solution**: Ensure tests have run first:
```bash
npx cucumber-js --profile ixm --exit
npm run report
```

### Empty Report
**Error**: No test data shown
**Solution**: Check if `reports/cucumber-report.json` has data:
```bash
cat reports/cucumber-report.json
```

### Report Not Opening
**Solution**: Use full path:
```bash
# macOS/Linux
open "$(pwd)/reports/email-report.html"

# Windows
start "%CD%\reports\email-report.html"
```

## Best Practices

1. **Always generate report after test runs** to capture latest results
2. **Archive reports** with timestamps for historical tracking
3. **Review failure analysis** before escalating issues
4. **Share email-report.html** with non-technical stakeholders
5. **Use enhanced-report.html** for detailed debugging

## Example Workflow

```bash
# 1. Run your tests
npx cucumber-js --profile ixm --exit --tags "@smoke"

# 2. Generate reports
npm run report

# 3. Open email report
open reports/email-report.html

# 4. Share with team
# Attach email-report.html to your email or paste content
```

## Report Metrics Explained

| Metric | Description |
|--------|-------------|
| **Total Tests** | Number of scenarios executed |
| **Passed** | Scenarios with all steps passing |
| **Failed** | Scenarios with at least one failure |
| **Skipped** | Scenarios not executed |
| **Pass Rate** | (Passed / Total) × 100 |
| **Duration** | Total execution time (H:M:S) |

## Support

For issues or questions:
- Check logs in `reports/cucumber-report.json`
- Review console output from `npm run report`
- Ensure Node.js version >= 20
- Verify all dependencies installed: `npm install`
