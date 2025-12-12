# 📧 Quick Email Setup

Send test reports directly to your lead and manager via email!

## ⚡ Quick Start (3 steps)

### 1. Configure Email (One-time)
```bash
# Copy example and edit
cp .env.example .env
nano .env
```

Add to `.env`:
```bash
SMTP_USER=your-email@company.com
SMTP_PASS=your-app-password
EMAIL_TO=lead@company.com,manager@company.com
```

### 2. Get Gmail App Password
1. Visit: https://myaccount.google.com/apppasswords
2. Generate password for "Mail" app
3. Copy 16-character code to `.env` as `SMTP_PASS`

### 3. Send Report
```bash
# Run tests and email report (all-in-one)
npm run test:email

# Or just email existing report
npm run email:send
```

## 📖 Full Documentation
- [EMAIL-GUIDE.md](EMAIL-GUIDE.md) - Complete setup and troubleshooting
- [REPORTING.md](REPORTING.md) - Report generation details

## 🎯 Common Commands

```bash
# Full workflow: Test → Report → Email
npm run test:email

# Just send existing report
npm run email:send

# Send to specific people (no .env needed)
node send-email-report.js lead@company.com manager@company.com

# Generate report only
npm run report
```

## 📊 What Gets Emailed

- ✅ Full HTML report in email body (not attachment)
- 📊 Test summary table with pass/fail stats
- 🤖 AI-powered failure analysis
- 🎯 Risk level assessment
- ⏱️ Execution duration
- 📈 Key findings and recommendations

---

**Need Help?** Check [EMAIL-GUIDE.md](EMAIL-GUIDE.md) for detailed setup instructions and troubleshooting.
