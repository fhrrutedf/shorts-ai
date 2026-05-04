# 🚀 دليل نشر ViralClipAI على Render.com (مجاني!)

## ⚡ الخطوات السريعة:

### 1. أنشئ حساب على Render.com
- ادخل على: https://render.com
- سجل بحساب GitHub

### 2. ارفع المشروع على GitHub
```bash
cd d:\OpenShorts
git init
git add .
git commit -m "Initial commit for Render deployment"
git remote add origin https://github.com/YOUR_USERNAME/openshorts.git
git push -u origin main
```

### 3. أنشئ New Web Service على Render
- اختر "Build and deploy from a Git repository"
- اختر repo بتاعك
- اضبط:
  - **Runtime**: Docker
  - **Branch**: main
  - **Dockerfile Path**: ./Dockerfile
  - **Plan**: Free

### 4. أضف Environment Variables
في Dashboard Render، أضف:
```
GEMINI_API_KEY=your_gemini_key_here
UPLOAD_POST_API_KEY=your_uploadpost_key_here
ELEVENLABS_API_KEY=your_elevenlabs_key_here
PEXELS_API_KEY=your_pexels_key_here
PIXABAY_API_KEY=your_pixabay_key_here
FAL_KEY=your_fal_key_here
```

### 5. أنشئ PostgreSQL Database
- في Render Dashboard → New → PostgreSQL
- اختر Free tier (1GB)
- اسمه: openshorts-db
- رح يتصل تلقائياً!

### 6. Deploy! 🎉
- اضغط "Create Web Service"
- Render بيبني وينشر كل شي!

---

## 🎯 بعد النشر:

### رابط موقعك:
```
https://openshorts-app.onrender.com
```

### تتبع الـ Logs:
```
Render Dashboard → openshorts-app → Logs
```

### تحديث الموقع:
```bash
git add .
git commit -m "Update"
git push
# Render بيعمل Deploy تلقائي!
```

---

## 💰 تكلفة Render Free:

| الخدمة | الحجم | السعر |
|--------|-------|-------|
| Web Service | 512MB RAM | **مجاني** |
| Database | 1GB | **مجاني** |
| Disk Storage | 2GB | **مجاني** |
| **المجموع** | | **$0/شهر** |

**القيود:**
- يدخل في Sleep بعد 15 دقيقة عدم استخدام
- يحتاج 30-60 ثانية للاستيقاظ
- مناسب جداً للتجربة!

---

## 🔧 لو عايز أداء أفضل:

### ارتقي لـ Starter ($7/شهر):
- لا Sleep أبداً
- 1GB RAM
- أسرع بناء

### أو استخدم Railway ($5/شهر):
- أداء أفضل
- أسعار أرخص

---

## ❌ أخطاء شائعة:

### "Build failed":
- تأكد من إضافة API Keys
- تأكد من Dockerfile موجود

### "Database connection failed":
- تأكد من إنشاء PostgreSQL
- تأكد من DATABASE_URL متضبط

### "Out of memory":
- الفيديوهات الكبيرة محتاجة RAM أكتر
- جرب Starter plan ($7)

---

## 📞 دعم:

- Render Docs: https://render.com/docs
- Discord: https://render.com/discord

**الموقع بيطلع live خلال 5-10 دقايق!** 🚀
