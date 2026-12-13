import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RoadReport endpoint', (sessionBuilder, endpoints) {
    test(
      'when submitting a report then it is persisted with status Reported and returned by getReports',
      () async {
        final created = await endpoints.roadReport.submitReport(
          sessionBuilder,
          category: 'Pothole',
          locality: 'MG Road',
          description: 'Large pothole near the central intersection.',
        );

        expect(created.id, isNotNull);
        expect(created.category, 'Pothole');
        expect(created.locality, 'MG Road');
        expect(
          created.description,
          'Large pothole near the central intersection.',
        );
        expect(created.status, 'Reported');

        final reports = await endpoints.roadReport.getReports(sessionBuilder);
        expect(reports, isNotEmpty);
        expect(reports.any((r) => r.id == created.id), isTrue);
      },
    );

    test(
      'when submitting a report with blank fields then it throws ArgumentError',
      () async {
        await expectLater(
          endpoints.roadReport.submitReport(
            sessionBuilder,
            category: 'Pothole',
            locality: '   ',
            description: 'Missing locality',
          ),
          throwsArgumentError,
        );
      },
    );
  });
}
