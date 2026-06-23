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

String getWordDeclension(
  int number,
  String? type,
) {
  int absNumber = number.abs() % 100;
  int lastDigit = absNumber % 10;

  if (type == 'years') {
    if (absNumber > 10 && absNumber < 20) return 'лет';
    if (lastDigit > 1 && lastDigit < 5) return 'года';
    if (lastDigit == 1) return 'год';
    return 'лет';
  }

  if (type == 'months') {
    if (absNumber > 10 && absNumber < 20) return 'месяцев';
    if (lastDigit > 1 && lastDigit < 5) return 'месяца';
    if (lastDigit == 1) return 'месяц';
    return 'месяцев';
  }

  if (type == 'days') {
    if (absNumber > 10 && absNumber < 20) return 'дней';
    if (lastDigit > 1 && lastDigit < 5) return 'дня';
    if (lastDigit == 1) return 'день';
    return 'дней';
  }

  return '';
}
