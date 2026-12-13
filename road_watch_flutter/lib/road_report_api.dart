import 'package:road_watch_client/road_watch_client.dart';

import 'client.dart';

/// Thin client wrapper for RoadWatch backend calls.
class RoadReportApi {
  const RoadReportApi();

  /// Fetches all submitted road reports from the Serverpod backend.
  Future<List<RoadReport>> fetchReports() async {
    return client.roadReport.getReports();
  }

  /// Submits a new road problem report to the Serverpod backend.
  Future<RoadReport> submitReport({
    required String category,
    required String locality,
    required String description,
  }) async {
    return client.roadReport.submitReport(
      category: category,
      locality: locality,
      description: description,
    );
  }
}

/// Converts backend/network exceptions into a clear, user-friendly message.
String friendlyErrorMessage(Object error) {
  final text = error.toString();
  if (text.contains('SocketException') ||
      text.contains('Connection refused') ||
      text.contains('Failed host lookup') ||
      text.contains('ClientException') ||
      text.contains('HandshakeException') ||
      text.contains('TimeoutException')) {
    return 'Unable to reach the RoadWatch server. Please check your internet connection and try again.';
  }
  return 'Something went wrong while communicating with the server. Please try again.';
}
