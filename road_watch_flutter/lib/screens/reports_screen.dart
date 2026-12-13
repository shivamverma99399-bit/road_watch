// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:road_watch_client/road_watch_client.dart';

import '../constants.dart';
import '../widgets/report_card.dart';
import '../widgets/state_views.dart';

/// Displays all submitted road reports with a simple category filter.
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({
    super.key,
    required this.reports,
    required this.isLoading,
    required this.errorMessage,
    required this.onRefresh,
    required this.onReportProblem,
  });

  final List<RoadReport> reports;
  final bool isLoading;
  final String? errorMessage;
  final Future<void> Function() onRefresh;
  final VoidCallback onReportProblem;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filterOptions = ['All', ...reportCategories];
    final filteredReports = _selectedCategory == 'All'
        ? widget.reports
        : widget.reports
              .where((report) => report.category == _selectedCategory)
              .toList();

    return Column(
      children: [
        Container(
          width: double.infinity,
          color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                for (final category in filterOptions) ...[
                  FilterChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _buildBody(filteredReports),
        ),
      ],
    );
  }

  Widget _buildBody(List<RoadReport> filteredReports) {
    if (widget.isLoading && widget.reports.isEmpty) {
      return const LoadingStateView();
    }

    if (widget.errorMessage != null && widget.reports.isEmpty) {
      return ErrorStateView(
        message: widget.errorMessage!,
        onRetry: widget.onRefresh,
      );
    }

    if (filteredReports.isEmpty) {
      final isFiltered = _selectedCategory != 'All';
      return RefreshIndicator(
        onRefresh: widget.onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: 360,
              child: EmptyStateView(
                title: isFiltered
                    ? 'No $_selectedCategory reports'
                    : 'No reports submitted yet',
                subtitle: isFiltered
                    ? 'Try selecting a different category or submit a new report.'
                    : 'Submitted road reports will appear here.',
                actionLabel: 'Report a Problem',
                onAction: widget.onReportProblem,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: filteredReports.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ReportCard(report: filteredReports[index]),
            ),
          );
        },
      ),
    );
  }
}
