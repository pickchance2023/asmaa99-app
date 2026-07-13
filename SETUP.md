# دليل الإعداد والإطلاق — أسماء الله الحسنى

## المتطلبات
- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / Xcode

---

## الإعداد السريع

```bash
cd asmaa_flutter
flutter pub get
flutter run
```

---

## إعداد البحث الذكي (AI Search)

### الطريقة الآمنة (المطبّقة حالياً)
المفتاح يُدخله المستخدم من داخل التطبيق ويُحفظ محلياً فقط على جهازه.

**للمطور فقط أثناء التطوير:**
يمكنك وضع مفتاحك مؤقتاً في `lib/utils/app_constants.dart`:
```dart
static const String anthropicApiKey = 'sk-ant-...';
```
⚠️ **لا ترفع هذا الملف بالمفتاح الحقيقي إلى GitHub أبداً**

### للحصول على مفتاح مجاني:
1. اذهب إلى https://console.anthropic.com
2. أنشئ حساباً مجانياً
3. من قسم API Keys — أنشئ مفتاحاً جديداً

---

## إضافة ملفات الصوت

ضع ملفات MP3 في مجلد `assets/audio/` بهذا التسمية:
```
00_allah.mp3
01_ar_rahman.mp3
02_ar_raheem.mp3
...
99_as_sabur.mp3
```

الأسماء موجودة في حقل `audio_file` بملف `assets/data/names_all_100.json`

**مصادر مجانية للتسجيلات:**
- Archive.org (بحث: أسماء الله الحسنى)
- Quran.com API

---

## إضافة Firebase (Analytics + Crashlytics)

### الخطوات:
1. أنشئ مشروعاً في https://console.firebase.google.com
2. أضف تطبيق Android بـ package name: `com.asmaa.allah`
3. حمّل `google-services.json` وضعه في `android/app/`
4. أضف dependencies في `pubspec.yaml`:

```yaml
  firebase_core: ^3.0.0
  firebase_analytics: ^11.0.0
  firebase_crashlytics: ^4.0.0
```

5. في `android/build.gradle` أضف:
```gradle
classpath 'com.google.gms:google-services:4.4.0'
classpath 'com.google.firebase:firebase-crashlytics-gradle:3.0.0'
```

6. في `android/app/build.gradle` أضف في الأسفل:
```gradle
apply plugin: 'com.google.gms.google-services'
apply plugin: 'com.google.firebase.crashlytics'
```

7. في `lib/main.dart` أضف:
```dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  runApp(const AsmaaApp());
}
```

---

## قائمة الفحص قبل الإطلاق

### أولوية عالية ✅
- [x] API Key محمي (يُدخله المستخدم محلياً)
- [x] Graceful fallback للصوت
- [x] Timezone تلقائي للإشعارات
- [ ] اختبار جميع الشاشات على Android وiOS
- [ ] التحقق من الأذونات (Notifications)

### أولوية متوسطة
- [ ] إضافة ملفات الصوت (100 ملف MP3)
- [ ] Firebase Analytics + Crashlytics
- [ ] اختبار على أجهزة حقيقية (مش مجرد Emulator)

### قبل الإطلاق العام
- [ ] مراجعة شرعية نهائية للمحتوى
- [ ] رفع على Google Play Console
- [ ] Privacy Policy (مطلوب من Google)

---

## بناء APK للتوزيع

```bash
# Android APK
flutter build apk --release

# Android App Bundle (للـ Play Store)
flutter build appbundle --release

# iOS (يحتاج Mac)
flutter build ios --release
```

الملفات الناتجة:
- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

---

## هيكل المشروع

```
lib/
├── main.dart
├── models/       name_model.dart
├── providers/    app_provider.dart
├── services/     notification_service.dart
├── data/         names_repository.dart · user_prefs.dart
├── screens/      home · detail · ai_search · favorites · tasbih · settings
├── widgets/      name_card.dart
├── theme/        app_theme.dart
└── utils/        app_constants.dart
```
