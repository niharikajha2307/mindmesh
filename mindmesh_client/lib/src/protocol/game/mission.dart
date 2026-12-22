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
import 'package:mindmesh_client/src/protocol/protocol.dart' as _in8wh0e2;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Mission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Mission._({
    this.id,
    required this.slug,
    required this.title,
    required this.question,
    required this.options,
  });

  factory Mission({
    int? id,
    required String slug,
    required String title,
    required String question,
    required List<String> options,
  }) = _MissionImpl;

  factory Mission.fromJson(Map<String, dynamic> jsonSerialization) {
    return Mission(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      question: jsonSerialization['question'] as String,
      options: _in8wh0e2.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String title;

  String question;

  List<String> options;

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Mission copyWith({
    int? id,
    String? slug,
    String? title,
    String? question,
    List<String>? options,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'question': question,
      'options': options.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'question': question,
      'options': options.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionImpl extends Mission {
  _MissionImpl({
    int? id,
    required String slug,
    required String title,
    required String question,
    required List<String> options,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         question: question,
         options: options,
       );

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Mission copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? question,
    List<String>? options,
  }) {
    return Mission(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
    );
  }
}
