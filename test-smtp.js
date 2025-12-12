/**
 * Test SMTP Connection
 * Quick diagnostic tool to test your email configuration
 */

require('dotenv').config();
const nodemailer = require('nodemailer');

const config = {
  smtpHost: process.env.SMTP_HOST || 'smtp.gmail.com',
  smtpPort: process.env.SMTP_PORT || 587,
  smtpSecure: process.env.SMTP_SECURE === 'true' || false,
  smtpUser: process.env.SMTP_USER || '',
  smtpPass: process.env.SMTP_PASS || '',
};

console.log('\n🔍 Testing SMTP Connection...\n');
console.log('Configuration:');
console.log('═'.repeat(50));
console.log(`Host:     ${config.smtpHost}`);
console.log(`Port:     ${config.smtpPort}`);
console.log(
  `Secure:   ${config.smtpSecure ? 'Yes (SSL)' : 'No (TLS/STARTTLS)'}`,
);
console.log(`User:     ${config.smtpUser || '(not set)'}`);
console.log(`Password: ${config.smtpPass ? '****** (set)' : '(not set)'}`);
console.log('═'.repeat(50));

if (!config.smtpUser || !config.smtpPass) {
  console.log('\n❌ Missing credentials!');
  console.log('Please set SMTP_USER and SMTP_PASS in .env file\n');
  process.exit(1);
}

async function testConnection() {
  try {
    console.log('\n⏳ Creating transporter...');

    const transporter = nodemailer.createTransport({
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
      debug: true,
      logger: true,
    });

    console.log('⏳ Verifying connection...');
    await transporter.verify();

    console.log('\n✅ SUCCESS! SMTP connection is working!\n');
    console.log('Your email configuration is correct.');
    console.log('You can now use: npm run email:send\n');
  } catch (error) {
    console.log('\n❌ CONNECTION FAILED!\n');
    console.log('Error:', error.message);
    console.log('Code:', error.code || 'N/A');

    console.log('\n💡 Troubleshooting Tips:\n');

    if (error.code === 'EAUTH') {
      console.log('Authentication Error:');
      console.log('  • For Gmail: Use App Password (not regular password)');
      console.log('  • Generate at: https://myaccount.google.com/apppasswords');
      console.log('  • Make sure 2FA is enabled on Gmail');
    } else if (
      error.message.includes('Greeting never received') ||
      error.code === 'ECONNECTION'
    ) {
      console.log('Connection Error:');
      console.log('  • Wrong port or host');
      console.log('  • Firewall blocking connection');
      console.log('  • Try these alternatives:\n');
      console.log('    Gmail with SSL (port 465):');
      console.log('      SMTP_HOST=smtp.gmail.com');
      console.log('      SMTP_PORT=465');
      console.log('      SMTP_SECURE=true\n');
      console.log('    Gmail with TLS (port 587):');
      console.log('      SMTP_HOST=smtp.gmail.com');
      console.log('      SMTP_PORT=587');
      console.log('      SMTP_SECURE=false\n');
      console.log('    Outlook:');
      console.log('      SMTP_HOST=smtp.office365.com');
      console.log('      SMTP_PORT=587');
      console.log('      SMTP_SECURE=false');
    } else if (error.code === 'ETIMEDOUT') {
      console.log('Timeout Error:');
      console.log('  • Port is blocked by firewall');
      console.log('  • Check antivirus settings');
      console.log('  • Try different port');
    }

    console.log('\n📖 See EMAIL-GUIDE.md for more help\n');
    process.exit(1);
  }
}

testConnection();
