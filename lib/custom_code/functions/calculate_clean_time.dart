import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

dynamic calculateCleanTime(DateTime? startDate) {
  DateTime now = DateTime.now();

  // Если дата еще не выбрана (null), функция сразу вернет нули и не сломает экран
  if (startDate == null) {
    return {
      'years': 0,
      'months': 0,
      'days': 0,
    };
  }

  int years = now.year - startDate.year;
  int months = now.month - startDate.month;
  int days = now.day - startDate.day;

  if (days < 0) {
    DateTime previousMonth = DateTime(now.year, now.month, 0);
    days += previousMonth.day;
    months--;
  }

  if (months < 0) {
    months += 12;
    years--;
  }

  return {
    'years': years,
    'months': months,
    'days': days,
  };
}
