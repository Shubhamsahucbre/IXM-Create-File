/**
 require('dotenv').config();
const nodemailer = require('nodemailer');
const fs = require('node:fs');
const path = require('node:path');ail Report Sender
 * Sends the generated HTML report as email body to specified recipients
 */

require('dotenv').config();
const nodemailer = require('nodemailer');
const fs = require('node:fs');
const path = require('node:path');

// Email Configuration
const config = {
  // Email settings from environment variables or defaults
  smtpHost: process.env.SMTP_HOST || 'smtp.gmail.com',
  smtpPort: process.env.SMTP_PORT || 587,
  smtpSecure: process.env.SMTP_SECURE === 'true' || false, // true for 465, false for other ports
  smtpUser: process.env.SMTP_USER || '', // Your email
  smtpPass: process.env.SMTP_PASS || '', // Your app password

  // Recipients
  toEmails: process.env.EMAIL_TO || '', // Comma-separated: lead@company.com,manager@company.com
  ccEmails: process.env.EMAIL_CC || '', // Optional CC

  // Email content
  subject: process.env.EMAIL_SUBJECT || 'IXM-EOS Test Automation Report',
  reportPath: 'reports/email-report.html',
};

// Helper function to validate email credentials
function validateCredentials() {
  if (!config.smtpUser || !config.smtpPass) {
    console.error('❌ Error: Email credentials not configured!');
    console.log('\n💡 Please set up your email configuration:');
    console.log('   Option 1: Create a .env file with:');
    console.log('   SMTP_USER=your-email@company.com');
    console.log('   SMTP_PASS=your-app-password');
    console.log('   EMAIL_TO=lead@company.com,manager@company.com');
    console.log('\n   Option 2: Pass as command line arguments:');
    console.log(
      '   node send-email-report.js lead@company.com manager@company.com',
    );
    console.log('\n   For Gmail: Use App Password (not your regular password)');
    console.log('   Generate at: https://myaccount.google.com/apppasswords\n');
    process.exit(1);
  }
}

// Helper function to validate and get recipients
function validateRecipients() {
  if (!config.toEmails) {
    // Check command line arguments
    const cliRecipients = process.argv.slice(2);
    if (cliRecipients.length > 0) {
      config.toEmails = cliRecipients.join(',');
    } else {
      console.error('❌ Error: No recipients specified!');
      console.log('   Set EMAIL_TO in .env or pass as arguments:');
      console.log(
        '   node send-email-report.js lead@company.com manager@company.com\n',
      );
      process.exit(1);
    }
  }
}

// Helper function to validate report file exists
function validateReportExists() {
  if (!fs.existsSync(config.reportPath)) {
    console.error(`❌ Error: Report file not found at ${config.reportPath}`);
    console.log('   Please generate the report first: npm run report\n');
    process.exit(1);
  }
}

// Helper function to create email transporter
function createEmailTransporter() {
  console.log('🔧 Configuring email transporter...');
  console.log(`   Host: ${config.smtpHost}:${config.smtpPort}`);
  console.log(`   Secure: ${config.smtpSecure}`);
  console.log(`   User: ${config.smtpUser}`);

  return nodemailer.createTransport({
    host: config.smtpHost,
    port: Number.parseInt(config.smtpPort),
    secure: config.smtpSecure,
    auth: {
      user: config.smtpUser,
      pass: config.smtpPass,
    },
    tls: {
      rejectUnauthorized: false,
      ciphers: 'SSLv3',
    },
    connectionTimeout: 10000,
    greetingTimeout: 10000,
    socketTimeout: 20000,
    debug: process.env.DEBUG === 'true',
    logger: process.env.DEBUG === 'true',
  });
}

async function sendEmailReport() {
  try {
    console.log('\n📧 Preparing to send email report...\n');

    // Validate all prerequisites
    validateCredentials();
    validateRecipients();
    validateReportExists();

    // Read the HTML report
    const htmlContent = fs.readFileSync(config.reportPath, 'utf8');

    // Extract summary info for the email subject
    const testSummary = extractTestSummary(htmlContent);
    const enhancedSubject = `${config.subject} - ${testSummary.passRate}% Pass Rate (${testSummary.passed}/${testSummary.total} Passed)`;

    // Create and verify transporter
    const transporter = createEmailTransporter();

    // Verify connection
    console.log('🔍 Verifying SMTP connection...');
    try {
      await transporter.verify();
      console.log('✅ SMTP connection verified successfully');
    } catch (verifyError) {
      console.log(
        '⚠️  Connection verification failed, but attempting to send anyway...',
      );
      console.log(`   Error: ${verifyError.message}`);
    }

    // Prepare email options
    const mailOptions = {
      from: `"IXM-EOS Test Automation" <${config.smtpUser}>`,
      to: config.toEmails,
      cc: config.ccEmails || undefined,
      subject: enhancedSubject,
      html: htmlContent,
      // Alternative plain text version
      text: generatePlainTextVersion(testSummary),
    };

    // Send email
    console.log('📤 Sending email report...');
    console.log(`   To: ${config.toEmails}`);
    if (config.ccEmails) {
      console.log(`   CC: ${config.ccEmails}`);
    }
    console.log(`   Subject: ${enhancedSubject}`);

    const info = await transporter.sendMail(mailOptions);

    console.log('\n✅ Email sent successfully!');
    console.log(`   Message ID: ${info.messageId}`);
    console.log(`   Recipients: ${config.toEmails}`);
    console.log('\n📊 Email Content:');
    console.log(`   Total Tests: ${testSummary.total}`);
    console.log(`   ✅ Passed: ${testSummary.passed}`);
    console.log(`   ❌ Failed: ${testSummary.failed}`);
    console.log(`   ⏭️  Skipped: ${testSummary.skipped}`);
    console.log(`   📈 Pass Rate: ${testSummary.passRate}%`);
    console.log(`   ⏱️  Duration: ${testSummary.duration}\n`);
  } catch (error) {
    console.error('\n❌ Error sending email:', error.message);

    if (error.code === 'EAUTH') {
      console.log('\n💡 Authentication failed. Common fixes:');
      console.log('   • For Gmail: Use App Password, not regular password');
      console.log('   • Enable "Less secure app access" or use App Password');
      console.log('   • Check SMTP_USER and SMTP_PASS in .env file');
      console.log(
        '\n   Get Gmail App Password: https://myaccount.google.com/apppasswords',
      );
    } else if (
      error.code === 'ECONNECTION' ||
      error.message.includes('Greeting never received')
    ) {
      console.log('\n💡 Connection failed. Try these fixes:');
      console.log('   1. Check SMTP_HOST and SMTP_PORT settings in .env');
      console.log('   2. Try port 465 with SMTP_SECURE=true for SSL');
      console.log('   3. Try port 587 with SMTP_SECURE=false for TLS');
      console.log('   4. Check your firewall/antivirus settings');
      console.log('   5. Verify your internet connection');
      console.log('\n   Common SMTP Settings:');
      console.log('   Gmail:   smtp.gmail.com:587 (TLS) or :465 (SSL)');
      console.log('   Outlook: smtp.office365.com:587');
      console.log('\n   Current Settings:');
      console.log(`   SMTP_HOST=${config.smtpHost}`);
      console.log(`   SMTP_PORT=${config.smtpPort}`);
      console.log(`   SMTP_SECURE=${config.smtpSecure}`);
    } else if (error.code === 'ETIMEDOUT') {
      console.log('\n💡 Connection timeout. Try:');
      console.log('   • Check if port is blocked by firewall');
      console.log('   • Try alternative port (465 or 587)');
      console.log('   • Check if you need VPN to access SMTP server');
    } else {
      console.log('\n💡 General troubleshooting:');
      console.log('   • Verify .env file exists and has correct values');
      console.log('   • Check SMTP credentials are correct');
      console.log('   • Try running with DEBUG=true for more details:');
      console.log('     DEBUG=true npm run email:send');
    }

    console.log('\n📖 Full documentation: EMAIL-GUIDE.md\n');

    process.exit(1);
  }
}

/**
 * Extract test summary from HTML content
 */
function extractTestSummary(html) {
  const summary = {
    total: 0,
    passed: 0,
    failed: 0,
    skipped: 0,
    passRate: '0.00',
    duration: 'N/A',
  };

  try {
    // Extract values from the HTML table
    const totalMatch = html.match(/<td>(\d+)<\/td>/);
    const passedMatch = html.match(/<td class="stat-value passed">(\d+)<\/td>/);
    const failedMatch = html.match(/<td class="stat-value failed">(\d+)<\/td>/);
    const skippedMatch = html.match(
      /<td class="stat-value skipped">(\d+)<\/td>/,
    );
    const rateMatch = html.match(/<td class="stat-value rate">([\d.]+)%<\/td>/);
    const durationMatch = html.match(
      /<td>([\d]+ Hours [\d]+ Minutes [\d]+ Seconds)<\/td>/,
    );

    if (totalMatch) summary.total = Number.parseInt(totalMatch[1]);
    if (passedMatch) summary.passed = Number.parseInt(passedMatch[1]);
    if (failedMatch) summary.failed = Number.parseInt(failedMatch[1]);
    if (skippedMatch) summary.skipped = Number.parseInt(skippedMatch[1]);
    if (rateMatch) summary.passRate = rateMatch[1];
    if (durationMatch) summary.duration = durationMatch[1];
  } catch (error) {
    console.warn('⚠️  Warning: Could not extract full summary from report');
  }

  return summary;
}

/**
 * Generate plain text version for email clients that don't support HTML
 */
function generatePlainTextVersion(summary) {
  return `
IXM-EOS Test Automation Report
================================

Test Execution Summary:
-----------------------
Total Tests: ${summary.total}
Passed:      ${summary.passed}
Failed:      ${summary.failed}
Skipped:     ${summary.skipped}
Pass Rate:   ${summary.passRate}%
Duration:    ${summary.duration}

Please view the HTML version of this email for detailed results and analysis.

Generated: ${new Date().toLocaleString('en-US', {
    timeZone: 'America/New_York',
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  })}

---
IXM-EOS Automation Framework | CBRE
`;
}

// Run the email sender
sendEmailReport();
