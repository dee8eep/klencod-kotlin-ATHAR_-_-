# طريقة استخراج APK من GitHub

1. أنشئ مستودعاً جديداً على GitHub.
2. ارفع جميع ملفات هذا المشروع إلى الفرع `main`.
3. افتح Actions ثم اختر `Build ATHAR APK`.
4. اضغط `Run workflow`.
5. انتظر حتى تصبح كل الخطوات خضراء.
6. افتح تشغيل البناء الأخير، ثم حمّل Artifact المسمى `ATHAR-release-APK`.
7. فك ضغط الـ Artifact وثبّت `app-release.apk` على هاتف Android.

إذا فشل التحليل أو البناء، افتح خطوة `Analyze Dart source` أو `Build release APK` وانسخ رسالة الخطأ لإصلاحها.