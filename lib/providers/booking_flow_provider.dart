import 'package:flutter/foundation.dart';

import '../models/service_item.dart';

/// Holds draft booking state for demo navigation between screens.
class BookingFlowProvider extends ChangeNotifier {
  ServiceItem? selectedService;
  String carTypeId = 'sedan';
  int selectedDateIndex = 0;
  String selectedTime = '10:00 ص';
  String totalLabel = '150 ر.س';

  void setService(ServiceItem? s) {
    selectedService = s;
    if (s != null) {
      totalLabel = s.priceLabel;
    }
    notifyListeners();
  }

  void setCarType(String id) {
    carTypeId = id;
    notifyListeners();
  }

  void setDateIndex(int i) {
    selectedDateIndex = i;
    notifyListeners();
  }

  void setTime(String t) {
    selectedTime = t;
    notifyListeners();
  }

  void reset() {
    selectedService = null;
    carTypeId = 'sedan';
    selectedDateIndex = 0;
    selectedTime = '10:00 ص';
    totalLabel = '150 ر.س';
    notifyListeners();
  }
}
