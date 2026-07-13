<div dir="rtl">

# أسماء الله الحسنى — تطبيق وقفي مفتوح المصدر

تطبيق مجاني بالكامل لأسماء الله الحسنى التسعة والتسعين — **بدون إعلانات، بدون أي تربّح، وقف خالص لوجه الله تعالى**.

## لماذا هذا التطبيق مختلف؟

- **بحث دلالي عربي يعمل بدون إنترنت** — ابحث عن الاسم المناسب لحالتك وموقفك الحياتي (مثل: "الرزق"، "الخوف"، "المرض") ويعمل المحرك بالكامل على جهازك دون أي اتصال بخوادم خارجية.
- **محتوى علمي موثّق** — كل اسم يتضمن:
  - الأدلة من القرآن الكريم والسنة النبوية مع درجات صحة الأحاديث
  - شروح خمسة من العلماء: الشعراوي، السعدي، ابن القيم، ابن تيمية، والعز بن عبد السلام
  - أثر الاسم في حياة المسلم، ورقائق إيمانية، وأدعية مصنّفة
- **قاعدة بيانات مفتوحة** — المحتوى العلمي كاملاً متاح كملف JSON منظّم (~518KB) قابل لإعادة الاستخدام في أي تطبيق إسلامي أو تعليمي آخر.

## لماذا مفتوح المصدر؟

هذا المشروع وقف دائم: لا يُباع ولا يُحتكر ولا يُستغل تجارياً أبداً. فتح المصدر يضمن استمراره وانتفاع المطورين والمسلمين به في كل مكان. رخصة GPL-3.0 تضمن بقاء أي نسخة معدّلة مفتوحة بدورها.

## المساهمة

المساهمات مرحّب بها: مراجعة المحتوى العلمي، تحسين البحث الدلالي، الترجمة، دعم iOS، وتحسينات الوصول لكبار السن.

</div>

---

# Asmaa Allah Al-Husna (99 Names of Allah) — Open-Source Waqf App

A completely free Flutter app for the 99 Names of Allah — **no ads, no monetization, released as a permanent Islamic charitable endowment (waqf)**.

## What makes it technically distinctive

- **Offline Arabic semantic search** — Users search the Names by *meaning and life situation* (e.g., "provision", "fear", "illness"). The engine runs entirely on-device with Arabic keyword mapping — no API calls, no server dependency. Arabic is severely underserved in open-source NLP tooling; to our knowledge, no comparable open implementation exists.
- **Structured scholarly dataset (open data)** — A machine-readable JSON dataset (~518KB) covering all 99 Names + لفظ الجلالة. Each entry contains:
  - Quranic verses and hadith evidence with authenticity grades
  - Commentary from five classical and modern scholars (Al-Shaarawy, Al-Saadi, Ibn Al-Qayyim, Ibn Taymiyyah, Al-Izz ibn Abd Al-Salam)
  - Life-impact statements, spiritual reflections (raqaiq), and categorized supplications
  - Fully reusable in any Arabic/Islamic educational app.
- **Single-file Firebase admin panel** — A self-contained HTML admin panel (Firestore + Auth) for content management, reusable as a lightweight CMS pattern.

## Tech stack

- Flutter (Android now, iOS planned)
- Local JSON data layer — fully offline core experience
- Firebase Analytics + Crashlytics (no personal data collection)
- Package: `com.waqf.asmaa99`

## Building from source

```bash
git clone https://github.com/pickchance2023/asmaa99-app.git
cd asmaa99-app
flutter pub get
flutter run
```

> **Note:** `google-services.json` and signing keys are excluded for security. Add your own Firebase project config to build, or run without Firebase for the core offline experience.

## Privacy

No ads, no trackers beyond anonymous crash reporting. Privacy policy: [pickchance2023.github.io/privacy-policy-asmaa99](https://pickchance2023.github.io/privacy-policy-asmaa99/)

## License

[GPL-3.0](LICENSE) — ensuring this waqf remains free and open forever. Any derivative work must also remain open source.

## Contributing

Contributions welcome: scholarly content review, semantic search improvements, translations, iOS support, and accessibility for elderly users.
