// ════════════════════════════════════════════════════════════════════════════
// notification_service.dart — إشعارات اسم اليوم
// ════════════════════════════════════════════════════════════════════════════

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/name_model.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  // ── استخراج التوقيت المحلي من الجهاز ────────────────────────────────────
  static String _getLocalTimezone() {
    try {
      if (Platform.isAndroid || Platform.isIOS) {
        // يُعيد نظام التشغيل اسم التوقيت بصيغة IANA مثل "Africa/Cairo"
        final offset = DateTime.now().timeZoneOffset;
        final hours  = offset.inHours;
        // fallback بناءً على الـ offset لو ما قدرناش نحصل على الاسم
        if (hours == 2) return 'Africa/Cairo';
        if (hours == 3) return 'Asia/Riyadh';
        if (hours == 1) return 'Europe/Paris';
        if (hours == 0) return 'UTC';
      }
    } catch (_) {}
    return 'Africa/Cairo';
  }

  // ── تهيئة الإشعارات ───────────────────────────────────────────────────────
  static Future<void> initialize() async {
    if (_initialized) return;

    tz.initializeTimeZones();
    // استخدام توقيت الجهاز المحلي تلقائياً بدل hardcoding القاهرة
    final String localTz = _getLocalTimezone();
    try {
      tz.setLocalLocation(tz.getLocation(localTz));
    } catch (_) {
      // fallback للقاهرة لو التوقيت غير معروف
      tz.setLocalLocation(tz.getLocation('Africa/Cairo'));
    }

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(initSettings);
    _initialized = true;
  }

  // ── طلب الأذونات ──────────────────────────────────────────────────────────
  static Future<bool> requestPermission() async {
    final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      return granted ?? false;
    }

    final IOSFlutterLocalNotificationsPlugin? iosPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();

    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }

    return true;
  }

  // ── جدولة إشعار اسم اليوم يومياً الساعة 7 صباحاً ─────────────────────────
  static Future<void> scheduleDailyNameNotification(
    AllahName nameOfDay,
  ) async {
    await _plugin.cancel(1);

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'daily_name_channel',
      'اسم اليوم',
      channelDescription: 'إشعار يومي باسم من أسماء الله الحسنى',
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: BigTextStyleInformation(''),
      color: Color(0xFF2E7D32),
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      7, // 7 صباحاً
    );

    // إذا فات موعد اليوم، جدوله للغد
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      1, // معرف الإشعار
      'اسم اليوم: \${nameOfDay.name}',
      nameOfDay.meaningShort,
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // يتكرر يومياً
    );
  }

  // ── إلغاء كل الإشعارات ────────────────────────────────────────────────────
  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  // ── إشعار فوري للاختبار ───────────────────────────────────────────────────
  static Future<void> showTestNotification(AllahName name) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'test_channel',
      'اختبار',
      channelDescription: 'إشعار تجريبي',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    await _plugin.show(
      0,
      'اسم اليوم: ${name.name}',
      name.meaningShort,
      details,
    );
  }
}
