import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:road_watch/main.dart';
import 'package:road_watch/road_report_api.dart';
import 'package:road_watch/screens/reports_screen.dart';
import 'package:road_watch_client/road_watch_client.dart';

class _FakeRoadReportApi extends RoadReportApi {
  _FakeRoadReportApi({
    List<RoadReport>? initialReports,
    this.shouldFailFetch = false,
  }) : _reports = List<RoadReport>.from(initialReports ?? const []);

  final List<RoadReport> _reports;
  bool shouldFailFetch;

  @override
  Future<List<RoadReport>> fetchReports() async {
    if (shouldFailFetch) {
      throw const SocketException('Connection refused');
    }
    return List<RoadReport>.from(_reports);
  }

  @override
  Future<RoadReport> submitReport({
    required String category,
    required String locality,
    required String description,
  }) async {
    final created = RoadReport(
      id: _reports.length + 1,
      category: category,
      locality: locality,
      description: description,
      status: 'Reported',
      createdAt: DateTime.utc(2026, 12, 13, 10, 30),
    );
    _reports.insert(0, created);
    return created;
  }
}

void main() {
  testWidgets('Home screen displays intro, total count, and recent reports', (
    tester,
  ) async {
    final api = _FakeRoadReportApi(
      initialReports: [
        RoadReport(
          id: 1,
          category: 'Pothole',
          locality: 'MG Road',
          description: 'Deep pothole near bus stop.',
          status: 'Reported',
          createdAt: DateTime.utc(2026, 12, 13, 9, 0),
        ),
        RoadReport(
          id: 2,
          category: 'Waterlogging',
          locality: 'Park Street',
          description: 'Water accumulated after rain.',
          status: 'Reported',
          createdAt: DateTime.utc(2026, 12, 13, 8, 0),
        ),
      ],
    );

    await tester.pumpWidget(RoadWatchApp(api: api));
    await tester.pumpAndSettle();

    expect(find.text('RoadWatch'), findsWidgets);
    expect(find.text('Total Reports: 2'), findsOneWidget);
    expect(find.text('MG Road'), findsWidgets);
    expect(find.text('Report a Problem'), findsOneWidget);
  });

  testWidgets('Reports screen filters by category and shows Reported status', (
    tester,
  ) async {
    final api = _FakeRoadReportApi(
      initialReports: [
        RoadReport(
          id: 1,
          category: 'Pothole',
          locality: 'MG Road',
          description: 'Deep pothole near bus stop.',
          status: 'Reported',
          createdAt: DateTime.utc(2026, 12, 13, 9, 0),
        ),
        RoadReport(
          id: 2,
          category: 'Broken Streetlight',
          locality: 'Station Road',
          description: 'Streetlight not working.',
          status: 'Reported',
          createdAt: DateTime.utc(2026, 12, 13, 8, 0),
        ),
      ],
    );

    await tester.pumpWidget(RoadWatchApp(api: api));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reports').last);
    await tester.pumpAndSettle();

    final reportsScreen = find.byType(ReportsScreen);
    expect(
      find.descendant(of: reportsScreen, matching: find.text('Reported')),
      findsNWidgets(2),
    );
    expect(
      find.descendant(of: reportsScreen, matching: find.text('MG Road')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: reportsScreen, matching: find.text('Station Road')),
      findsOneWidget,
    );

    final streetlightChip = find.widgetWithText(
      FilterChip,
      'Broken Streetlight',
    );
    await tester.ensureVisible(streetlightChip);
    await tester.tap(streetlightChip);
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: reportsScreen, matching: find.text('Station Road')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: reportsScreen, matching: find.text('MG Road')),
      findsNothing,
    );
  });

  testWidgets('Submitting a report validates form and refreshes reports', (
    tester,
  ) async {
    final api = _FakeRoadReportApi();

    await tester.pumpWidget(RoadWatchApp(api: api));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Report a Problem').first);
    await tester.pumpAndSettle();

    // Submit empty form -> validation messages
    await tester.tap(find.text('Submit Report'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter the locality or area name.'),
      findsOneWidget,
    );
    expect(find.text('Please provide a short description.'), findsOneWidget);

    // Fill valid values and submit
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Locality / Area Name'),
      'Indiranagar 100ft Road',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Short Description'),
      'Open drain cover near metro pillar.',
    );
    await tester.tap(find.text('Submit Report'));
    await tester.pumpAndSettle();

    expect(find.text('Total Reports: 1'), findsOneWidget);
    expect(find.text('Indiranagar 100ft Road'), findsWidgets);
  });

  testWidgets('Shows clear error state when server is unavailable', (
    tester,
  ) async {
    final api = _FakeRoadReportApi(shouldFailFetch: true);

    await tester.pumpWidget(RoadWatchApp(api: api));
    await tester.pumpAndSettle();

    expect(find.text('Unable to load reports'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    // Recover when server becomes available
    api.shouldFailFetch = false;
    await tester.drag(find.byType(ListView).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retry').first);
    await tester.pumpAndSettle();

    expect(find.text('No road reports yet'), findsOneWidget);
  });
}
