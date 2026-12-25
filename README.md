<div align="center">
  <img src="assets/app.png" alt="Android APK Builder Icon" width="128" height="128" />
  <h1>Android APK Builder</h1>
  <p><strong>أداة سطح مكتب احترافية لنظام ويندوز لبناء تطبيقات أندرويد (Gradle / Flutter / Dart / DartNative) بدون تعقيد</strong></p>
  <p>A standalone Windows x64 desktop application for building Android APKs and Play Store AABs with automatic environment provisioning.</p>
</div>

---

## المميزات الرئيسية | Key Features

- **يعمل على أي حاسوب ويندوز بدون متطلبات مسبقة**:
  - نسخة تنفيذية مستقلة لا تتطلب تثبيت **Python** على الجهاز.
  - تنزيل وتجهيز الأدوات الناقصة تلقائيًا عند الحاجة داخل `%LOCALAPPDATA%\APKBuilder` (بدون صلاحيات مسؤول):
    - **Java (JDK 17)** من Eclipse Adoptium
    - **Android SDK** (`cmdline-tools`, `platform-tools`, `platforms`) مع قبول التراخيص تلقائيًا
    - **Gradle** و **Flutter / Dart** و **MinGit** و **Firebase CLI**
- **دعم شامل لأنواع المشاريع**:
  - مشاريع أندرويد الأصلية (**Gradle / Kotlin / Java**)
  - مشاريع **Flutter** و **Dart** و **DartNative (`dn`)**
- **بناء وتوقيع احترافي**:
  - بناء `Debug APK`، `Fast Debug APK (arm64)`، `Release APK`، و `AAB` لمتجر Google Play.
  - إدارة مفاتيح التوقيع (`keystore` / `jks`) وفحص بصمات `SHA-1` و `SHA-256` وربط `google-services.json` لـ Firebase.
- **تشخيص الأخطاء ومساعد ذكي**:
  - فحص شامل للمشروع، تشخيص تلقائي لأخطاء Gradle الشائعة مع أزرار إصلاح فوري، ومساعد ذكي اختياري (Groq / Claude) مع تشفير المفاتيح عبر Windows DPAPI.
- **واجهة عربية وإنجليزية عصرية**:
  - دعم كامل للغتين العربية والإنجليزية مع 4 ثيمات (زمردي، ليلي، محيطي، بنفسجي).

---

## التثبيت والتشغيل | Installation

يمكنك تحميل أحدث إصدار مباشرة من صفحة **[Releases](../../releases)**:

1. **المثبت الرسمي (`Android_APK_Builder_Setup.exe`)**: يثبت البرنامج على Windows x64 وينشئ اختصارات قائمة ابدأ وسطح المكتب.
2. **النسخة المحمولة (`Android_APK_Builder.exe`)**: ملف تنفيذي واحد يعمل مباشرة دون تثبيت.

> **متطلبات التشغيل:** نظام Windows 10 / 11 (64-bit) واتصال بالإنترنت عند تنزيل أدوات التطوير (JDK / SDK / Gradle) لأول مرة.

---

## هيكل المشروع | Project Structure

```text
├── Android_APK_Builder.py          # الكود المصدري الرئيسي للتطبيق (واجهة Tkinter + منطق البناء)
├── assets/
│   ├── app.ico                     # أيقونة التطبيق متعددة المقاسات (16x16 إلى 256x256)
│   └── app.png                     # أيقونة التطبيق بدقة 1024x1024
├── build/
│   ├── build_all.ps1               # سكربت بناء النسخة التنفيذية والمثبت تلقائيًا
│   └── version_info.txt            # بيانات الإصدار لملف Windows EXE
└── installer/
    └── Android_APK_Builder.iss     # إعدادات حزمة التثبيت عبر Inno Setup
```

---

## البناء من المصدر | Building from Source

لإعادة بناء الملف التنفيذي (`Android_APK_Builder.exe`) وحزمة التثبيت (`Android_APK_Builder_Setup.exe`):

### المتطلبات
- Python 3.10+
- `pyinstaller` و `certifi` (`pip install pyinstaller certifi`)
- [Inno Setup 7](https://jrsoftware.org/isinfo.php) (أو Inno Setup 6)

### أمر البناء
```powershell
powershell -ExecutionPolicy Bypass -File build\build_all.ps1
```
ستظهر المخرجات النهائية داخل مجلد `dist/`.
