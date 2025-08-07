import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

// Get start and end dates of this week
DateTime startOfWeek(DateTime date) => DateTime(date.year, date.month, date.day - (date.weekday - 1), 0, 0, 0, 0, 0);
DateTime endOfWeek(DateTime date) => DateTime(date.year, date.month, date.day - date.weekday + 7, 23, 59, 59, 59, 59);

DateTime getNewDateTime(DateTime date, int days, bool isForward) {
  return isForward
    ? date.add(Duration(days: days))
    : date.subtract(Duration(days: days));
}

DateTime startOfDay(DateTime timestamp) {
  // demo change
  return DateTime(timestamp.year, timestamp.month, timestamp.day);
}

DateTime endOfDay(DateTime timestamp) {
  DateTime d = DateTime(timestamp.year, timestamp.month, timestamp.day);
  return d.add(const Duration(days: 1, seconds: -1));
}

DateTime addDaysToDate(
  DateTime timestamp,
  int nDays,
) {
  // return the given timestamp minus one day
  return timestamp.add(Duration(days: nDays));
}

int? nDaysUntilDate(DateTime? dt) {
  // return number of days between now and given date
  if (dt == null) {
    return null;
  }
  return DateTime.now().difference(dt).inDays;
}

int? nDaysBetweenDates(
  DateTime? date1,
  DateTime? date2,
) {
  if (date1 == null || date2 == null) {
    return null;
  }
  return date2.difference(date1).inDays;
}

int sliderValueToInt(
  int minValue,
  int maxValue,
  double pcValue,
) {
  return (minValue + pcValue * (maxValue - minValue)).round();
}

int? nWeekToTask(
  DateTime? to,
  DateTime? from,
) {
  if (to == null || from == null) {
    return null;
  }

  return (to.difference(from).inDays / 7).ceil();
}

bool isEqual(DateTime date1, DateTime date2) {
  return date1.day == date2.day &&
      date1.month == date2.month &&
      date1.year == date2.year;
}


DocumentReference convertIdToArticleDocRef(String id) {
  return FirebaseFirestore.instance.doc(id);
}