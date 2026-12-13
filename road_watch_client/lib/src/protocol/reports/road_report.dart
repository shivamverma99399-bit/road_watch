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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A road problem report submitted by a citizen.
abstract class RoadReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadReport._({
    this.id,
    required this.category,
    required this.locality,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory RoadReport({
    int? id,
    required String category,
    required String locality,
    required String description,
    required String status,
    required DateTime createdAt,
  }) = _RoadReportImpl;

  factory RoadReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadReport(
      id: jsonSerialization['id'] as int?,
      category: jsonSerialization['category'] as String,
      locality: jsonSerialization['locality'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Category of the road issue (e.g., Pothole, Broken Road).
  String category;

  /// Locality or area name where the issue is located.
  String locality;

  /// Short description of the road problem.
  String description;

  /// Current status of the report (defaults to "Reported").
  String status;

  /// Timestamp when the report was submitted.
  DateTime createdAt;

  /// Returns a shallow copy of this [RoadReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadReport copyWith({
    int? id,
    String? category,
    String? locality,
    String? description,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadReport',
      if (id != null) 'id': id,
      'category': category,
      'locality': locality,
      'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadReport',
      if (id != null) 'id': id,
      'category': category,
      'locality': locality,
      'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadReportImpl extends RoadReport {
  _RoadReportImpl({
    int? id,
    required String category,
    required String locality,
    required String description,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         category: category,
         locality: locality,
         description: description,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RoadReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadReport copyWith({
    Object? id = _Undefined,
    String? category,
    String? locality,
    String? description,
    String? status,
    DateTime? createdAt,
  }) {
    return RoadReport(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      locality: locality ?? this.locality,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
