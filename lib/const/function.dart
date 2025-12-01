import 'package:erp/const/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'widget/custom_panel.dart';

bool isValidDateRange(String fdate, String tdate) {
  try {
    final format = DateFormat('dd/MM/yyyy');
    return !format.parse(tdate).isBefore(format.parse(fdate));
  } catch (_) {
    return false; // invalid date format
  }
}


