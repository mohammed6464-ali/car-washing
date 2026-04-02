import 'package:flutter/material.dart';

import '../../core/constants/image_urls.dart';
import '../../models/car_type_option.dart';
import '../../models/notification_model.dart';
import '../../models/offer_card.dart';
import '../../models/order_summary.dart';
import '../../models/quick_service.dart';
import '../../models/registered_car.dart';
import '../../models/service_item.dart';

abstract final class MockData {
  static const String userName = 'محمد';
  static const String userFullName = 'أحمد المنصور';
  static const String locationLine = 'موقعك الحالي: الرياض، حي العليا';

  static final List<QuickService> quickServices = [
    QuickService(
      id: 'ext',
      title: 'غسيل خارجي',
      priceLabel: '٧٥ ر.س',
      icon: Icons.local_car_wash_outlined,
    ),
    QuickService(
      id: 'int',
      title: 'تنظيف داخلي',
      priceLabel: '١٢٠ ر.س',
      icon: Icons.airline_seat_recline_normal_outlined,
    ),
    QuickService(
      id: 'polish',
      title: 'تلميع كامل',
      priceLabel: '٣٥٠ ر.س',
      icon: Icons.auto_awesome,
    ),
  ];

  static final List<OfferCardData> latestOffers = [
    OfferCardData(
      id: 'silver',
      line1: 'الباقة الفضية -',
      line2: '٢٠٪ خصم',
      imageUrl: ImageUrls.offerWax,
    ),
    OfferCardData(
      id: 'sub',
      line1: 'اشتراك شهري -',
      line2: 'غسيل مجاني',
      imageUrl: '',
      isCalendarIcon: true,
    ),
  ];

  static final List<ServiceItem> services = [
    ServiceItem(
      id: '1',
      title: 'بوليش كامل',
      description: 'تنظيف عميق للسطح، حماية من الخدوش، ولمعان دائم.',
      priceLabel: '450 ر.س',
      durationLabel: '3 ساعات',
      imageUrl: ImageUrls.servicePolish,
      iconHint: 'polish',
    ),
    ServiceItem(
      id: '2',
      title: 'غسيل فاخر',
      description: 'تنظيف عميق للسطح، حماية من الخدوش، ولمعان دائم.',
      priceLabel: '450 ر.س',
      durationLabel: '3 ساعات',
      imageUrl: ImageUrls.servicePremium,
      iconHint: 'premium',
    ),
    ServiceItem(
      id: '3',
      title: 'تنظيف داخلي',
      description: 'تنظيف عميق للسطح، حماية من الخدوش، ولمعان دائم.',
      priceLabel: '450 ر.س',
      durationLabel: '3 ساعات',
      imageUrl: ImageUrls.serviceInterior,
      iconHint: 'interior',
    ),
  ];

  static final List<CarTypeOption> carTypes = [
    CarTypeOption(id: 'sedan', label: 'سيدان', icon: Icons.directions_car_filled),
    CarTypeOption(id: 'suv', label: 'دفع رباعي', icon: Icons.airport_shuttle),
    CarTypeOption(id: 'family', label: 'عائلية كبيرة', icon: Icons.rv_hookup),
  ];

  static const List<String> daysOfWeekAr = [
    'السبت',
    'الأحد',
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
  ];

  static const List<String> timeSlots = [
    '8:00 ص',
    '9:00 ص',
    '10:00 ص',
    '11:00 ص',
    '12:00 م',
    '1:00 م',
    '2:00 م',
    '3:00 م',
  ];

  static const String addressLine =
      'العنوان: طريق الملك فهد، الرياض، السعودية';

  static final List<OrderSummary> pastOrders = [
    OrderSummary(
      id: 'o1',
      serviceName: 'تلميع كامل',
      dateLabel: '٢٥ أكتوبر ٢٠٢٥',
      totalLabel: '350 ر.س',
      statusLabel: 'مكتمل',
    ),
    OrderSummary(
      id: 'o2',
      serviceName: 'غسيل خارجي',
      dateLabel: '١٢ أكتوبر ٢٠٢٥',
      totalLabel: '75 ر.س',
      statusLabel: 'مكتمل',
    ),
  ];

  static final List<NotificationModel> notifications = [
    NotificationModel(
      id: 'n1',
      title: 'طلبك قيد التنفيذ',
      body: 'الفني في طريقه إليك لغسيل سيارتك.',
      timeLabel: 'منذ ٥ دقائق',
      iconType: 0,
    ),
    NotificationModel(
      id: 'n2',
      title: '!عرض خاص لك',
      body: 'احصل على خصم ٢٠٪ على خدمة التلميع الداخلي اليوم.',
      timeLabel: 'منذ ساعة',
      iconType: 1,
    ),
    NotificationModel(
      id: 'n3',
      title: 'تحديث النظام',
      body: 'لقد قمنا بتحسين أداء التطبيق لتقديم تجربة أفضل.',
      timeLabel: 'أمس، ٩:٠٠ م',
      iconType: 2,
    ),
    NotificationModel(
      id: 'n4',
      title: 'تم استلام الطلب',
      body: 'تم تأكيد موعد غسيل سيارتك، سنتواصل معك قريبًا.',
      timeLabel: 'أمس، ١١:٣٠ ص',
      iconType: 0,
    ),
  ];

  static final List<RegisteredCar> cars = [
    RegisteredCar(
      id: 'c1',
      nickname: 'سيارتي العائلية',
      modelLabel: 'SUV العائلية',
      plate: 'أ ب ج ١٢٣٤',
    ),
    RegisteredCar(
      id: 'c2',
      nickname: 'العمل',
      modelLabel: 'E-Class مرسيدس-بنز',
      plate: 'د هـ ٥٦٧٨',
    ),
  ];
}
