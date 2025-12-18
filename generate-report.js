/**
 * Generate Enhanced HTML Test Report
 * This script generates a professional, emailable HTML report from Cucumber JSON results
 */

const reporter = require('cucumber-html-reporter');
const fs = require('node:fs');
const path = require('node:path');

// Report configuration
const options = {
  theme: 'bootstrap',
  jsonFile: 'reports/cucumber-report.json',
  output: 'reports/enhanced-report.html',
  reportSuiteAsScenarios: true,
  scenarioTimestamp: true,
  launchReport: false,
  metadata: {
    'App Name': 'EOS',
    'Test Type': 'API Automation',
    Browser: 'N/A (API Tests)',
    Platform: process.platform,
    Executed: new Date().toLocaleString('en-US', {
      timeZone: 'America/New_York',
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
      second: '2-digit',
    }),
  },
  name: 'EOS API Automation Test Results',
  brandTitle: 'CBRE - EOS Test Automation',
  storeScreenshots: false,
  noInlineScreenshots: false,
  screenshotsDirectory: 'reports/screenshots/',
  columnLayout: 2,
};

try {
  // Check if JSON report exists
  if (!fs.existsSync(options.jsonFile)) {
    console.error(`❌ Error: JSON report not found at ${options.jsonFile}`);
    process.exit(1);
  }

  // Read and analyze the JSON report
  const jsonReport = JSON.parse(fs.readFileSync(options.jsonFile, 'utf8'));

  let totalScenarios = 0;
  let passedScenarios = 0;
  let failedScenarios = 0;
  let skippedScenarios = 0;
  let totalDuration = 0;

  jsonReport.forEach((feature) => {
    feature.elements.forEach((scenario) => {
      totalScenarios++;
      totalDuration += scenario.steps.reduce(
        (sum, step) => sum + (step.result.duration || 0),
        0,
      );

      const scenarioStatus = scenario.steps.every(
        (step) => step.result.status === 'passed',
      )
        ? 'passed'
        : scenario.steps.some((step) => step.result.status === 'failed')
          ? 'failed'
          : 'skipped';

      if (scenarioStatus === 'passed') passedScenarios++;
      else if (scenarioStatus === 'failed') failedScenarios++;
      else skippedScenarios++;
    });
  });

  // Convert nanoseconds to readable format
  const durationSeconds = Math.floor(totalDuration / 1000000000);
  const hours = Math.floor(durationSeconds / 3600);
  const minutes = Math.floor((durationSeconds % 3600) / 60);
  const seconds = durationSeconds % 60;

  const passRate =
    totalScenarios > 0
      ? ((passedScenarios / totalScenarios) * 100).toFixed(2)
      : 0;

  console.log('\n📊 Test Execution Summary:');
  console.log('═'.repeat(60));
  console.log(`Total Tests:    ${totalScenarios}`);
  console.log(`✅ Passed:      ${passedScenarios}`);
  console.log(`❌ Failed:      ${failedScenarios}`);
  console.log(`⏭️  Skipped:     ${skippedScenarios}`);
  console.log(`📈 Pass Rate:   ${passRate}%`);
  console.log(`⏱️  Duration:    ${hours}h ${minutes}m ${seconds}s`);
  console.log('═'.repeat(60));

  // Generate the standard HTML report
  reporter.generate(options);

  // Create enhanced custom HTML report
  const enhancedHtml = generateEnhancedReport({
    totalScenarios,
    passedScenarios,
    failedScenarios,
    skippedScenarios,
    passRate,
    duration: `${hours} Hours ${minutes} Minutes ${seconds} Seconds`,
    jsonReport,
  });

  fs.writeFileSync('reports/email-report.html', enhancedHtml);

  console.log('\n✅ Reports generated successfully!');
  console.log(`📄 Standard Report: ${path.resolve(options.output)}`);
  console.log(`📧 Email Report: ${path.resolve('reports/email-report.html')}`);
  console.log('\n💡 Tip: Open email-report.html to send via email\n');
} catch (error) {
  console.error('❌ Error generating report:', error.message);
  process.exit(1);
}

/**
 * Generate enhanced HTML report similar to the reference image
 */
function generateEnhancedReport(data) {
  const riskLevel =
    data.passRate >= 95 ? 'LOW' : data.passRate >= 85 ? 'MEDIUM' : 'HIGH';
  const riskColor =
    data.passRate >= 95
      ? '#4CAF50'
      : data.passRate >= 85
        ? '#FF9800'
        : '#F44336';

  // Analyze failures
  const failureAnalysis = analyzeFailures(data.jsonReport);

  return `<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IXM-EOS Test Results</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            padding: 20px;
            line-height: 1.6;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header {
            text-align: center;
            margin-bottom: 40px;
            border-bottom: 3px solid #00a758;
            padding-bottom: 20px;
        }
        .logo {
            font-size: 48px;
            font-weight: bold;
            color: #00a758;
            margin-bottom: 10px;
        }
        h1 {
            color: #333;
            font-size: 32px;
            margin-top: 10px;
        }
        .summary-section {
            margin: 30px 0;
        }
        .summary-title {
            font-size: 24px;
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .summary-title::before {
            content: '✓';
            display: inline-block;
            width: 30px;
            height: 30px;
            background: #00a758;
            color: white;
            border-radius: 50%;
            text-align: center;
            line-height: 30px;
            font-size: 20px;
        }
        .stats-table {
            width: 100%;
            margin: 20px 0;
            border-collapse: collapse;
            background: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .stats-table thead {
            background: #f9f9f9;
            border-bottom: 2px solid #e0e0e0;
        }
        .stats-table th {
            padding: 15px;
            text-align: center;
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        .stats-table td {
            padding: 15px;
            text-align: center;
            font-size: 16px;
            font-weight: bold;
            color: #333;
            border-bottom: 1px solid #f0f0f0;
        }
        .stats-table tbody tr:hover {
            background: #f9f9f9;
        }
        .stat-value.passed { color: #4CAF50; }
        .stat-value.failed { color: #F44336; }
        .stat-value.skipped { color: #FF9800; }
        .stat-value.rate { color: #00a758; }
        .risk-banner {
            background: ${riskColor};
            color: white;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            margin: 30px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .risk-banner::before {
            content: '⚠';
            font-size: 24px;
        }
        .analysis-section {
            background: #f0f7ff;
            border-left: 4px solid #2196F3;
            padding: 20px;
            margin: 20px 0;
            border-radius: 4px;
        }
        .analysis-title {
            font-size: 20px;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .analysis-title::before {
            content: '🤖';
            font-size: 24px;
        }
        .executive-summary {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 20px;
            margin: 20px 0;
            border-radius: 4px;
        }
        .findings-section {
            margin: 20px 0;
        }
        .findings-title {
            font-size: 18px;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .findings-title::before {
            content: '🔍';
            font-size: 20px;
        }
        .findings-list {
            list-style: none;
            padding-left: 0;
        }
        .findings-list li {
            padding: 8px 0 8px 30px;
            position: relative;
            color: #555;
        }
        .findings-list li::before {
            content: '•';
            position: absolute;
            left: 10px;
            color: #00a758;
            font-weight: bold;
            font-size: 20px;
        }
        .failure-details {
            margin: 20px 0;
        }
        .failure-item {
            background: #fff5f5;
            border-left: 4px solid #f44336;
            padding: 15px;
            margin: 10px 0;
            border-radius: 4px;
        }
        .failure-title {
            font-weight: 600;
            color: #d32f2f;
            margin-bottom: 8px;
        }
        .failure-message {
            color: #666;
            font-family: monospace;
            font-size: 12px;
            background: #f9f9f9;
            padding: 10px;
            border-radius: 4px;
            overflow-x: auto;
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 2px solid #e0e0e0;
            color: #666;
            font-size: 14px;
        }
        .progress-bar {
            height: 30px;
            background: #e0e0e0;
            border-radius: 15px;
            overflow: hidden;
            margin: 20px 0;
        }
        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #4CAF50, #8BC34A);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            transition: width 0.3s ease;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="logo">CBRE</div>
            <h1>EOS API Automation Test Results</h1>
        </div>

        <div class="summary-section">
            <h2 class="summary-title">Test Execution Summary</h2>
            
            <table class="stats-table">
                <thead>
                    <tr>
                        <th>Total Tests</th>
                        <th>Passed</th>
                        <th>Failed</th>
                        <th>Skipped</th>
                        <th>Pass Rate</th>
                        <th>Duration</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>${data.totalScenarios}</td>
                        <td class="stat-value passed">${data.passedScenarios}</td>
                        <td class="stat-value failed">${data.failedScenarios}</td>
                        <td class="stat-value skipped">${data.skippedScenarios}</td>
                        <td class="stat-value rate">${data.passRate}%</td>
                        <td>${data.duration}</td>
                    </tr>
                </tbody>
            </table>

            <div class="progress-bar">
                <div class="progress-fill" style="width: ${data.passRate}%">
                    ${data.passRate}% Pass Rate
                </div>
            </div>
        </div>

        <div class="analysis-section">
            <h2 class="analysis-title">AI Analysis on Test Logs</h2>
            
            <div class="risk-banner">
                Risk Level: ${riskLevel}
            </div>

            <div class="executive-summary">
                <h3 style="margin-bottom: 10px;">Executive Summary</h3>
                <p>${failureAnalysis.summary}</p>
            </div>

            <div class="findings-section">
                <h3 class="findings-title">Key Findings</h3>
                <ul class="findings-list">
                    ${failureAnalysis.keyFindings.map((finding) => `<li>${finding}</li>`).join('')}
                </ul>
            </div>
        </div>

        ${
          data.failedScenarios > 0
            ? `
        <div class="failure-details">
            <h2 class="summary-title">Failure Analysis</h2>
            ${failureAnalysis.failures
              .slice(0, 10)
              .map(
                (failure) => `
                <div class="failure-item">
                    <div class="failure-title">❌ ${failure.scenario}</div>
                    <div style="font-size: 12px; color: #888; margin: 5px 0;">
                        Feature: ${failure.feature}
                    </div>
                    <div class="failure-message">${failure.error}</div>
                </div>
            `,
              )
              .join('')}
            ${
              failureAnalysis.failures.length > 10
                ? `
                <div style="text-align: center; padding: 20px; color: #666;">
                    ... and ${failureAnalysis.failures.length - 10} more failures
                </div>
            `
                : ''
            }
        </div>
        `
            : ''
        }

        <div class="footer">
            <p>Generated on ${new Date().toLocaleString('en-US', {
              timeZone: 'America/New_York',
              weekday: 'long',
              year: 'numeric',
              month: 'long',
              day: 'numeric',
              hour: '2-digit',
              minute: '2-digit',
              second: '2-digit',
            })}</p>
            <p>EOS Automation Framework | CBRE</p>
        </div>
    </div>
</body>
</html>`;
}

/**
 * Analyze failures and generate insights
 */
function analyzeFailures(jsonReport) {
  const failures = [];
  const errorTypes = {};

  jsonReport.forEach((feature) => {
    feature.elements.forEach((scenario) => {
      const failedSteps = scenario.steps.filter(
        (step) => step.result.status === 'failed',
      );

      if (failedSteps.length > 0) {
        failedSteps.forEach((step) => {
          const error = step.result.error_message || 'Unknown error';
          failures.push({
            feature: feature.name,
            scenario: scenario.name,
            step: step.name,
            error: error.split('\n').slice(0, 3).join('\n'), // First 3 lines
          });

          // Categorize error types
          if (error.includes('403') || error.includes('Access Denied')) {
            errorTypes.permission = (errorTypes.permission || 0) + 1;
          } else if (error.includes('404')) {
            errorTypes.notFound = (errorTypes.notFound || 0) + 1;
          } else if (error.includes('400')) {
            errorTypes.validation = (errorTypes.validation || 0) + 1;
          } else if (error.includes('500')) {
            errorTypes.server = (errorTypes.server || 0) + 1;
          } else if (
            error.includes('timeout') ||
            error.includes('performance')
          ) {
            errorTypes.performance = (errorTypes.performance || 0) + 1;
          } else {
            errorTypes.other = (errorTypes.other || 0) + 1;
          }
        });
      }
    });
  });

  // Generate summary and key findings
  const summary =
    failures.length > 0
      ? `Test execution completed with ${failures.length} failure${failures.length > 1 ? 's' : ''} out of ${jsonReport.reduce((sum, f) => sum + f.elements.length, 0)} total tests. Failures primarily involve ${Object.keys(errorTypes).slice(0, 3).join(', ')} issues.`
      : 'All tests passed successfully with no failures detected.';

  const keyFindings = [];

  if (errorTypes.permission) {
    keyFindings.push(
      `${errorTypes.permission} permission/access denied errors require role verification`,
    );
  }
  if (errorTypes.validation) {
    keyFindings.push(
      `${errorTypes.validation} validation failures indicate data integrity issues`,
    );
  }
  if (errorTypes.notFound) {
    keyFindings.push(
      `${errorTypes.notFound} endpoint not found errors need API verification`,
    );
  }
  if (errorTypes.server) {
    keyFindings.push(
      `${errorTypes.server} server errors indicate backend stability concerns`,
    );
  }
  if (errorTypes.performance) {
    keyFindings.push('Performance issues detected affecting user experience');
  }
  if (keyFindings.length === 0) {
    keyFindings.push('All test scenarios executed successfully');
    keyFindings.push('No critical issues detected in current test run');
    keyFindings.push('API endpoints responding as expected');
  }

  return { summary, keyFindings, failures, errorTypes };
}
