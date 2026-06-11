# ISP Management System

একটি সম্পূর্ণ ISP (Internet Service Provider) গ্রাহক ব্যবস্থাপনা সিস্টেম যা Node.js এবং MySQL দিয়ে তৈরি।

## ফিচার

### ১. গ্রাহক ব্যবস্থাপনা
- গ্রাহক নিবন্ধন এবং প্রোফাইল ম্যানেজমেন্ট
- গ্রাহক পোর্টাল
- সেবা সক্রিয়করণ/নিষ্ক্রিয়করণ

### ২. বিলিং এবং পেমেন্ট
- মাসিক বিলিং স্বয়ংক্রিয়করণ
- পেমেন্ট ট্র্যাকিং
- PDF ইনভয়েস জেনারেশন

### ৩. সেবা পরিকল্পনা
- বিভিন্ন ইন্টারনেট প্যাকেজ
- প্যাকেজ কাস্টমাইজেশন

### ৪. কর্মী ব্যবস্থাপনা
- কর্মী নিবন্ধন এবং ভূমিকা অনুযায়ী অনুমতি
- কর্মী কর্মক্ষমতা ট্র্যাকিং

### ৫. রিপোর্ট এবং বিশ্লেষণ
- রাজস্ব রিপোর্ট
- গ্রাহক বিশ্লেষণ
- সেবা ব্যবহার রিপোর্ট

### ৬. বিজ্ঞপ্তি সিস্টেম
- ইমেল নোটিফিকেশন
- SMS বিজ্ঞপ্তি (Twilio)
- পুশ নোটিফিকেশন

### ৭. সেবা ব্যবহার ট্র্যাকিং
- মাসিক ডেটা ব্যবহার ট্র্যাকিং
- স্পিড টেস্ট রেকর্ড
- আপটাইম মনিটরিং

## প্রযুক্তি স্ট্যাক

- **Backend:** Node.js + Express.js
- **Database:** MySQL
- **Authentication:** JWT (JSON Web Tokens)
- **Email:** Nodemailer
- **SMS:** Twilio
- **PDF Generation:** PDFKit
- **Frontend:** HTML, CSS, JavaScript (Responsive)

## ইনস্টলেশন

### প্রয়োজনীয়তা
- Node.js (v14+)
- MySQL (v5.7+)
- npm বা yarn

### স্টেপ ১: Repository ক্লোন করুন
```bash
git clone https://github.com/eakub329131/isp-management-system.git
cd isp-management-system
```

### স্টেপ ২: Dependencies ইনস্টল করুন
```bash
npm install
```

### স্টেপ ৩: ডেটাবেস সেটআপ করুন
```bash
mysql -u root -p
CREATE DATABASE isp_management;
USE isp_management;
source database/schema.sql;
```

### স্টেপ ৪: .env ফাইল তৈরি করুন
```bash
cp .env.example .env
```
`.env` ফাইল এডিট করে আপনার কনফিগারেশন যোগ করুন।

### স্টেপ ৫: সার্ভার চালু করুন
```bash
npm run dev
```

সার্ভার `http://localhost:3000` এ চলবে।

## API এন্ডপয়েন্ট

### গ্রাহক এন্ডপয়েন্ট
- `POST /api/customers/register` - নতুন গ্রাহক নিবন্ধন
- `GET /api/customers/:id` - গ্রাহক বিবরণ পান
- `PUT /api/customers/:id` - গ্রাহক আপডেট করুন
- `GET /api/customers` - সব গ্রাহক পান (Admin)

### বিলিং এন্ডপয়েন্ট
- `GET /api/billing/invoice/:customerId` - ইনভয়েস পান
- `POST /api/billing/payment` - পেমেন্ট প্রক্রিয়া করুন
- `GET /api/billing/history/:customerId` - পেমেন্ট ইতিহাস

### সেবা পরিকল্পনা এন্ডপয়েন্ট
- `GET /api/plans` - সব প্ল্যান পান
- `POST /api/plans` - নতুন প্ল্যান তৈরি করুন (Admin)
- `PUT /api/plans/:id` - প্ল্যান আপডেট করুন (Admin)

### কর্মী ব্যবস্থাপনা
- `POST /api/staff` - কর্মী যোগ করুন
- `GET /api/staff` - সব কর্মী পান
- `PUT /api/staff/:id` - কর্মী আপডেট করুন

### রিপোর্ট এন্ডপয়েন্ট
- `GET /api/reports/revenue` - রাজস্ব রিপোর্ট
- `GET /api/reports/customers` - গ্রাহক রিপোর্ট
- `GET /api/reports/usage` - ব্যবহার রিপোর্ট

## ফোল্ডার স্ট্রাকচার

```
isp-management-system/
├── config/
│   └── database.js
├── controllers/
│   ├── authController.js
│   ├── customerController.js
│   ├── billingController.js
│   ├── planController.js
│   ├── staffController.js
│   ├── reportController.js
│   └── notificationController.js
├── routes/
│   ├── auth.js
│   ├── customers.js
│   ├── billing.js
│   ├── plans.js
│   ├── staff.js
│   ├── reports.js
│   └── notifications.js
├── middleware/
│   ├── auth.js
│   └── validation.js
├── utils/
│   ├── email.js
│   ├── sms.js
│   ├── pdf.js
│   └── helpers.js
├── database/
│   └── schema.sql
├── public/
│   ├── admin-dashboard.html
│   ├── customer-portal.html
│   ├── staff-panel.html
│   └── assets/
│       ├── css/
│       └── js/
├── .env.example
├── package.json
├── server.js
└── README.md
```

## ব্যবহার

### প্রশাসক লগইন
- URL: `http://localhost:3000/admin-dashboard.html`
- ইমেল: admin@isp.com
- পাসওয়ার্ড: admin@123

### গ্রাহক পোর্টাল
- URL: `http://localhost:3000/customer-portal.html`
- নিজের গ্রাহক অ্যাকাউন্ট দিয়ে লগইন করুন

### কর্মী প্যানেল
- URL: `http://localhost:3000/staff-panel.html`
- কর্মী অ্যাকাউন্ট দিয়ে লগইন করুন

## লাইসেন্স

MIT
