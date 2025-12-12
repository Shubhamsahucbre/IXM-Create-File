# 📧 Email Report Guide

## Quick Start - Send Report to Your Lead & Manager

### Step 1: Set Up Email Configuration (One-time setup)

1. **Copy the example file:**
   ```bash
   cp .env.example .env
   ```

2. **Edit `.env` file and add your email settings:**
   ```bash
   # For Gmail (Recommended)
   SMTP_USER=your-email@company.com
   SMTP_PASS=your-app-password
   EMAIL_TO=lead@company.com,manager@company.com
   ```

### Step 2: Get Gmail App Password (If using Gmail)

1. Go to [Google App Passwords](https://myaccount.google.com/apppasswords)
2. Sign in to your Google Account
3. Select app: **Mail**
4. Select device: **Other (Custom name)** → Type "Test Automation"
5. Click **Generate**
6. Copy the 16-character password
7. Paste it in `.env` file as `SMTP_PASS`

### Step 3: Send the Report

**Option A: Send existing report**
```bash
npm run email:send
```

**Option B: Run tests, generate report, and send email (All-in-one)**
```bash
npm run test:email
```

**Option C: Send to specific recipients (without .env)**
```bash
node send-email-report.js lead@company.com manager@company.com
```

---

## Detailed Configuration

### Gmail Setup
```bash
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=yourname@gmail.com
SMTP_PASS=xxxx-xxxx-xxxx-xxxx  # App Password
EMAIL_TO=lead@company.com,manager@company.com
```

### Outlook/Office 365 Setup
```bash
SMTP_HOST=smtp.office365.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=yourname@company.com
SMTP_PASS=your-password
EMAIL_TO=lead@company.com,manager@company.com
```

### Company SMTP Setup
```bash
SMTP_HOST=smtp.yourcompany.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=yourname@yourcompany.com
SMTP_PASS=your-password
EMAIL_TO=lead@yourcompany.com,manager@yourcompany.com
```

---

## Email Features

### What Gets Sent:
- ✅ **HTML Email Body** - Full formatted report (not attachment)
- 📊 **Test Summary Table** - Pass/Fail statistics
- 🤖 **AI Analysis** - Automated failure analysis
- 🎯 **Risk Assessment** - HIGH/MEDIUM/LOW based on pass rate
- 📈 **Key Findings** - Top issues detected
- ⏱️ **Execution Duration** - Total test run time

### Email Subject:
Auto-generated with test results:
```
IXM-EOS Test Automation Report - 87.17% Pass Rate (163/187 Passed)
```

---

## Common Use Cases

### 1. Daily Test Report
```bash
# Add to your CI/CD pipeline or cron job
npm run test:email
```

### 2. Send Report After Manual Testing
```bash
# Run tests
npx cucumber-js --profile ixm --exit

# Generate and send report
npm run report && npm run email:send
```

### 3. Send to Multiple Recipients
```bash
# In .env file:
EMAIL_TO=lead@company.com,manager@company.com,qa-team@company.com
EMAIL_CC=stakeholder@company.com
```

### 4. Custom Subject
```bash
# In .env file:
EMAIL_SUBJECT=Nightly Regression Test Results - IXM-EOS
```

---

## Troubleshooting

### Issue: "Email credentials not configured"
**Solution:**
```bash
# Check .env file exists
ls -la .env

# If not, copy from example
cp .env.example .env

# Edit and add your credentials
nano .env
```

### Issue: "Authentication failed"
**Solutions:**

**For Gmail:**
1. Enable 2-Factor Authentication
2. Generate App Password (not regular password)
3. Use the 16-character app password in `.env`

**For Outlook:**
```bash
# Try with regular password first
# If fails, enable "Less secure apps" or use app password
```

**For Company Email:**
```bash
# Contact IT team for:
# - SMTP server address
# - Port number
# - Authentication requirements
```

### Issue: "Report file not found"
**Solution:**
```bash
# Generate report first
npm run report

# Then send
npm run email:send
```

### Issue: "Connection timeout"
**Solutions:**
```bash
# Check if port 587 is open
telnet smtp.gmail.com 587

# Try alternative port 465 with SSL
SMTP_PORT=465
SMTP_SECURE=true

# Check firewall/proxy settings
```

---

## Security Best Practices

### ✅ DO:
- Use App Passwords (not main password)
- Add `.env` to `.gitignore` (already done)
- Use company email when possible
- Rotate passwords regularly
- Use environment variables in CI/CD

### ❌ DON'T:
- Commit `.env` file to git
- Share your `.env` file
- Use personal email for work reports
- Store passwords in code
- Share app passwords

---

## CI/CD Integration

### GitHub Actions
```yaml
- name: Run Tests and Email Report
  env:
    SMTP_USER: ${{ secrets.SMTP_USER }}
    SMTP_PASS: ${{ secrets.SMTP_PASS }}
    EMAIL_TO: ${{ secrets.EMAIL_TO }}
  run: npm run test:email
```

### Jenkins
```groovy
stage('Email Report') {
  steps {
    withCredentials([
      string(credentialsId: 'smtp-user', variable: 'SMTP_USER'),
      string(credentialsId: 'smtp-pass', variable: 'SMTP_PASS')
    ]) {
      sh 'npm run test:email'
    }
  }
}
```

---

## Testing Email Setup

### Test without running full tests:
```bash
# 1. Generate a quick report from existing results
npm run report

# 2. Send test email to yourself
SMTP_USER=your@email.com \
SMTP_PASS=your-app-pass \
EMAIL_TO=your@email.com \
node send-email-report.js

# 3. Check your inbox
```

---

## Available Commands

| Command | Description |
|---------|-------------|
| `npm run email:send` | Send existing report via email |
| `npm run test:email` | Run tests → Generate report → Send email |
| `npm run report` | Generate HTML report only |
| `npm run test:report` | Run tests → Generate report |
| `node send-email-report.js` | Send with custom recipients |

---

## Example Workflow

```bash
# 1. One-time setup
cp .env.example .env
# Edit .env with your credentials

# 2. Daily use - Full automation
npm run test:email

# 3. Or step by step
npx cucumber-js --profile ixm --exit  # Run tests
npm run report                        # Generate report
npm run email:send                    # Send email

# 4. Verify in your email
# ✅ Check inbox for report
# ✅ Verify report displays correctly
# ✅ Confirm all recipients received it
```

---

## Getting Help

### Email not sending?
```bash
# Run with debug output
DEBUG=nodemailer:* node send-email-report.js
```

### Check SMTP settings
```bash
# Test SMTP connection
node -e "require('nodemailer').createTransport({
  host: 'smtp.gmail.com',
  port: 587,
  auth: { user: 'your@email.com', pass: 'your-pass' }
}).verify().then(console.log).catch(console.error)"
```

### Validate .env file
```bash
# Check if variables are loaded
node -e "require('dotenv').config(); console.log({
  SMTP_USER: process.env.SMTP_USER,
  EMAIL_TO: process.env.EMAIL_TO
})"
```

---

## Support

For issues or questions:
- Check logs from `npm run email:send`
- Verify SMTP credentials
- Test with a simple email first
- Check spam/junk folder
- Contact IT for SMTP server details
