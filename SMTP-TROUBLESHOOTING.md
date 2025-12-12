# 🔧 SMTP Connection Troubleshooting

## Current Issue: "Greeting never received" with Office 365

Your configuration:
- **Host**: smtp.office365.com
- **Port**: 587
- **User**: nayakanti.balasabareesh@cbre.com

### Why This Happens with Office 365

1. **SMTP AUTH might be disabled** in your Office 365 account
2. **Corporate firewall** blocking outbound SMTP connections
3. **Modern authentication** required instead of basic auth

---

## ✅ Solutions (Try in order)

### Solution 1: Enable SMTP AUTH in Office 365 (Office Admin Required)

If you're on Office 365, SMTP might be disabled by default:

1. Ask your IT admin to enable "SMTP AUTH" for your account
2. Or check if you can enable it yourself:
   - Go to [Office 365 Admin Center](https://admin.microsoft.com)
   - Users → Active users → Your account
   - Mail → Manage email apps
   - Enable "Authenticated SMTP"

### Solution 2: Use Gmail Instead (Recommended - Easiest)

Gmail works more reliably for automated emails:

1. **Get a Gmail account** (personal or create test account)
2. **Enable 2-Factor Authentication** on Gmail
3. **Generate App Password**:
   - Go to: https://myaccount.google.com/apppasswords
   - Select "Mail" and "Other"
   - Copy the 16-character password

4. **Update your `.env` file**:
```bash
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=your-gmail@gmail.com
SMTP_PASS=xxxx-xxxx-xxxx-xxxx  # 16-char app password
EMAIL_TO=nayakanti.balasabareesh@cbre.com,your-lead@cbre.com
```

5. **Test again**:
```bash
npm run email:test
```

### Solution 3: Try Office 365 with Different Settings

Update `.env`:
```bash
# Option A: Try port 25
SMTP_HOST=smtp.office365.com
SMTP_PORT=25
SMTP_SECURE=false

# Option B: Try with SSL
SMTP_HOST=smtp.office365.com
SMTP_PORT=465
SMTP_SECURE=true

# Option C: Try direct send (requires authentication)
SMTP_HOST=outlook.office365.com
SMTP_PORT=587
SMTP_SECURE=false
```

Test after each change:
```bash
npm run email:test
```

### Solution 4: Check with Your IT Team

Ask your IT department:
1. "Is outbound SMTP on port 587/465 blocked?"
2. "What SMTP server should I use for automated emails?"
3. "Can you enable SMTP AUTH for my Office 365 account?"
4. "Do you have an internal SMTP relay I can use?"

They might provide:
```bash
SMTP_HOST=mail.cbre.com  # or similar internal server
SMTP_PORT=25 or 587
# May not require authentication for internal use
```

### Solution 5: Use SendGrid (Free Tier Available)

If corporate email doesn't work, use SendGrid:

1. Sign up at: https://sendgrid.com (Free: 100 emails/day)
2. Create API Key
3. Update `.env`:
```bash
SMTP_HOST=smtp.sendgrid.net
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=apikey
SMTP_PASS=your-sendgrid-api-key-here
EMAIL_TO=your-lead@cbre.com,manager@cbre.com
```

---

## 🧪 Quick Tests

### Test 1: Check if port is open
```bash
# macOS/Linux
nc -zv smtp.office365.com 587

# Windows
Test-NetConnection -ComputerName smtp.office365.com -Port 587
```

### Test 2: Test with curl
```bash
curl -v telnet://smtp.office365.com:587
```

If these fail, your firewall is blocking SMTP.

### Test 3: Try from home network
If you're on corporate VPN or office network, try from:
- Home network
- Mobile hotspot
- Coffee shop WiFi

This helps identify if it's a corporate firewall issue.

---

## 📝 Current Diagnosis

Based on your output:
```
Connection established to 52.98.94.210:587
Greeting never received
```

**What this means**:
- ✅ Port is NOT blocked (connection established)
- ❌ SMTP server not responding with greeting
- 🔍 Likely: SMTP AUTH disabled or authentication issue

**Recommended Action**: 
1. Try **Gmail** first (easiest solution)
2. Contact IT if Gmail doesn't work for you
3. Ask about internal SMTP relay servers

---

## 💡 Quick Fix: Use Gmail

**Fastest solution to get working RIGHT NOW:**

```bash
# Edit .env file
nano .env

# Replace Office 365 settings with:
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=your-gmail@gmail.com
SMTP_PASS=your-16-char-app-password
EMAIL_TO=nayakanti.balasabareesh@cbre.com

# Get app password from:
# https://myaccount.google.com/apppasswords

# Test
npm run email:test

# Send report
npm run email:send
```

---

## 🆘 Still Not Working?

Run with debug mode:
```bash
DEBUG=true npm run email:test
```

Share the output with your IT team or post in the team chat for help.

---

**Bottom line**: Office 365 SMTP often requires admin approval or doesn't work due to corporate security. **Gmail is the fastest workaround** for automated test reports.
