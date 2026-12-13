/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:road_watch_client/src/protocol/greetings/greeting.dart'
    as _i7assvm9;
import 'package:road_watch_client/src/protocol/reports/road_report.dart'
    as _ia161jt9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i7assvm9.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i7assvm9.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Public endpoint for submitting and fetching road problem reports.
/// {@category Endpoint}
class EndpointRoadReport extends _isc.EndpointRef {
  EndpointRoadReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'roadReport';

  /// Submits a new road problem report and stores it in PostgreSQL.
  _ida.Future<_ia161jt9.RoadReport> submitReport({
    required String category,
    required String locality,
    required String description,
  }) => caller.callServerEndpoint<_ia161jt9.RoadReport>(
    'roadReport',
    'submitReport',
    {
      'category': category,
      'locality': locality,
      'description': description,
    },
  );

  /// Fetches all submitted road problem reports, newest first.
  _ida.Future<List<_ia161jt9.RoadReport>> getReports() =>
      caller.callServerEndpoint<List<_ia161jt9.RoadReport>>(
        'roadReport',
        'getReports',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointRoadReport roadReport = EndpointRoadReport(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'roadReport': roadReport,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
