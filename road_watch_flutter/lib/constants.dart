// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Supported road problem categories.
const List<String> reportCategories = [
  'Pothole',
  'Broken Road',
  'Waterlogging',
  'Broken Streetlight',
  'Open Drain',
  'Other',
];

/// Returns an icon representing the given [category].
IconData categoryIcon(String category) {
  switch (category) {
    case 'Pothole':
      return Icons.warning_amber_rounded;
    case 'Broken Road':
      return Icons.edit_road_rounded;
    case 'Waterlogging':
      return Icons.water_drop_rounded;
    case 'Broken Streetlight':
      return Icons.lightbulb_outline_rounded;
    case 'Open Drain':
      return Icons.plumbing_rounded;
    default:
      return Icons.report_problem_outlined;
  }
}

const _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats a [DateTime] into a readable local date/time string.
String formatReportDate(DateTime dateTime) {
  final local = dateTime.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = _monthNames[local.month - 1];
  final year = local.year;
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$day $month $year, $hour:$minute';
}
