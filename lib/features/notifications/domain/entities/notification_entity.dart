import 'dart:convert';
import 'package:equatable/equatable.dart';

/// Immutable domain entity representing a clinic notification item.
class NotificationEntity extends Equatable {
  final String id;
  final String type;
  final String title;
  final String body;
  final String entityType;
  final String entityId;
  final Map<String, dynamic> meta;
  final DateTime? readAt;
  final DateTime createdAt;

  const NotificationEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.entityType,
    required this.entityId,
    this.meta = const {},
    this.readAt,
    required this.createdAt,
  });

  bool get isRead => readAt != null;

  /// Resolves localized title from `meta['translations'][localeCode]` if available,
  /// otherwise falls back to [title].
  String localizedTitle(String localeCode) {
    final translations = meta['translations'];
    if (translations is Map) {
      final entry = translations[localeCode];
      if (entry is Map && entry['title'] is String && (entry['title'] as String).isNotEmpty) {
        return entry['title'] as String;
      }
    }
    return title;
  }

  /// Resolves localized body from `meta['translations'][localeCode]` if available,
  /// otherwise falls back to [body].
  String localizedBody(String localeCode) {
    final translations = meta['translations'];
    if (translations is Map) {
      final entry = translations[localeCode];
      if (entry is Map && entry['body'] is String && (entry['body'] as String).isNotEmpty) {
        return entry['body'] as String;
      }
    }
    return body;
  }

  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    final rawMeta = json['meta'];
    Map<String, dynamic> parsedMeta = const {};
    if (rawMeta is Map<String, dynamic>) {
      parsedMeta = rawMeta;
    } else if (rawMeta is Map) {
      parsedMeta = Map<String, dynamic>.from(rawMeta);
    } else if (rawMeta is String && rawMeta.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawMeta);
        if (decoded is Map) {
          parsedMeta = Map<String, dynamic>.from(decoded);
        }
      } catch (_) {}
    }

    return NotificationEntity(
      id: (json['id'] ?? '').toString(),
      type: (json['type'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      body: (json['body'] ?? '').toString(),
      entityType: (json['entity_type'] ?? '').toString(),
      entityId: (json['entity_id'] ?? '').toString(),
      meta: parsedMeta,
      readAt: json['read_at'] != null
          ? DateTime.tryParse(json['read_at'].toString())?.toUtc()
          : null,
      createdAt: json['created_at'] != null
          ? (DateTime.tryParse(json['created_at'].toString())?.toUtc() ??
              DateTime.now().toUtc())
          : DateTime.now().toUtc(),
    );
  }

  NotificationEntity copyWith({
    DateTime? readAt,
  }) {
    return NotificationEntity(
      id: id,
      type: type,
      title: title,
      body: body,
      entityType: entityType,
      entityId: entityId,
      meta: meta,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        title,
        body,
        entityType,
        entityId,
        meta,
        readAt,
        createdAt,
      ];
}
