import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Public endpoint for submitting and fetching road problem reports.
class RoadReportEndpoint extends Endpoint {
  /// Submits a new road problem report and stores it in PostgreSQL.
  Future<RoadReport> submitReport(
    Session session, {
    required String category,
    required String locality,
    required String description,
  }) async {
    final trimmedCategory = category.trim();
    final trimmedLocality = locality.trim();
    final trimmedDescription = description.trim();

    if (trimmedCategory.isEmpty) {
      throw ArgumentError.value(category, 'category', 'Category is required.');
    }
    if (trimmedLocality.isEmpty) {
      throw ArgumentError.value(locality, 'locality', 'Locality is required.');
    }
    if (trimmedDescription.isEmpty) {
      throw ArgumentError.value(
        description,
        'description',
        'Description is required.',
      );
    }

    final report = RoadReport(
      category: trimmedCategory,
      locality: trimmedLocality,
      description: trimmedDescription,
      status: 'Reported',
      createdAt: DateTime.now().toUtc(),
    );

    return RoadReport.db.insertRow(session, report);
  }

  /// Fetches all submitted road problem reports, newest first.
  Future<List<RoadReport>> getReports(Session session) async {
    return RoadReport.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }
}
