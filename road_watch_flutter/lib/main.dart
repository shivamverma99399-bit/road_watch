// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:road_watch_client/road_watch_client.dart';

import 'client.dart';
import 'road_report_api.dart';
import 'screens/home_screen.dart';
import 'screens/report_problem_screen.dart';
import 'screens/reports_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RoadWatchApp());
}

/// Root widget for the RoadWatch application.
class RoadWatchApp extends StatelessWidget {
  const RoadWatchApp({
    super.key,
    this.api = const RoadReportApi(),
  });

  final RoadReportApi api;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1B7F4B),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'RoadWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF6FAF7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF123524),
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: colorScheme.primaryContainer,
        ),
      ),
      home: RoadWatchShell(api: api),
    );
  }
}

/// Main navigation shell managing report loading, submission, and screen switching.
class RoadWatchShell extends StatefulWidget {
  const RoadWatchShell({super.key, required this.api});

  final RoadReportApi api;

  @override
  State<RoadWatchShell> createState() => _RoadWatchShellState();
}

class _RoadWatchShellState extends State<RoadWatchShell> {
  int _selectedIndex = 0;
  List<RoadReport> _reports = const [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final fetched = await widget.api.fetchReports();
      if (!mounted) return;
      setState(() {
        _reports = fetched;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = friendlyErrorMessage(error);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _submitReport({
    required String category,
    required String locality,
    required String description,
  }) async {
    await widget.api.submitReport(
      category: category,
      locality: locality,
      description: description,
    );
    await _loadReports();
  }

  Future<void> _openReportForm() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ReportProblemScreen(onSubmit: _submitReport),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 640;

    final body = IndexedStack(
      index: _selectedIndex,
      children: [
        HomeScreen(
          reports: _reports,
          isLoading: _isLoading,
          errorMessage: _errorMessage,
          onRefresh: _loadReports,
          onReportProblem: _openReportForm,
          onViewAllReports: () {
            setState(() {
              _selectedIndex = 1;
            });
          },
        ),
        ReportsScreen(
          reports: _reports,
          isLoading: _isLoading,
          errorMessage: _errorMessage,
          onRefresh: _loadReports,
          onReportProblem: _openReportForm,
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'RoadWatch' : 'All Reports'),
        actions: [
          IconButton(
            tooltip: 'Refresh reports',
            onPressed: _isLoading ? null : _loadReports,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: Colors.white,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.list_alt_outlined),
                      selectedIcon: Icon(Icons.list_alt_rounded),
                      label: Text('Reports'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openReportForm,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Report'),
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.list_alt_outlined),
                  selectedIcon: Icon(Icons.list_alt_rounded),
                  label: 'Reports',
                ),
              ],
            ),
    );
  }
}
