// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientsTableTable extends ClientsTable
    with TableInfo<$ClientsTableTable, ClientData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientTypeMeta =
      const VerificationMeta('clientType');
  @override
  late final GeneratedColumn<String> clientType = GeneratedColumn<String>(
      'client_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('individual'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 191),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _contactPersonMeta =
      const VerificationMeta('contactPerson');
  @override
  late final GeneratedColumn<String> contactPerson = GeneratedColumn<String>(
      'contact_person', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 191),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _phonePrimaryMeta =
      const VerificationMeta('phonePrimary');
  @override
  late final GeneratedColumn<String> phonePrimary = GeneratedColumn<String>(
      'phone_primary', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 3, maxTextLength: 32),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _phoneSecondaryMeta =
      const VerificationMeta('phoneSecondary');
  @override
  late final GeneratedColumn<String> phoneSecondary = GeneratedColumn<String>(
      'phone_secondary', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _physicalAddressMeta =
      const VerificationMeta('physicalAddress');
  @override
  late final GeneratedColumn<String> physicalAddress = GeneratedColumn<String>(
      'physical_address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        clientType,
        name,
        contactPerson,
        phonePrimary,
        phoneSecondary,
        physicalAddress,
        notes,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(Insertable<ClientData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('client_type')) {
      context.handle(
          _clientTypeMeta,
          clientType.isAcceptableOrUnknown(
              data['client_type']!, _clientTypeMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('contact_person')) {
      context.handle(
          _contactPersonMeta,
          contactPerson.isAcceptableOrUnknown(
              data['contact_person']!, _contactPersonMeta));
    }
    if (data.containsKey('phone_primary')) {
      context.handle(
          _phonePrimaryMeta,
          phonePrimary.isAcceptableOrUnknown(
              data['phone_primary']!, _phonePrimaryMeta));
    } else if (isInserting) {
      context.missing(_phonePrimaryMeta);
    }
    if (data.containsKey('phone_secondary')) {
      context.handle(
          _phoneSecondaryMeta,
          phoneSecondary.isAcceptableOrUnknown(
              data['phone_secondary']!, _phoneSecondaryMeta));
    }
    if (data.containsKey('physical_address')) {
      context.handle(
          _physicalAddressMeta,
          physicalAddress.isAcceptableOrUnknown(
              data['physical_address']!, _physicalAddressMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      clientType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_type'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      contactPerson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contact_person']),
      phonePrimary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_primary'])!,
      phoneSecondary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_secondary']),
      physicalAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}physical_address']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $ClientsTableTable createAlias(String alias) {
    return $ClientsTableTable(attachedDatabase, alias);
  }
}

class ClientData extends DataClass implements Insertable<ClientData> {
  /// Primary UUIDv4 / UUIDv7 identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Client classification: individual, commercial_farm, rescue_center, breeder
  final String clientType;

  /// Full client name or organization title
  final String name;

  /// Primary representative or emergency contact name
  final String? contactPerson;

  /// Primary communication telephone number
  final String phonePrimary;

  /// Secondary telephone number
  final String? phoneSecondary;

  /// Street address or geolocation notes
  final String? physicalAddress;

  /// General client billing notes or preferences
  final String? notes;

  /// Timestamp of creation
  final DateTime createdAt;

  /// Timestamp of latest modification
  final DateTime updatedAt;

  /// Soft delete timestamp (null if active)
  final DateTime? deletedAt;

  /// Offline synchronization status: 'synced', 'pending_create', 'pending_update', 'pending_delete'
  final String syncStatus;

  /// Timestamp of last successful server round-trip
  final DateTime? lastSyncedAt;
  const ClientData(
      {required this.id,
      required this.tenantId,
      required this.clientType,
      required this.name,
      this.contactPerson,
      required this.phonePrimary,
      this.phoneSecondary,
      this.physicalAddress,
      this.notes,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['client_type'] = Variable<String>(clientType);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || contactPerson != null) {
      map['contact_person'] = Variable<String>(contactPerson);
    }
    map['phone_primary'] = Variable<String>(phonePrimary);
    if (!nullToAbsent || phoneSecondary != null) {
      map['phone_secondary'] = Variable<String>(phoneSecondary);
    }
    if (!nullToAbsent || physicalAddress != null) {
      map['physical_address'] = Variable<String>(physicalAddress);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  ClientsTableCompanion toCompanion(bool nullToAbsent) {
    return ClientsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      clientType: Value(clientType),
      name: Value(name),
      contactPerson: contactPerson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactPerson),
      phonePrimary: Value(phonePrimary),
      phoneSecondary: phoneSecondary == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneSecondary),
      physicalAddress: physicalAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(physicalAddress),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory ClientData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      clientType: serializer.fromJson<String>(json['clientType']),
      name: serializer.fromJson<String>(json['name']),
      contactPerson: serializer.fromJson<String?>(json['contactPerson']),
      phonePrimary: serializer.fromJson<String>(json['phonePrimary']),
      phoneSecondary: serializer.fromJson<String?>(json['phoneSecondary']),
      physicalAddress: serializer.fromJson<String?>(json['physicalAddress']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'clientType': serializer.toJson<String>(clientType),
      'name': serializer.toJson<String>(name),
      'contactPerson': serializer.toJson<String?>(contactPerson),
      'phonePrimary': serializer.toJson<String>(phonePrimary),
      'phoneSecondary': serializer.toJson<String?>(phoneSecondary),
      'physicalAddress': serializer.toJson<String?>(physicalAddress),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  ClientData copyWith(
          {String? id,
          String? tenantId,
          String? clientType,
          String? name,
          Value<String?> contactPerson = const Value.absent(),
          String? phonePrimary,
          Value<String?> phoneSecondary = const Value.absent(),
          Value<String?> physicalAddress = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      ClientData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        clientType: clientType ?? this.clientType,
        name: name ?? this.name,
        contactPerson:
            contactPerson.present ? contactPerson.value : this.contactPerson,
        phonePrimary: phonePrimary ?? this.phonePrimary,
        phoneSecondary:
            phoneSecondary.present ? phoneSecondary.value : this.phoneSecondary,
        physicalAddress: physicalAddress.present
            ? physicalAddress.value
            : this.physicalAddress,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  ClientData copyWithCompanion(ClientsTableCompanion data) {
    return ClientData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      clientType:
          data.clientType.present ? data.clientType.value : this.clientType,
      name: data.name.present ? data.name.value : this.name,
      contactPerson: data.contactPerson.present
          ? data.contactPerson.value
          : this.contactPerson,
      phonePrimary: data.phonePrimary.present
          ? data.phonePrimary.value
          : this.phonePrimary,
      phoneSecondary: data.phoneSecondary.present
          ? data.phoneSecondary.value
          : this.phoneSecondary,
      physicalAddress: data.physicalAddress.present
          ? data.physicalAddress.value
          : this.physicalAddress,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('clientType: $clientType, ')
          ..write('name: $name, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phonePrimary: $phonePrimary, ')
          ..write('phoneSecondary: $phoneSecondary, ')
          ..write('physicalAddress: $physicalAddress, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      clientType,
      name,
      contactPerson,
      phonePrimary,
      phoneSecondary,
      physicalAddress,
      notes,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.clientType == this.clientType &&
          other.name == this.name &&
          other.contactPerson == this.contactPerson &&
          other.phonePrimary == this.phonePrimary &&
          other.phoneSecondary == this.phoneSecondary &&
          other.physicalAddress == this.physicalAddress &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class ClientsTableCompanion extends UpdateCompanion<ClientData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> clientType;
  final Value<String> name;
  final Value<String?> contactPerson;
  final Value<String> phonePrimary;
  final Value<String?> phoneSecondary;
  final Value<String?> physicalAddress;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const ClientsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.clientType = const Value.absent(),
    this.name = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.phonePrimary = const Value.absent(),
    this.phoneSecondary = const Value.absent(),
    this.physicalAddress = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientsTableCompanion.insert({
    required String id,
    required String tenantId,
    this.clientType = const Value.absent(),
    required String name,
    this.contactPerson = const Value.absent(),
    required String phonePrimary,
    this.phoneSecondary = const Value.absent(),
    this.physicalAddress = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        name = Value(name),
        phonePrimary = Value(phonePrimary),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ClientData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? clientType,
    Expression<String>? name,
    Expression<String>? contactPerson,
    Expression<String>? phonePrimary,
    Expression<String>? phoneSecondary,
    Expression<String>? physicalAddress,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (clientType != null) 'client_type': clientType,
      if (name != null) 'name': name,
      if (contactPerson != null) 'contact_person': contactPerson,
      if (phonePrimary != null) 'phone_primary': phonePrimary,
      if (phoneSecondary != null) 'phone_secondary': phoneSecondary,
      if (physicalAddress != null) 'physical_address': physicalAddress,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? clientType,
      Value<String>? name,
      Value<String?>? contactPerson,
      Value<String>? phonePrimary,
      Value<String?>? phoneSecondary,
      Value<String?>? physicalAddress,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return ClientsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      clientType: clientType ?? this.clientType,
      name: name ?? this.name,
      contactPerson: contactPerson ?? this.contactPerson,
      phonePrimary: phonePrimary ?? this.phonePrimary,
      phoneSecondary: phoneSecondary ?? this.phoneSecondary,
      physicalAddress: physicalAddress ?? this.physicalAddress,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (clientType.present) {
      map['client_type'] = Variable<String>(clientType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (contactPerson.present) {
      map['contact_person'] = Variable<String>(contactPerson.value);
    }
    if (phonePrimary.present) {
      map['phone_primary'] = Variable<String>(phonePrimary.value);
    }
    if (phoneSecondary.present) {
      map['phone_secondary'] = Variable<String>(phoneSecondary.value);
    }
    if (physicalAddress.present) {
      map['physical_address'] = Variable<String>(physicalAddress.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('clientType: $clientType, ')
          ..write('name: $name, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phonePrimary: $phonePrimary, ')
          ..write('phoneSecondary: $phoneSecondary, ')
          ..write('physicalAddress: $physicalAddress, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PatientsTableTable extends PatientsTable
    with TableInfo<$PatientsTableTable, PatientData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
      'client_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clients (id)'));
  static const VerificationMeta _nameOrTagMeta =
      const VerificationMeta('nameOrTag');
  @override
  late final GeneratedColumn<String> nameOrTag = GeneratedColumn<String>(
      'name_or_tag', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _speciesMeta =
      const VerificationMeta('species');
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
      'species', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
      'breed', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
      'gender', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unknown'));
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dateOfBirthMeta =
      const VerificationMeta('dateOfBirth');
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
      'date_of_birth', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isApproximateAgeMeta =
      const VerificationMeta('isApproximateAge');
  @override
  late final GeneratedColumn<bool> isApproximateAge = GeneratedColumn<bool>(
      'is_approximate_age', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_approximate_age" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _microchipNumberMeta =
      const VerificationMeta('microchipNumber');
  @override
  late final GeneratedColumn<String> microchipNumber = GeneratedColumn<String>(
      'microchip_number', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _earTagIdMeta =
      const VerificationMeta('earTagId');
  @override
  late final GeneratedColumn<String> earTagId = GeneratedColumn<String>(
      'ear_tag_id', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _coatColorMarkingsMeta =
      const VerificationMeta('coatColorMarkings');
  @override
  late final GeneratedColumn<String> coatColorMarkings =
      GeneratedColumn<String>('coat_color_markings', aliasedName, true,
          additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 191),
          type: DriftSqlType.string,
          requiredDuringInsert: false);
  static const VerificationMeta _currentWeightKgMeta =
      const VerificationMeta('currentWeightKg');
  @override
  late final GeneratedColumn<double> currentWeightKg = GeneratedColumn<double>(
      'current_weight_kg', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _weightRecordedAtMeta =
      const VerificationMeta('weightRecordedAt');
  @override
  late final GeneratedColumn<DateTime> weightRecordedAt =
      GeneratedColumn<DateTime>('weight_recorded_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _historyMeta =
      const VerificationMeta('history');
  @override
  late final GeneratedColumn<String> history = GeneratedColumn<String>(
      'history', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _deceasedAtMeta =
      const VerificationMeta('deceasedAt');
  @override
  late final GeneratedColumn<DateTime> deceasedAt = GeneratedColumn<DateTime>(
      'deceased_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _allergiesMeta =
      const VerificationMeta('allergies');
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
      'allergies', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        clientId,
        nameOrTag,
        species,
        breed,
        gender,
        age,
        dateOfBirth,
        isApproximateAge,
        microchipNumber,
        earTagId,
        coatColorMarkings,
        currentWeightKg,
        weightRecordedAt,
        history,
        notes,
        status,
        deceasedAt,
        allergies,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patients';
  @override
  VerificationContext validateIntegrity(Insertable<PatientData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('name_or_tag')) {
      context.handle(
          _nameOrTagMeta,
          nameOrTag.isAcceptableOrUnknown(
              data['name_or_tag']!, _nameOrTagMeta));
    } else if (isInserting) {
      context.missing(_nameOrTagMeta);
    }
    if (data.containsKey('species')) {
      context.handle(_speciesMeta,
          species.isAcceptableOrUnknown(data['species']!, _speciesMeta));
    } else if (isInserting) {
      context.missing(_speciesMeta);
    }
    if (data.containsKey('breed')) {
      context.handle(
          _breedMeta, breed.isAcceptableOrUnknown(data['breed']!, _breedMeta));
    }
    if (data.containsKey('gender')) {
      context.handle(_genderMeta,
          gender.isAcceptableOrUnknown(data['gender']!, _genderMeta));
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
          _dateOfBirthMeta,
          dateOfBirth.isAcceptableOrUnknown(
              data['date_of_birth']!, _dateOfBirthMeta));
    }
    if (data.containsKey('is_approximate_age')) {
      context.handle(
          _isApproximateAgeMeta,
          isApproximateAge.isAcceptableOrUnknown(
              data['is_approximate_age']!, _isApproximateAgeMeta));
    }
    if (data.containsKey('microchip_number')) {
      context.handle(
          _microchipNumberMeta,
          microchipNumber.isAcceptableOrUnknown(
              data['microchip_number']!, _microchipNumberMeta));
    }
    if (data.containsKey('ear_tag_id')) {
      context.handle(_earTagIdMeta,
          earTagId.isAcceptableOrUnknown(data['ear_tag_id']!, _earTagIdMeta));
    }
    if (data.containsKey('coat_color_markings')) {
      context.handle(
          _coatColorMarkingsMeta,
          coatColorMarkings.isAcceptableOrUnknown(
              data['coat_color_markings']!, _coatColorMarkingsMeta));
    }
    if (data.containsKey('current_weight_kg')) {
      context.handle(
          _currentWeightKgMeta,
          currentWeightKg.isAcceptableOrUnknown(
              data['current_weight_kg']!, _currentWeightKgMeta));
    }
    if (data.containsKey('weight_recorded_at')) {
      context.handle(
          _weightRecordedAtMeta,
          weightRecordedAt.isAcceptableOrUnknown(
              data['weight_recorded_at']!, _weightRecordedAtMeta));
    }
    if (data.containsKey('history')) {
      context.handle(_historyMeta,
          history.isAcceptableOrUnknown(data['history']!, _historyMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('deceased_at')) {
      context.handle(
          _deceasedAtMeta,
          deceasedAt.isAcceptableOrUnknown(
              data['deceased_at']!, _deceasedAtMeta));
    }
    if (data.containsKey('allergies')) {
      context.handle(_allergiesMeta,
          allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PatientData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PatientData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_id'])!,
      nameOrTag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_or_tag'])!,
      species: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}species'])!,
      breed: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}breed']),
      gender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gender'])!,
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age']),
      dateOfBirth: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_of_birth']),
      isApproximateAge: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_approximate_age'])!,
      microchipNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}microchip_number']),
      earTagId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ear_tag_id']),
      coatColorMarkings: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}coat_color_markings']),
      currentWeightKg: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}current_weight_kg']),
      weightRecordedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}weight_recorded_at']),
      history: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}history']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      deceasedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deceased_at']),
      allergies: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}allergies']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $PatientsTableTable createAlias(String alias) {
    return $PatientsTableTable(attachedDatabase, alias);
  }
}

class PatientData extends DataClass implements Insertable<PatientData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Foreign key linking patient to owner
  final String clientId;

  /// Pet name or livestock visual ear tag
  final String nameOrTag;

  /// Biological species: Canine, Feline, Equine, Bovine, Ovine, Caprine, Avian, Reptile, Other
  final String species;

  /// Specific breed or mixed heritage
  final String? breed;

  /// Gender & reproductive status: male_intact, male_neutered, female_intact, female_spayed, unknown
  final String gender;

  /// Approximate or calculated age in whole years
  final int? age;

  /// Verified date of birth if known
  final DateTime? dateOfBirth;

  /// Indicates if age was estimated during triage
  final bool isApproximateAge;

  /// ISO 11784/11785 15-digit RFID microchip implant identifier
  final String? microchipNumber;

  /// Official livestock visual identification tag
  final String? earTagId;

  /// Coat coloration, patterns, and distinctive scars
  final String? coatColorMarkings;

  /// Current body weight in kilograms (accurate to 3 decimals)
  final double? currentWeightKg;

  /// Timestamp when current weight was recorded
  final DateTime? weightRecordedAt;

  /// Chronic medical conditions, vaccination background
  final String? history;

  /// Behavioral cautions (e.g. muzzle required, fractious feline)
  final String? notes;

  /// Patient status: active, deceased, archived, transferred
  final String status;

  /// Date/time of passing if deceased
  final DateTime? deceasedAt;

  /// Known drug or dietary allergies stored as serialized JSON array
  final String? allergies;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const PatientData(
      {required this.id,
      required this.tenantId,
      required this.clientId,
      required this.nameOrTag,
      required this.species,
      this.breed,
      required this.gender,
      this.age,
      this.dateOfBirth,
      required this.isApproximateAge,
      this.microchipNumber,
      this.earTagId,
      this.coatColorMarkings,
      this.currentWeightKg,
      this.weightRecordedAt,
      this.history,
      this.notes,
      required this.status,
      this.deceasedAt,
      this.allergies,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['client_id'] = Variable<String>(clientId);
    map['name_or_tag'] = Variable<String>(nameOrTag);
    map['species'] = Variable<String>(species);
    if (!nullToAbsent || breed != null) {
      map['breed'] = Variable<String>(breed);
    }
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    map['is_approximate_age'] = Variable<bool>(isApproximateAge);
    if (!nullToAbsent || microchipNumber != null) {
      map['microchip_number'] = Variable<String>(microchipNumber);
    }
    if (!nullToAbsent || earTagId != null) {
      map['ear_tag_id'] = Variable<String>(earTagId);
    }
    if (!nullToAbsent || coatColorMarkings != null) {
      map['coat_color_markings'] = Variable<String>(coatColorMarkings);
    }
    if (!nullToAbsent || currentWeightKg != null) {
      map['current_weight_kg'] = Variable<double>(currentWeightKg);
    }
    if (!nullToAbsent || weightRecordedAt != null) {
      map['weight_recorded_at'] = Variable<DateTime>(weightRecordedAt);
    }
    if (!nullToAbsent || history != null) {
      map['history'] = Variable<String>(history);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || deceasedAt != null) {
      map['deceased_at'] = Variable<DateTime>(deceasedAt);
    }
    if (!nullToAbsent || allergies != null) {
      map['allergies'] = Variable<String>(allergies);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  PatientsTableCompanion toCompanion(bool nullToAbsent) {
    return PatientsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      clientId: Value(clientId),
      nameOrTag: Value(nameOrTag),
      species: Value(species),
      breed:
          breed == null && nullToAbsent ? const Value.absent() : Value(breed),
      gender: Value(gender),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      isApproximateAge: Value(isApproximateAge),
      microchipNumber: microchipNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(microchipNumber),
      earTagId: earTagId == null && nullToAbsent
          ? const Value.absent()
          : Value(earTagId),
      coatColorMarkings: coatColorMarkings == null && nullToAbsent
          ? const Value.absent()
          : Value(coatColorMarkings),
      currentWeightKg: currentWeightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(currentWeightKg),
      weightRecordedAt: weightRecordedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(weightRecordedAt),
      history: history == null && nullToAbsent
          ? const Value.absent()
          : Value(history),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      deceasedAt: deceasedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deceasedAt),
      allergies: allergies == null && nullToAbsent
          ? const Value.absent()
          : Value(allergies),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory PatientData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PatientData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      clientId: serializer.fromJson<String>(json['clientId']),
      nameOrTag: serializer.fromJson<String>(json['nameOrTag']),
      species: serializer.fromJson<String>(json['species']),
      breed: serializer.fromJson<String?>(json['breed']),
      gender: serializer.fromJson<String>(json['gender']),
      age: serializer.fromJson<int?>(json['age']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      isApproximateAge: serializer.fromJson<bool>(json['isApproximateAge']),
      microchipNumber: serializer.fromJson<String?>(json['microchipNumber']),
      earTagId: serializer.fromJson<String?>(json['earTagId']),
      coatColorMarkings:
          serializer.fromJson<String?>(json['coatColorMarkings']),
      currentWeightKg: serializer.fromJson<double?>(json['currentWeightKg']),
      weightRecordedAt:
          serializer.fromJson<DateTime?>(json['weightRecordedAt']),
      history: serializer.fromJson<String?>(json['history']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
      deceasedAt: serializer.fromJson<DateTime?>(json['deceasedAt']),
      allergies: serializer.fromJson<String?>(json['allergies']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'clientId': serializer.toJson<String>(clientId),
      'nameOrTag': serializer.toJson<String>(nameOrTag),
      'species': serializer.toJson<String>(species),
      'breed': serializer.toJson<String?>(breed),
      'gender': serializer.toJson<String>(gender),
      'age': serializer.toJson<int?>(age),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'isApproximateAge': serializer.toJson<bool>(isApproximateAge),
      'microchipNumber': serializer.toJson<String?>(microchipNumber),
      'earTagId': serializer.toJson<String?>(earTagId),
      'coatColorMarkings': serializer.toJson<String?>(coatColorMarkings),
      'currentWeightKg': serializer.toJson<double?>(currentWeightKg),
      'weightRecordedAt': serializer.toJson<DateTime?>(weightRecordedAt),
      'history': serializer.toJson<String?>(history),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
      'deceasedAt': serializer.toJson<DateTime?>(deceasedAt),
      'allergies': serializer.toJson<String?>(allergies),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  PatientData copyWith(
          {String? id,
          String? tenantId,
          String? clientId,
          String? nameOrTag,
          String? species,
          Value<String?> breed = const Value.absent(),
          String? gender,
          Value<int?> age = const Value.absent(),
          Value<DateTime?> dateOfBirth = const Value.absent(),
          bool? isApproximateAge,
          Value<String?> microchipNumber = const Value.absent(),
          Value<String?> earTagId = const Value.absent(),
          Value<String?> coatColorMarkings = const Value.absent(),
          Value<double?> currentWeightKg = const Value.absent(),
          Value<DateTime?> weightRecordedAt = const Value.absent(),
          Value<String?> history = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          String? status,
          Value<DateTime?> deceasedAt = const Value.absent(),
          Value<String?> allergies = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      PatientData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        clientId: clientId ?? this.clientId,
        nameOrTag: nameOrTag ?? this.nameOrTag,
        species: species ?? this.species,
        breed: breed.present ? breed.value : this.breed,
        gender: gender ?? this.gender,
        age: age.present ? age.value : this.age,
        dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
        isApproximateAge: isApproximateAge ?? this.isApproximateAge,
        microchipNumber: microchipNumber.present
            ? microchipNumber.value
            : this.microchipNumber,
        earTagId: earTagId.present ? earTagId.value : this.earTagId,
        coatColorMarkings: coatColorMarkings.present
            ? coatColorMarkings.value
            : this.coatColorMarkings,
        currentWeightKg: currentWeightKg.present
            ? currentWeightKg.value
            : this.currentWeightKg,
        weightRecordedAt: weightRecordedAt.present
            ? weightRecordedAt.value
            : this.weightRecordedAt,
        history: history.present ? history.value : this.history,
        notes: notes.present ? notes.value : this.notes,
        status: status ?? this.status,
        deceasedAt: deceasedAt.present ? deceasedAt.value : this.deceasedAt,
        allergies: allergies.present ? allergies.value : this.allergies,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  PatientData copyWithCompanion(PatientsTableCompanion data) {
    return PatientData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      nameOrTag: data.nameOrTag.present ? data.nameOrTag.value : this.nameOrTag,
      species: data.species.present ? data.species.value : this.species,
      breed: data.breed.present ? data.breed.value : this.breed,
      gender: data.gender.present ? data.gender.value : this.gender,
      age: data.age.present ? data.age.value : this.age,
      dateOfBirth:
          data.dateOfBirth.present ? data.dateOfBirth.value : this.dateOfBirth,
      isApproximateAge: data.isApproximateAge.present
          ? data.isApproximateAge.value
          : this.isApproximateAge,
      microchipNumber: data.microchipNumber.present
          ? data.microchipNumber.value
          : this.microchipNumber,
      earTagId: data.earTagId.present ? data.earTagId.value : this.earTagId,
      coatColorMarkings: data.coatColorMarkings.present
          ? data.coatColorMarkings.value
          : this.coatColorMarkings,
      currentWeightKg: data.currentWeightKg.present
          ? data.currentWeightKg.value
          : this.currentWeightKg,
      weightRecordedAt: data.weightRecordedAt.present
          ? data.weightRecordedAt.value
          : this.weightRecordedAt,
      history: data.history.present ? data.history.value : this.history,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      deceasedAt:
          data.deceasedAt.present ? data.deceasedAt.value : this.deceasedAt,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PatientData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('clientId: $clientId, ')
          ..write('nameOrTag: $nameOrTag, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('gender: $gender, ')
          ..write('age: $age, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('isApproximateAge: $isApproximateAge, ')
          ..write('microchipNumber: $microchipNumber, ')
          ..write('earTagId: $earTagId, ')
          ..write('coatColorMarkings: $coatColorMarkings, ')
          ..write('currentWeightKg: $currentWeightKg, ')
          ..write('weightRecordedAt: $weightRecordedAt, ')
          ..write('history: $history, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('deceasedAt: $deceasedAt, ')
          ..write('allergies: $allergies, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        tenantId,
        clientId,
        nameOrTag,
        species,
        breed,
        gender,
        age,
        dateOfBirth,
        isApproximateAge,
        microchipNumber,
        earTagId,
        coatColorMarkings,
        currentWeightKg,
        weightRecordedAt,
        history,
        notes,
        status,
        deceasedAt,
        allergies,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PatientData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.clientId == this.clientId &&
          other.nameOrTag == this.nameOrTag &&
          other.species == this.species &&
          other.breed == this.breed &&
          other.gender == this.gender &&
          other.age == this.age &&
          other.dateOfBirth == this.dateOfBirth &&
          other.isApproximateAge == this.isApproximateAge &&
          other.microchipNumber == this.microchipNumber &&
          other.earTagId == this.earTagId &&
          other.coatColorMarkings == this.coatColorMarkings &&
          other.currentWeightKg == this.currentWeightKg &&
          other.weightRecordedAt == this.weightRecordedAt &&
          other.history == this.history &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.deceasedAt == this.deceasedAt &&
          other.allergies == this.allergies &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class PatientsTableCompanion extends UpdateCompanion<PatientData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> clientId;
  final Value<String> nameOrTag;
  final Value<String> species;
  final Value<String?> breed;
  final Value<String> gender;
  final Value<int?> age;
  final Value<DateTime?> dateOfBirth;
  final Value<bool> isApproximateAge;
  final Value<String?> microchipNumber;
  final Value<String?> earTagId;
  final Value<String?> coatColorMarkings;
  final Value<double?> currentWeightKg;
  final Value<DateTime?> weightRecordedAt;
  final Value<String?> history;
  final Value<String?> notes;
  final Value<String> status;
  final Value<DateTime?> deceasedAt;
  final Value<String?> allergies;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const PatientsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.clientId = const Value.absent(),
    this.nameOrTag = const Value.absent(),
    this.species = const Value.absent(),
    this.breed = const Value.absent(),
    this.gender = const Value.absent(),
    this.age = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.isApproximateAge = const Value.absent(),
    this.microchipNumber = const Value.absent(),
    this.earTagId = const Value.absent(),
    this.coatColorMarkings = const Value.absent(),
    this.currentWeightKg = const Value.absent(),
    this.weightRecordedAt = const Value.absent(),
    this.history = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.deceasedAt = const Value.absent(),
    this.allergies = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientsTableCompanion.insert({
    required String id,
    required String tenantId,
    required String clientId,
    required String nameOrTag,
    required String species,
    this.breed = const Value.absent(),
    this.gender = const Value.absent(),
    this.age = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.isApproximateAge = const Value.absent(),
    this.microchipNumber = const Value.absent(),
    this.earTagId = const Value.absent(),
    this.coatColorMarkings = const Value.absent(),
    this.currentWeightKg = const Value.absent(),
    this.weightRecordedAt = const Value.absent(),
    this.history = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.deceasedAt = const Value.absent(),
    this.allergies = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        clientId = Value(clientId),
        nameOrTag = Value(nameOrTag),
        species = Value(species),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PatientData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? clientId,
    Expression<String>? nameOrTag,
    Expression<String>? species,
    Expression<String>? breed,
    Expression<String>? gender,
    Expression<int>? age,
    Expression<DateTime>? dateOfBirth,
    Expression<bool>? isApproximateAge,
    Expression<String>? microchipNumber,
    Expression<String>? earTagId,
    Expression<String>? coatColorMarkings,
    Expression<double>? currentWeightKg,
    Expression<DateTime>? weightRecordedAt,
    Expression<String>? history,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<DateTime>? deceasedAt,
    Expression<String>? allergies,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (clientId != null) 'client_id': clientId,
      if (nameOrTag != null) 'name_or_tag': nameOrTag,
      if (species != null) 'species': species,
      if (breed != null) 'breed': breed,
      if (gender != null) 'gender': gender,
      if (age != null) 'age': age,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (isApproximateAge != null) 'is_approximate_age': isApproximateAge,
      if (microchipNumber != null) 'microchip_number': microchipNumber,
      if (earTagId != null) 'ear_tag_id': earTagId,
      if (coatColorMarkings != null) 'coat_color_markings': coatColorMarkings,
      if (currentWeightKg != null) 'current_weight_kg': currentWeightKg,
      if (weightRecordedAt != null) 'weight_recorded_at': weightRecordedAt,
      if (history != null) 'history': history,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (deceasedAt != null) 'deceased_at': deceasedAt,
      if (allergies != null) 'allergies': allergies,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? clientId,
      Value<String>? nameOrTag,
      Value<String>? species,
      Value<String?>? breed,
      Value<String>? gender,
      Value<int?>? age,
      Value<DateTime?>? dateOfBirth,
      Value<bool>? isApproximateAge,
      Value<String?>? microchipNumber,
      Value<String?>? earTagId,
      Value<String?>? coatColorMarkings,
      Value<double?>? currentWeightKg,
      Value<DateTime?>? weightRecordedAt,
      Value<String?>? history,
      Value<String?>? notes,
      Value<String>? status,
      Value<DateTime?>? deceasedAt,
      Value<String?>? allergies,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return PatientsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      clientId: clientId ?? this.clientId,
      nameOrTag: nameOrTag ?? this.nameOrTag,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      isApproximateAge: isApproximateAge ?? this.isApproximateAge,
      microchipNumber: microchipNumber ?? this.microchipNumber,
      earTagId: earTagId ?? this.earTagId,
      coatColorMarkings: coatColorMarkings ?? this.coatColorMarkings,
      currentWeightKg: currentWeightKg ?? this.currentWeightKg,
      weightRecordedAt: weightRecordedAt ?? this.weightRecordedAt,
      history: history ?? this.history,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      deceasedAt: deceasedAt ?? this.deceasedAt,
      allergies: allergies ?? this.allergies,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (nameOrTag.present) {
      map['name_or_tag'] = Variable<String>(nameOrTag.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (isApproximateAge.present) {
      map['is_approximate_age'] = Variable<bool>(isApproximateAge.value);
    }
    if (microchipNumber.present) {
      map['microchip_number'] = Variable<String>(microchipNumber.value);
    }
    if (earTagId.present) {
      map['ear_tag_id'] = Variable<String>(earTagId.value);
    }
    if (coatColorMarkings.present) {
      map['coat_color_markings'] = Variable<String>(coatColorMarkings.value);
    }
    if (currentWeightKg.present) {
      map['current_weight_kg'] = Variable<double>(currentWeightKg.value);
    }
    if (weightRecordedAt.present) {
      map['weight_recorded_at'] = Variable<DateTime>(weightRecordedAt.value);
    }
    if (history.present) {
      map['history'] = Variable<String>(history.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (deceasedAt.present) {
      map['deceased_at'] = Variable<DateTime>(deceasedAt.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('clientId: $clientId, ')
          ..write('nameOrTag: $nameOrTag, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('gender: $gender, ')
          ..write('age: $age, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('isApproximateAge: $isApproximateAge, ')
          ..write('microchipNumber: $microchipNumber, ')
          ..write('earTagId: $earTagId, ')
          ..write('coatColorMarkings: $coatColorMarkings, ')
          ..write('currentWeightKg: $currentWeightKg, ')
          ..write('weightRecordedAt: $weightRecordedAt, ')
          ..write('history: $history, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('deceasedAt: $deceasedAt, ')
          ..write('allergies: $allergies, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClinicalCasesTableTable extends ClinicalCasesTable
    with TableInfo<$ClinicalCasesTableTable, ClinicalCaseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClinicalCasesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caseNumberMeta =
      const VerificationMeta('caseNumber');
  @override
  late final GeneratedColumn<String> caseNumber = GeneratedColumn<String>(
      'case_number', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 3, maxTextLength: 32),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES patients (id)'));
  static const VerificationMeta _primaryVeterinarianIdMeta =
      const VerificationMeta('primaryVeterinarianId');
  @override
  late final GeneratedColumn<String> primaryVeterinarianId =
      GeneratedColumn<String>('primary_veterinarian_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _primaryVeterinarianNameMeta =
      const VerificationMeta('primaryVeterinarianName');
  @override
  late final GeneratedColumn<String> primaryVeterinarianName =
      GeneratedColumn<String>('primary_veterinarian_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _assignedVeterinarianIdsMeta =
      const VerificationMeta('assignedVeterinarianIds');
  @override
  late final GeneratedColumn<String> assignedVeterinarianIds =
      GeneratedColumn<String>('assigned_veterinarian_ids', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _caseTypeMeta =
      const VerificationMeta('caseType');
  @override
  late final GeneratedColumn<String> caseType = GeneratedColumn<String>(
      'case_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('outpatient'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('open'));
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
      'priority', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('routine'));
  static const VerificationMeta _chiefComplaintMeta =
      const VerificationMeta('chiefComplaint');
  @override
  late final GeneratedColumn<String> chiefComplaint = GeneratedColumn<String>(
      'chief_complaint', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _provisionalDiagnosisMeta =
      const VerificationMeta('provisionalDiagnosis');
  @override
  late final GeneratedColumn<String> provisionalDiagnosis =
      GeneratedColumn<String>('provisional_diagnosis', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _finalDiagnosisMeta =
      const VerificationMeta('finalDiagnosis');
  @override
  late final GeneratedColumn<String> finalDiagnosis = GeneratedColumn<String>(
      'final_diagnosis', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _admittedAtMeta =
      const VerificationMeta('admittedAt');
  @override
  late final GeneratedColumn<DateTime> admittedAt = GeneratedColumn<DateTime>(
      'admitted_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dischargedAtMeta =
      const VerificationMeta('dischargedAt');
  @override
  late final GeneratedColumn<DateTime> dischargedAt = GeneratedColumn<DateTime>(
      'discharged_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        caseNumber,
        patientId,
        primaryVeterinarianId,
        primaryVeterinarianName,
        assignedVeterinarianIds,
        caseType,
        status,
        priority,
        chiefComplaint,
        provisionalDiagnosis,
        finalDiagnosis,
        admittedAt,
        dischargedAt,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cases';
  @override
  VerificationContext validateIntegrity(Insertable<ClinicalCaseData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('case_number')) {
      context.handle(
          _caseNumberMeta,
          caseNumber.isAcceptableOrUnknown(
              data['case_number']!, _caseNumberMeta));
    } else if (isInserting) {
      context.missing(_caseNumberMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('primary_veterinarian_id')) {
      context.handle(
          _primaryVeterinarianIdMeta,
          primaryVeterinarianId.isAcceptableOrUnknown(
              data['primary_veterinarian_id']!, _primaryVeterinarianIdMeta));
    } else if (isInserting) {
      context.missing(_primaryVeterinarianIdMeta);
    }
    if (data.containsKey('primary_veterinarian_name')) {
      context.handle(
          _primaryVeterinarianNameMeta,
          primaryVeterinarianName.isAcceptableOrUnknown(
              data['primary_veterinarian_name']!,
              _primaryVeterinarianNameMeta));
    }
    if (data.containsKey('assigned_veterinarian_ids')) {
      context.handle(
          _assignedVeterinarianIdsMeta,
          assignedVeterinarianIds.isAcceptableOrUnknown(
              data['assigned_veterinarian_ids']!,
              _assignedVeterinarianIdsMeta));
    }
    if (data.containsKey('case_type')) {
      context.handle(_caseTypeMeta,
          caseType.isAcceptableOrUnknown(data['case_type']!, _caseTypeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('chief_complaint')) {
      context.handle(
          _chiefComplaintMeta,
          chiefComplaint.isAcceptableOrUnknown(
              data['chief_complaint']!, _chiefComplaintMeta));
    } else if (isInserting) {
      context.missing(_chiefComplaintMeta);
    }
    if (data.containsKey('provisional_diagnosis')) {
      context.handle(
          _provisionalDiagnosisMeta,
          provisionalDiagnosis.isAcceptableOrUnknown(
              data['provisional_diagnosis']!, _provisionalDiagnosisMeta));
    }
    if (data.containsKey('final_diagnosis')) {
      context.handle(
          _finalDiagnosisMeta,
          finalDiagnosis.isAcceptableOrUnknown(
              data['final_diagnosis']!, _finalDiagnosisMeta));
    }
    if (data.containsKey('admitted_at')) {
      context.handle(
          _admittedAtMeta,
          admittedAt.isAcceptableOrUnknown(
              data['admitted_at']!, _admittedAtMeta));
    } else if (isInserting) {
      context.missing(_admittedAtMeta);
    }
    if (data.containsKey('discharged_at')) {
      context.handle(
          _dischargedAtMeta,
          dischargedAt.isAcceptableOrUnknown(
              data['discharged_at']!, _dischargedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClinicalCaseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClinicalCaseData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      caseNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_number'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      primaryVeterinarianId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}primary_veterinarian_id'])!,
      primaryVeterinarianName: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}primary_veterinarian_name']),
      assignedVeterinarianIds: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}assigned_veterinarian_ids'])!,
      caseType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_type'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}priority'])!,
      chiefComplaint: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}chief_complaint'])!,
      provisionalDiagnosis: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}provisional_diagnosis']),
      finalDiagnosis: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}final_diagnosis']),
      admittedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}admitted_at'])!,
      dischargedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}discharged_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $ClinicalCasesTableTable createAlias(String alias) {
    return $ClinicalCasesTableTable(attachedDatabase, alias);
  }
}

class ClinicalCaseData extends DataClass
    implements Insertable<ClinicalCaseData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Human-readable encounter code (e.g., CAS-2026-0042)
  final String caseNumber;

  /// Foreign key linking encounter to animal patient
  final String patientId;

  /// Assigned veterinarian identifier
  final String primaryVeterinarianId;

  /// Cached veterinarian display name for immediate offline rendering
  final String? primaryVeterinarianName;

  /// JSON-encoded list of additional collaborating veterinarian UUIDs
  final String assignedVeterinarianIds;

  /// Encounter workflow type: outpatient, inpatient, emergency, surgery, herd_check, telemedicine
  final String caseType;

  /// Clinical lifecycle status: open, in_progress, under_observation, awaiting_lab, pending_discharge, closed
  final String status;

  /// Triage severity level: routine, urgent, critical
  final String priority;

  /// Chief complaint presented by owner upon arrival
  final String chiefComplaint;

  /// Working diagnostic hypothesis
  final String? provisionalDiagnosis;

  /// Confirmed post-investigation diagnosis
  final String? finalDiagnosis;

  /// Admission date & time
  final DateTime admittedAt;

  /// Discharge date & time (null if still admitted)
  final DateTime? dischargedAt;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const ClinicalCaseData(
      {required this.id,
      required this.tenantId,
      required this.caseNumber,
      required this.patientId,
      required this.primaryVeterinarianId,
      this.primaryVeterinarianName,
      required this.assignedVeterinarianIds,
      required this.caseType,
      required this.status,
      required this.priority,
      required this.chiefComplaint,
      this.provisionalDiagnosis,
      this.finalDiagnosis,
      required this.admittedAt,
      this.dischargedAt,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['case_number'] = Variable<String>(caseNumber);
    map['patient_id'] = Variable<String>(patientId);
    map['primary_veterinarian_id'] = Variable<String>(primaryVeterinarianId);
    if (!nullToAbsent || primaryVeterinarianName != null) {
      map['primary_veterinarian_name'] =
          Variable<String>(primaryVeterinarianName);
    }
    map['assigned_veterinarian_ids'] =
        Variable<String>(assignedVeterinarianIds);
    map['case_type'] = Variable<String>(caseType);
    map['status'] = Variable<String>(status);
    map['priority'] = Variable<String>(priority);
    map['chief_complaint'] = Variable<String>(chiefComplaint);
    if (!nullToAbsent || provisionalDiagnosis != null) {
      map['provisional_diagnosis'] = Variable<String>(provisionalDiagnosis);
    }
    if (!nullToAbsent || finalDiagnosis != null) {
      map['final_diagnosis'] = Variable<String>(finalDiagnosis);
    }
    map['admitted_at'] = Variable<DateTime>(admittedAt);
    if (!nullToAbsent || dischargedAt != null) {
      map['discharged_at'] = Variable<DateTime>(dischargedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  ClinicalCasesTableCompanion toCompanion(bool nullToAbsent) {
    return ClinicalCasesTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      caseNumber: Value(caseNumber),
      patientId: Value(patientId),
      primaryVeterinarianId: Value(primaryVeterinarianId),
      primaryVeterinarianName: primaryVeterinarianName == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryVeterinarianName),
      assignedVeterinarianIds: Value(assignedVeterinarianIds),
      caseType: Value(caseType),
      status: Value(status),
      priority: Value(priority),
      chiefComplaint: Value(chiefComplaint),
      provisionalDiagnosis: provisionalDiagnosis == null && nullToAbsent
          ? const Value.absent()
          : Value(provisionalDiagnosis),
      finalDiagnosis: finalDiagnosis == null && nullToAbsent
          ? const Value.absent()
          : Value(finalDiagnosis),
      admittedAt: Value(admittedAt),
      dischargedAt: dischargedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dischargedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory ClinicalCaseData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClinicalCaseData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      caseNumber: serializer.fromJson<String>(json['caseNumber']),
      patientId: serializer.fromJson<String>(json['patientId']),
      primaryVeterinarianId:
          serializer.fromJson<String>(json['primaryVeterinarianId']),
      primaryVeterinarianName:
          serializer.fromJson<String?>(json['primaryVeterinarianName']),
      assignedVeterinarianIds:
          serializer.fromJson<String>(json['assignedVeterinarianIds']),
      caseType: serializer.fromJson<String>(json['caseType']),
      status: serializer.fromJson<String>(json['status']),
      priority: serializer.fromJson<String>(json['priority']),
      chiefComplaint: serializer.fromJson<String>(json['chiefComplaint']),
      provisionalDiagnosis:
          serializer.fromJson<String?>(json['provisionalDiagnosis']),
      finalDiagnosis: serializer.fromJson<String?>(json['finalDiagnosis']),
      admittedAt: serializer.fromJson<DateTime>(json['admittedAt']),
      dischargedAt: serializer.fromJson<DateTime?>(json['dischargedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'caseNumber': serializer.toJson<String>(caseNumber),
      'patientId': serializer.toJson<String>(patientId),
      'primaryVeterinarianId': serializer.toJson<String>(primaryVeterinarianId),
      'primaryVeterinarianName':
          serializer.toJson<String?>(primaryVeterinarianName),
      'assignedVeterinarianIds':
          serializer.toJson<String>(assignedVeterinarianIds),
      'caseType': serializer.toJson<String>(caseType),
      'status': serializer.toJson<String>(status),
      'priority': serializer.toJson<String>(priority),
      'chiefComplaint': serializer.toJson<String>(chiefComplaint),
      'provisionalDiagnosis': serializer.toJson<String?>(provisionalDiagnosis),
      'finalDiagnosis': serializer.toJson<String?>(finalDiagnosis),
      'admittedAt': serializer.toJson<DateTime>(admittedAt),
      'dischargedAt': serializer.toJson<DateTime?>(dischargedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  ClinicalCaseData copyWith(
          {String? id,
          String? tenantId,
          String? caseNumber,
          String? patientId,
          String? primaryVeterinarianId,
          Value<String?> primaryVeterinarianName = const Value.absent(),
          String? assignedVeterinarianIds,
          String? caseType,
          String? status,
          String? priority,
          String? chiefComplaint,
          Value<String?> provisionalDiagnosis = const Value.absent(),
          Value<String?> finalDiagnosis = const Value.absent(),
          DateTime? admittedAt,
          Value<DateTime?> dischargedAt = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      ClinicalCaseData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        caseNumber: caseNumber ?? this.caseNumber,
        patientId: patientId ?? this.patientId,
        primaryVeterinarianId:
            primaryVeterinarianId ?? this.primaryVeterinarianId,
        primaryVeterinarianName: primaryVeterinarianName.present
            ? primaryVeterinarianName.value
            : this.primaryVeterinarianName,
        assignedVeterinarianIds:
            assignedVeterinarianIds ?? this.assignedVeterinarianIds,
        caseType: caseType ?? this.caseType,
        status: status ?? this.status,
        priority: priority ?? this.priority,
        chiefComplaint: chiefComplaint ?? this.chiefComplaint,
        provisionalDiagnosis: provisionalDiagnosis.present
            ? provisionalDiagnosis.value
            : this.provisionalDiagnosis,
        finalDiagnosis:
            finalDiagnosis.present ? finalDiagnosis.value : this.finalDiagnosis,
        admittedAt: admittedAt ?? this.admittedAt,
        dischargedAt:
            dischargedAt.present ? dischargedAt.value : this.dischargedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  ClinicalCaseData copyWithCompanion(ClinicalCasesTableCompanion data) {
    return ClinicalCaseData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      caseNumber:
          data.caseNumber.present ? data.caseNumber.value : this.caseNumber,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      primaryVeterinarianId: data.primaryVeterinarianId.present
          ? data.primaryVeterinarianId.value
          : this.primaryVeterinarianId,
      primaryVeterinarianName: data.primaryVeterinarianName.present
          ? data.primaryVeterinarianName.value
          : this.primaryVeterinarianName,
      assignedVeterinarianIds: data.assignedVeterinarianIds.present
          ? data.assignedVeterinarianIds.value
          : this.assignedVeterinarianIds,
      caseType: data.caseType.present ? data.caseType.value : this.caseType,
      status: data.status.present ? data.status.value : this.status,
      priority: data.priority.present ? data.priority.value : this.priority,
      chiefComplaint: data.chiefComplaint.present
          ? data.chiefComplaint.value
          : this.chiefComplaint,
      provisionalDiagnosis: data.provisionalDiagnosis.present
          ? data.provisionalDiagnosis.value
          : this.provisionalDiagnosis,
      finalDiagnosis: data.finalDiagnosis.present
          ? data.finalDiagnosis.value
          : this.finalDiagnosis,
      admittedAt:
          data.admittedAt.present ? data.admittedAt.value : this.admittedAt,
      dischargedAt: data.dischargedAt.present
          ? data.dischargedAt.value
          : this.dischargedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalCaseData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseNumber: $caseNumber, ')
          ..write('patientId: $patientId, ')
          ..write('primaryVeterinarianId: $primaryVeterinarianId, ')
          ..write('primaryVeterinarianName: $primaryVeterinarianName, ')
          ..write('assignedVeterinarianIds: $assignedVeterinarianIds, ')
          ..write('caseType: $caseType, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('provisionalDiagnosis: $provisionalDiagnosis, ')
          ..write('finalDiagnosis: $finalDiagnosis, ')
          ..write('admittedAt: $admittedAt, ')
          ..write('dischargedAt: $dischargedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      caseNumber,
      patientId,
      primaryVeterinarianId,
      primaryVeterinarianName,
      assignedVeterinarianIds,
      caseType,
      status,
      priority,
      chiefComplaint,
      provisionalDiagnosis,
      finalDiagnosis,
      admittedAt,
      dischargedAt,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClinicalCaseData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.caseNumber == this.caseNumber &&
          other.patientId == this.patientId &&
          other.primaryVeterinarianId == this.primaryVeterinarianId &&
          other.primaryVeterinarianName == this.primaryVeterinarianName &&
          other.assignedVeterinarianIds == this.assignedVeterinarianIds &&
          other.caseType == this.caseType &&
          other.status == this.status &&
          other.priority == this.priority &&
          other.chiefComplaint == this.chiefComplaint &&
          other.provisionalDiagnosis == this.provisionalDiagnosis &&
          other.finalDiagnosis == this.finalDiagnosis &&
          other.admittedAt == this.admittedAt &&
          other.dischargedAt == this.dischargedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class ClinicalCasesTableCompanion extends UpdateCompanion<ClinicalCaseData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> caseNumber;
  final Value<String> patientId;
  final Value<String> primaryVeterinarianId;
  final Value<String?> primaryVeterinarianName;
  final Value<String> assignedVeterinarianIds;
  final Value<String> caseType;
  final Value<String> status;
  final Value<String> priority;
  final Value<String> chiefComplaint;
  final Value<String?> provisionalDiagnosis;
  final Value<String?> finalDiagnosis;
  final Value<DateTime> admittedAt;
  final Value<DateTime?> dischargedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const ClinicalCasesTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.caseNumber = const Value.absent(),
    this.patientId = const Value.absent(),
    this.primaryVeterinarianId = const Value.absent(),
    this.primaryVeterinarianName = const Value.absent(),
    this.assignedVeterinarianIds = const Value.absent(),
    this.caseType = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.chiefComplaint = const Value.absent(),
    this.provisionalDiagnosis = const Value.absent(),
    this.finalDiagnosis = const Value.absent(),
    this.admittedAt = const Value.absent(),
    this.dischargedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClinicalCasesTableCompanion.insert({
    required String id,
    required String tenantId,
    required String caseNumber,
    required String patientId,
    required String primaryVeterinarianId,
    this.primaryVeterinarianName = const Value.absent(),
    this.assignedVeterinarianIds = const Value.absent(),
    this.caseType = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    required String chiefComplaint,
    this.provisionalDiagnosis = const Value.absent(),
    this.finalDiagnosis = const Value.absent(),
    required DateTime admittedAt,
    this.dischargedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        caseNumber = Value(caseNumber),
        patientId = Value(patientId),
        primaryVeterinarianId = Value(primaryVeterinarianId),
        chiefComplaint = Value(chiefComplaint),
        admittedAt = Value(admittedAt),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ClinicalCaseData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? caseNumber,
    Expression<String>? patientId,
    Expression<String>? primaryVeterinarianId,
    Expression<String>? primaryVeterinarianName,
    Expression<String>? assignedVeterinarianIds,
    Expression<String>? caseType,
    Expression<String>? status,
    Expression<String>? priority,
    Expression<String>? chiefComplaint,
    Expression<String>? provisionalDiagnosis,
    Expression<String>? finalDiagnosis,
    Expression<DateTime>? admittedAt,
    Expression<DateTime>? dischargedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (caseNumber != null) 'case_number': caseNumber,
      if (patientId != null) 'patient_id': patientId,
      if (primaryVeterinarianId != null)
        'primary_veterinarian_id': primaryVeterinarianId,
      if (primaryVeterinarianName != null)
        'primary_veterinarian_name': primaryVeterinarianName,
      if (assignedVeterinarianIds != null)
        'assigned_veterinarian_ids': assignedVeterinarianIds,
      if (caseType != null) 'case_type': caseType,
      if (status != null) 'status': status,
      if (priority != null) 'priority': priority,
      if (chiefComplaint != null) 'chief_complaint': chiefComplaint,
      if (provisionalDiagnosis != null)
        'provisional_diagnosis': provisionalDiagnosis,
      if (finalDiagnosis != null) 'final_diagnosis': finalDiagnosis,
      if (admittedAt != null) 'admitted_at': admittedAt,
      if (dischargedAt != null) 'discharged_at': dischargedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClinicalCasesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? caseNumber,
      Value<String>? patientId,
      Value<String>? primaryVeterinarianId,
      Value<String?>? primaryVeterinarianName,
      Value<String>? assignedVeterinarianIds,
      Value<String>? caseType,
      Value<String>? status,
      Value<String>? priority,
      Value<String>? chiefComplaint,
      Value<String?>? provisionalDiagnosis,
      Value<String?>? finalDiagnosis,
      Value<DateTime>? admittedAt,
      Value<DateTime?>? dischargedAt,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return ClinicalCasesTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      caseNumber: caseNumber ?? this.caseNumber,
      patientId: patientId ?? this.patientId,
      primaryVeterinarianId:
          primaryVeterinarianId ?? this.primaryVeterinarianId,
      primaryVeterinarianName:
          primaryVeterinarianName ?? this.primaryVeterinarianName,
      assignedVeterinarianIds:
          assignedVeterinarianIds ?? this.assignedVeterinarianIds,
      caseType: caseType ?? this.caseType,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      provisionalDiagnosis: provisionalDiagnosis ?? this.provisionalDiagnosis,
      finalDiagnosis: finalDiagnosis ?? this.finalDiagnosis,
      admittedAt: admittedAt ?? this.admittedAt,
      dischargedAt: dischargedAt ?? this.dischargedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (caseNumber.present) {
      map['case_number'] = Variable<String>(caseNumber.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (primaryVeterinarianId.present) {
      map['primary_veterinarian_id'] =
          Variable<String>(primaryVeterinarianId.value);
    }
    if (primaryVeterinarianName.present) {
      map['primary_veterinarian_name'] =
          Variable<String>(primaryVeterinarianName.value);
    }
    if (assignedVeterinarianIds.present) {
      map['assigned_veterinarian_ids'] =
          Variable<String>(assignedVeterinarianIds.value);
    }
    if (caseType.present) {
      map['case_type'] = Variable<String>(caseType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (chiefComplaint.present) {
      map['chief_complaint'] = Variable<String>(chiefComplaint.value);
    }
    if (provisionalDiagnosis.present) {
      map['provisional_diagnosis'] =
          Variable<String>(provisionalDiagnosis.value);
    }
    if (finalDiagnosis.present) {
      map['final_diagnosis'] = Variable<String>(finalDiagnosis.value);
    }
    if (admittedAt.present) {
      map['admitted_at'] = Variable<DateTime>(admittedAt.value);
    }
    if (dischargedAt.present) {
      map['discharged_at'] = Variable<DateTime>(dischargedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalCasesTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseNumber: $caseNumber, ')
          ..write('patientId: $patientId, ')
          ..write('primaryVeterinarianId: $primaryVeterinarianId, ')
          ..write('primaryVeterinarianName: $primaryVeterinarianName, ')
          ..write('assignedVeterinarianIds: $assignedVeterinarianIds, ')
          ..write('caseType: $caseType, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('provisionalDiagnosis: $provisionalDiagnosis, ')
          ..write('finalDiagnosis: $finalDiagnosis, ')
          ..write('admittedAt: $admittedAt, ')
          ..write('dischargedAt: $dischargedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VisitsTableTable extends VisitsTable
    with TableInfo<$VisitsTableTable, VisitData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
      'case_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _veterinarianIdMeta =
      const VerificationMeta('veterinarianId');
  @override
  late final GeneratedColumn<String> veterinarianId = GeneratedColumn<String>(
      'veterinarian_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _veterinarianNameMeta =
      const VerificationMeta('veterinarianName');
  @override
  late final GeneratedColumn<String> veterinarianName = GeneratedColumn<String>(
      'veterinarian_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _visitTypeMeta =
      const VerificationMeta('visitType');
  @override
  late final GeneratedColumn<String> visitType = GeneratedColumn<String>(
      'visit_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('consultation'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('open'));
  static const VerificationMeta _isSignedMeta =
      const VerificationMeta('isSigned');
  @override
  late final GeneratedColumn<bool> isSigned = GeneratedColumn<bool>(
      'is_signed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_signed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _signedAtMeta =
      const VerificationMeta('signedAt');
  @override
  late final GeneratedColumn<DateTime> signedAt = GeneratedColumn<DateTime>(
      'signed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _signedByMeta =
      const VerificationMeta('signedBy');
  @override
  late final GeneratedColumn<String> signedBy = GeneratedColumn<String>(
      'signed_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _visitDateMeta =
      const VerificationMeta('visitDate');
  @override
  late final GeneratedColumn<DateTime> visitDate = GeneratedColumn<DateTime>(
      'visit_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        caseId,
        patientId,
        veterinarianId,
        veterinarianName,
        title,
        visitType,
        status,
        isSigned,
        signedAt,
        signedBy,
        visitDate,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visits';
  @override
  VerificationContext validateIntegrity(Insertable<VisitData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('case_id')) {
      context.handle(_caseIdMeta,
          caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta));
    } else if (isInserting) {
      context.missing(_caseIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('veterinarian_id')) {
      context.handle(
          _veterinarianIdMeta,
          veterinarianId.isAcceptableOrUnknown(
              data['veterinarian_id']!, _veterinarianIdMeta));
    } else if (isInserting) {
      context.missing(_veterinarianIdMeta);
    }
    if (data.containsKey('veterinarian_name')) {
      context.handle(
          _veterinarianNameMeta,
          veterinarianName.isAcceptableOrUnknown(
              data['veterinarian_name']!, _veterinarianNameMeta));
    } else if (isInserting) {
      context.missing(_veterinarianNameMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('visit_type')) {
      context.handle(_visitTypeMeta,
          visitType.isAcceptableOrUnknown(data['visit_type']!, _visitTypeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('is_signed')) {
      context.handle(_isSignedMeta,
          isSigned.isAcceptableOrUnknown(data['is_signed']!, _isSignedMeta));
    }
    if (data.containsKey('signed_at')) {
      context.handle(_signedAtMeta,
          signedAt.isAcceptableOrUnknown(data['signed_at']!, _signedAtMeta));
    }
    if (data.containsKey('signed_by')) {
      context.handle(_signedByMeta,
          signedBy.isAcceptableOrUnknown(data['signed_by']!, _signedByMeta));
    }
    if (data.containsKey('visit_date')) {
      context.handle(_visitDateMeta,
          visitDate.isAcceptableOrUnknown(data['visit_date']!, _visitDateMeta));
    } else if (isInserting) {
      context.missing(_visitDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisitData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      caseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      veterinarianId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_id'])!,
      veterinarianName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_name'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      visitType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}visit_type'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      isSigned: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_signed'])!,
      signedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}signed_at']),
      signedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}signed_by']),
      visitDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}visit_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $VisitsTableTable createAlias(String alias) {
    return $VisitsTableTable(attachedDatabase, alias);
  }
}

class VisitData extends DataClass implements Insertable<VisitData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Foreign key linking visit to parent clinical case
  final String caseId;

  /// Patient identifier
  final String patientId;

  /// Assigned veterinarian identifier
  final String veterinarianId;

  /// Cached veterinarian display name
  final String veterinarianName;

  /// Title or purpose of the encounter (e.g. "Initial Consultation", "Follow-up Visit - Nov 11, 2026")
  final String title;

  /// Encounter workflow type: consultation, follow_up, emergency, routine, surgery_recheck
  final String visitType;

  /// Clinical lifecycle status: open, signed, closed
  final String status;

  /// Whether the medical record for this encounter has been formally signed and locked
  final bool isSigned;

  /// Timestamp when encounter was signed by clinician
  final DateTime? signedAt;

  /// Name or title of signing clinician
  final String? signedBy;

  /// Date & time of the visit encounter
  final DateTime visitDate;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;
  const VisitData(
      {required this.id,
      required this.tenantId,
      required this.caseId,
      required this.patientId,
      required this.veterinarianId,
      required this.veterinarianName,
      required this.title,
      required this.visitType,
      required this.status,
      required this.isSigned,
      this.signedAt,
      this.signedBy,
      required this.visitDate,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['case_id'] = Variable<String>(caseId);
    map['patient_id'] = Variable<String>(patientId);
    map['veterinarian_id'] = Variable<String>(veterinarianId);
    map['veterinarian_name'] = Variable<String>(veterinarianName);
    map['title'] = Variable<String>(title);
    map['visit_type'] = Variable<String>(visitType);
    map['status'] = Variable<String>(status);
    map['is_signed'] = Variable<bool>(isSigned);
    if (!nullToAbsent || signedAt != null) {
      map['signed_at'] = Variable<DateTime>(signedAt);
    }
    if (!nullToAbsent || signedBy != null) {
      map['signed_by'] = Variable<String>(signedBy);
    }
    map['visit_date'] = Variable<DateTime>(visitDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  VisitsTableCompanion toCompanion(bool nullToAbsent) {
    return VisitsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      caseId: Value(caseId),
      patientId: Value(patientId),
      veterinarianId: Value(veterinarianId),
      veterinarianName: Value(veterinarianName),
      title: Value(title),
      visitType: Value(visitType),
      status: Value(status),
      isSigned: Value(isSigned),
      signedAt: signedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(signedAt),
      signedBy: signedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(signedBy),
      visitDate: Value(visitDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory VisitData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      caseId: serializer.fromJson<String>(json['caseId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      veterinarianId: serializer.fromJson<String>(json['veterinarianId']),
      veterinarianName: serializer.fromJson<String>(json['veterinarianName']),
      title: serializer.fromJson<String>(json['title']),
      visitType: serializer.fromJson<String>(json['visitType']),
      status: serializer.fromJson<String>(json['status']),
      isSigned: serializer.fromJson<bool>(json['isSigned']),
      signedAt: serializer.fromJson<DateTime?>(json['signedAt']),
      signedBy: serializer.fromJson<String?>(json['signedBy']),
      visitDate: serializer.fromJson<DateTime>(json['visitDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'caseId': serializer.toJson<String>(caseId),
      'patientId': serializer.toJson<String>(patientId),
      'veterinarianId': serializer.toJson<String>(veterinarianId),
      'veterinarianName': serializer.toJson<String>(veterinarianName),
      'title': serializer.toJson<String>(title),
      'visitType': serializer.toJson<String>(visitType),
      'status': serializer.toJson<String>(status),
      'isSigned': serializer.toJson<bool>(isSigned),
      'signedAt': serializer.toJson<DateTime?>(signedAt),
      'signedBy': serializer.toJson<String?>(signedBy),
      'visitDate': serializer.toJson<DateTime>(visitDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  VisitData copyWith(
          {String? id,
          String? tenantId,
          String? caseId,
          String? patientId,
          String? veterinarianId,
          String? veterinarianName,
          String? title,
          String? visitType,
          String? status,
          bool? isSigned,
          Value<DateTime?> signedAt = const Value.absent(),
          Value<String?> signedBy = const Value.absent(),
          DateTime? visitDate,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus}) =>
      VisitData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        caseId: caseId ?? this.caseId,
        patientId: patientId ?? this.patientId,
        veterinarianId: veterinarianId ?? this.veterinarianId,
        veterinarianName: veterinarianName ?? this.veterinarianName,
        title: title ?? this.title,
        visitType: visitType ?? this.visitType,
        status: status ?? this.status,
        isSigned: isSigned ?? this.isSigned,
        signedAt: signedAt.present ? signedAt.value : this.signedAt,
        signedBy: signedBy.present ? signedBy.value : this.signedBy,
        visitDate: visitDate ?? this.visitDate,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  VisitData copyWithCompanion(VisitsTableCompanion data) {
    return VisitData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      veterinarianId: data.veterinarianId.present
          ? data.veterinarianId.value
          : this.veterinarianId,
      veterinarianName: data.veterinarianName.present
          ? data.veterinarianName.value
          : this.veterinarianName,
      title: data.title.present ? data.title.value : this.title,
      visitType: data.visitType.present ? data.visitType.value : this.visitType,
      status: data.status.present ? data.status.value : this.status,
      isSigned: data.isSigned.present ? data.isSigned.value : this.isSigned,
      signedAt: data.signedAt.present ? data.signedAt.value : this.signedAt,
      signedBy: data.signedBy.present ? data.signedBy.value : this.signedBy,
      visitDate: data.visitDate.present ? data.visitDate.value : this.visitDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseId: $caseId, ')
          ..write('patientId: $patientId, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('title: $title, ')
          ..write('visitType: $visitType, ')
          ..write('status: $status, ')
          ..write('isSigned: $isSigned, ')
          ..write('signedAt: $signedAt, ')
          ..write('signedBy: $signedBy, ')
          ..write('visitDate: $visitDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      caseId,
      patientId,
      veterinarianId,
      veterinarianName,
      title,
      visitType,
      status,
      isSigned,
      signedAt,
      signedBy,
      visitDate,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.caseId == this.caseId &&
          other.patientId == this.patientId &&
          other.veterinarianId == this.veterinarianId &&
          other.veterinarianName == this.veterinarianName &&
          other.title == this.title &&
          other.visitType == this.visitType &&
          other.status == this.status &&
          other.isSigned == this.isSigned &&
          other.signedAt == this.signedAt &&
          other.signedBy == this.signedBy &&
          other.visitDate == this.visitDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class VisitsTableCompanion extends UpdateCompanion<VisitData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> caseId;
  final Value<String> patientId;
  final Value<String> veterinarianId;
  final Value<String> veterinarianName;
  final Value<String> title;
  final Value<String> visitType;
  final Value<String> status;
  final Value<bool> isSigned;
  final Value<DateTime?> signedAt;
  final Value<String?> signedBy;
  final Value<DateTime> visitDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const VisitsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.veterinarianId = const Value.absent(),
    this.veterinarianName = const Value.absent(),
    this.title = const Value.absent(),
    this.visitType = const Value.absent(),
    this.status = const Value.absent(),
    this.isSigned = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.signedBy = const Value.absent(),
    this.visitDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VisitsTableCompanion.insert({
    required String id,
    required String tenantId,
    required String caseId,
    required String patientId,
    required String veterinarianId,
    required String veterinarianName,
    required String title,
    this.visitType = const Value.absent(),
    this.status = const Value.absent(),
    this.isSigned = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.signedBy = const Value.absent(),
    required DateTime visitDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        caseId = Value(caseId),
        patientId = Value(patientId),
        veterinarianId = Value(veterinarianId),
        veterinarianName = Value(veterinarianName),
        title = Value(title),
        visitDate = Value(visitDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<VisitData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? caseId,
    Expression<String>? patientId,
    Expression<String>? veterinarianId,
    Expression<String>? veterinarianName,
    Expression<String>? title,
    Expression<String>? visitType,
    Expression<String>? status,
    Expression<bool>? isSigned,
    Expression<DateTime>? signedAt,
    Expression<String>? signedBy,
    Expression<DateTime>? visitDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (caseId != null) 'case_id': caseId,
      if (patientId != null) 'patient_id': patientId,
      if (veterinarianId != null) 'veterinarian_id': veterinarianId,
      if (veterinarianName != null) 'veterinarian_name': veterinarianName,
      if (title != null) 'title': title,
      if (visitType != null) 'visit_type': visitType,
      if (status != null) 'status': status,
      if (isSigned != null) 'is_signed': isSigned,
      if (signedAt != null) 'signed_at': signedAt,
      if (signedBy != null) 'signed_by': signedBy,
      if (visitDate != null) 'visit_date': visitDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VisitsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? caseId,
      Value<String>? patientId,
      Value<String>? veterinarianId,
      Value<String>? veterinarianName,
      Value<String>? title,
      Value<String>? visitType,
      Value<String>? status,
      Value<bool>? isSigned,
      Value<DateTime?>? signedAt,
      Value<String?>? signedBy,
      Value<DateTime>? visitDate,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return VisitsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      caseId: caseId ?? this.caseId,
      patientId: patientId ?? this.patientId,
      veterinarianId: veterinarianId ?? this.veterinarianId,
      veterinarianName: veterinarianName ?? this.veterinarianName,
      title: title ?? this.title,
      visitType: visitType ?? this.visitType,
      status: status ?? this.status,
      isSigned: isSigned ?? this.isSigned,
      signedAt: signedAt ?? this.signedAt,
      signedBy: signedBy ?? this.signedBy,
      visitDate: visitDate ?? this.visitDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (veterinarianId.present) {
      map['veterinarian_id'] = Variable<String>(veterinarianId.value);
    }
    if (veterinarianName.present) {
      map['veterinarian_name'] = Variable<String>(veterinarianName.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (visitType.present) {
      map['visit_type'] = Variable<String>(visitType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isSigned.present) {
      map['is_signed'] = Variable<bool>(isSigned.value);
    }
    if (signedAt.present) {
      map['signed_at'] = Variable<DateTime>(signedAt.value);
    }
    if (signedBy.present) {
      map['signed_by'] = Variable<String>(signedBy.value);
    }
    if (visitDate.present) {
      map['visit_date'] = Variable<DateTime>(visitDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseId: $caseId, ')
          ..write('patientId: $patientId, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('title: $title, ')
          ..write('visitType: $visitType, ')
          ..write('status: $status, ')
          ..write('isSigned: $isSigned, ')
          ..write('signedAt: $signedAt, ')
          ..write('signedBy: $signedBy, ')
          ..write('visitDate: $visitDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClinicalProgressNotesTableTable extends ClinicalProgressNotesTable
    with TableInfo<$ClinicalProgressNotesTableTable, ClinicalProgressNoteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClinicalProgressNotesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
      'case_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _visitIdMeta =
      const VerificationMeta('visitId');
  @override
  late final GeneratedColumn<String> visitId = GeneratedColumn<String>(
      'visit_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES visits (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _veterinarianIdMeta =
      const VerificationMeta('veterinarianId');
  @override
  late final GeneratedColumn<String> veterinarianId = GeneratedColumn<String>(
      'veterinarian_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _veterinarianNameMeta =
      const VerificationMeta('veterinarianName');
  @override
  late final GeneratedColumn<String> veterinarianName = GeneratedColumn<String>(
      'veterinarian_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteTypeMeta =
      const VerificationMeta('noteType');
  @override
  late final GeneratedColumn<String> noteType = GeneratedColumn<String>(
      'note_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('soap'));
  static const VerificationMeta _subjectiveMeta =
      const VerificationMeta('subjective');
  @override
  late final GeneratedColumn<String> subjective = GeneratedColumn<String>(
      'subjective', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _objectiveMeta =
      const VerificationMeta('objective');
  @override
  late final GeneratedColumn<String> objective = GeneratedColumn<String>(
      'objective', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _assessmentMeta =
      const VerificationMeta('assessment');
  @override
  late final GeneratedColumn<String> assessment = GeneratedColumn<String>(
      'assessment', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _planMeta = const VerificationMeta('plan');
  @override
  late final GeneratedColumn<String> plan = GeneratedColumn<String>(
      'plan', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _temperatureCelsiusMeta =
      const VerificationMeta('temperatureCelsius');
  @override
  late final GeneratedColumn<double> temperatureCelsius =
      GeneratedColumn<double>('temperature_celsius', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _heartRateBpmMeta =
      const VerificationMeta('heartRateBpm');
  @override
  late final GeneratedColumn<int> heartRateBpm = GeneratedColumn<int>(
      'heart_rate_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _respiratoryRateBpmMeta =
      const VerificationMeta('respiratoryRateBpm');
  @override
  late final GeneratedColumn<int> respiratoryRateBpm = GeneratedColumn<int>(
      'respiratory_rate_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _bodyConditionScoreMeta =
      const VerificationMeta('bodyConditionScore');
  @override
  late final GeneratedColumn<int> bodyConditionScore = GeneratedColumn<int>(
      'body_condition_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _painScoreMeta =
      const VerificationMeta('painScore');
  @override
  late final GeneratedColumn<int> painScore = GeneratedColumn<int>(
      'pain_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _mucousMembraneMeta =
      const VerificationMeta('mucousMembrane');
  @override
  late final GeneratedColumn<String> mucousMembrane = GeneratedColumn<String>(
      'mucous_membrane', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _crtSecondsMeta =
      const VerificationMeta('crtSeconds');
  @override
  late final GeneratedColumn<double> crtSeconds = GeneratedColumn<double>(
      'crt_seconds', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _generalAttitudeMeta =
      const VerificationMeta('generalAttitude');
  @override
  late final GeneratedColumn<String> generalAttitude = GeneratedColumn<String>(
      'general_attitude', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _appetiteMeta =
      const VerificationMeta('appetite');
  @override
  late final GeneratedColumn<String> appetite = GeneratedColumn<String>(
      'appetite', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _examFindingsMeta =
      const VerificationMeta('examFindings');
  @override
  late final GeneratedColumn<String> examFindings = GeneratedColumn<String>(
      'exam_findings', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        caseId,
        visitId,
        patientId,
        veterinarianId,
        veterinarianName,
        noteType,
        subjective,
        objective,
        assessment,
        plan,
        temperatureCelsius,
        heartRateBpm,
        respiratoryRateBpm,
        bodyConditionScore,
        painScore,
        mucousMembrane,
        crtSeconds,
        generalAttitude,
        appetite,
        examFindings,
        recordedAt,
        createdAt,
        updatedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clinical_progress_notes';
  @override
  VerificationContext validateIntegrity(
      Insertable<ClinicalProgressNoteData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('case_id')) {
      context.handle(_caseIdMeta,
          caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta));
    } else if (isInserting) {
      context.missing(_caseIdMeta);
    }
    if (data.containsKey('visit_id')) {
      context.handle(_visitIdMeta,
          visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta));
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('veterinarian_id')) {
      context.handle(
          _veterinarianIdMeta,
          veterinarianId.isAcceptableOrUnknown(
              data['veterinarian_id']!, _veterinarianIdMeta));
    } else if (isInserting) {
      context.missing(_veterinarianIdMeta);
    }
    if (data.containsKey('veterinarian_name')) {
      context.handle(
          _veterinarianNameMeta,
          veterinarianName.isAcceptableOrUnknown(
              data['veterinarian_name']!, _veterinarianNameMeta));
    } else if (isInserting) {
      context.missing(_veterinarianNameMeta);
    }
    if (data.containsKey('note_type')) {
      context.handle(_noteTypeMeta,
          noteType.isAcceptableOrUnknown(data['note_type']!, _noteTypeMeta));
    }
    if (data.containsKey('subjective')) {
      context.handle(
          _subjectiveMeta,
          subjective.isAcceptableOrUnknown(
              data['subjective']!, _subjectiveMeta));
    }
    if (data.containsKey('objective')) {
      context.handle(_objectiveMeta,
          objective.isAcceptableOrUnknown(data['objective']!, _objectiveMeta));
    }
    if (data.containsKey('assessment')) {
      context.handle(
          _assessmentMeta,
          assessment.isAcceptableOrUnknown(
              data['assessment']!, _assessmentMeta));
    }
    if (data.containsKey('plan')) {
      context.handle(
          _planMeta, plan.isAcceptableOrUnknown(data['plan']!, _planMeta));
    }
    if (data.containsKey('temperature_celsius')) {
      context.handle(
          _temperatureCelsiusMeta,
          temperatureCelsius.isAcceptableOrUnknown(
              data['temperature_celsius']!, _temperatureCelsiusMeta));
    }
    if (data.containsKey('heart_rate_bpm')) {
      context.handle(
          _heartRateBpmMeta,
          heartRateBpm.isAcceptableOrUnknown(
              data['heart_rate_bpm']!, _heartRateBpmMeta));
    }
    if (data.containsKey('respiratory_rate_bpm')) {
      context.handle(
          _respiratoryRateBpmMeta,
          respiratoryRateBpm.isAcceptableOrUnknown(
              data['respiratory_rate_bpm']!, _respiratoryRateBpmMeta));
    }
    if (data.containsKey('body_condition_score')) {
      context.handle(
          _bodyConditionScoreMeta,
          bodyConditionScore.isAcceptableOrUnknown(
              data['body_condition_score']!, _bodyConditionScoreMeta));
    }
    if (data.containsKey('pain_score')) {
      context.handle(_painScoreMeta,
          painScore.isAcceptableOrUnknown(data['pain_score']!, _painScoreMeta));
    }
    if (data.containsKey('mucous_membrane')) {
      context.handle(
          _mucousMembraneMeta,
          mucousMembrane.isAcceptableOrUnknown(
              data['mucous_membrane']!, _mucousMembraneMeta));
    }
    if (data.containsKey('crt_seconds')) {
      context.handle(
          _crtSecondsMeta,
          crtSeconds.isAcceptableOrUnknown(
              data['crt_seconds']!, _crtSecondsMeta));
    }
    if (data.containsKey('general_attitude')) {
      context.handle(
          _generalAttitudeMeta,
          generalAttitude.isAcceptableOrUnknown(
              data['general_attitude']!, _generalAttitudeMeta));
    }
    if (data.containsKey('appetite')) {
      context.handle(_appetiteMeta,
          appetite.isAcceptableOrUnknown(data['appetite']!, _appetiteMeta));
    }
    if (data.containsKey('exam_findings')) {
      context.handle(
          _examFindingsMeta,
          examFindings.isAcceptableOrUnknown(
              data['exam_findings']!, _examFindingsMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClinicalProgressNoteData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClinicalProgressNoteData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      caseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_id'])!,
      visitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}visit_id']),
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      veterinarianId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_id'])!,
      veterinarianName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_name'])!,
      noteType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note_type'])!,
      subjective: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subjective']),
      objective: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}objective']),
      assessment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}assessment']),
      plan: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plan']),
      temperatureCelsius: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}temperature_celsius']),
      heartRateBpm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}heart_rate_bpm']),
      respiratoryRateBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}respiratory_rate_bpm']),
      bodyConditionScore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}body_condition_score']),
      painScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pain_score']),
      mucousMembrane: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mucous_membrane']),
      crtSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}crt_seconds']),
      generalAttitude: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}general_attitude']),
      appetite: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}appetite']),
      examFindings: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exam_findings']),
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $ClinicalProgressNotesTableTable createAlias(String alias) {
    return $ClinicalProgressNotesTableTable(attachedDatabase, alias);
  }
}

class ClinicalProgressNoteData extends DataClass
    implements Insertable<ClinicalProgressNoteData> {
  /// Primary UUID identifier
  final String id;

  /// Foreign key linking note to clinical encounter
  final String caseId;

  /// Optional scoped visit encounter identifier
  final String? visitId;

  /// Patient identifier
  final String patientId;

  /// Authoring clinician or veterinary nurse identifier
  final String veterinarianId;

  /// Clinician display name
  final String veterinarianName;

  /// Note category: soap, nursing_log, discharge_summary, addendum
  final String noteType;

  /// SOAP (S): Owner observations, demeanor, appetite, vomiting/diarrhea history
  final String? subjective;

  /// SOAP (O): Clinical examination findings, physical palpation
  final String? objective;

  /// SOAP (A): Clinical interpretation & differential diagnosis
  final String? assessment;

  /// SOAP (P): Treatment protocols, surgical plan, prescriptions
  final String? plan;

  /// Objective Vital: Rectal temperature in degrees Celsius (e.g. 38.5)
  final double? temperatureCelsius;

  /// Objective Vital: Heart rate in beats per minute
  final int? heartRateBpm;

  /// Objective Vital: Respiratory rate in breaths per minute
  final int? respiratoryRateBpm;

  /// Body Condition Score (1 to 9 Purina scale)
  final int? bodyConditionScore;

  /// Colorado State University Acute Pain Scale (0 to 4)
  final int? painScore;

  /// Mucous membrane status (e.g. Pink & Moist, Pale, Congested, Toxic, Icteric, Cyanotic)
  final String? mucousMembrane;

  /// Capillary Refill Time in seconds (e.g. 1.5, 2.0)
  final double? crtSeconds;

  /// General Attitude (e.g. BAR, QAR, Depressed, Obtunded, Anxious)
  final String? generalAttitude;

  /// Appetite status (e.g. Normal, Reduced, Anorexic)
  final String? appetite;

  /// Structured species-specific exam findings (JSON: respiratory, gastrointestinal, musculoskeletal)
  final String? examFindings;

  /// Timestamp when clinical examination was performed
  final DateTime recordedAt;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;
  const ClinicalProgressNoteData(
      {required this.id,
      required this.caseId,
      this.visitId,
      required this.patientId,
      required this.veterinarianId,
      required this.veterinarianName,
      required this.noteType,
      this.subjective,
      this.objective,
      this.assessment,
      this.plan,
      this.temperatureCelsius,
      this.heartRateBpm,
      this.respiratoryRateBpm,
      this.bodyConditionScore,
      this.painScore,
      this.mucousMembrane,
      this.crtSeconds,
      this.generalAttitude,
      this.appetite,
      this.examFindings,
      required this.recordedAt,
      required this.createdAt,
      required this.updatedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['case_id'] = Variable<String>(caseId);
    if (!nullToAbsent || visitId != null) {
      map['visit_id'] = Variable<String>(visitId);
    }
    map['patient_id'] = Variable<String>(patientId);
    map['veterinarian_id'] = Variable<String>(veterinarianId);
    map['veterinarian_name'] = Variable<String>(veterinarianName);
    map['note_type'] = Variable<String>(noteType);
    if (!nullToAbsent || subjective != null) {
      map['subjective'] = Variable<String>(subjective);
    }
    if (!nullToAbsent || objective != null) {
      map['objective'] = Variable<String>(objective);
    }
    if (!nullToAbsent || assessment != null) {
      map['assessment'] = Variable<String>(assessment);
    }
    if (!nullToAbsent || plan != null) {
      map['plan'] = Variable<String>(plan);
    }
    if (!nullToAbsent || temperatureCelsius != null) {
      map['temperature_celsius'] = Variable<double>(temperatureCelsius);
    }
    if (!nullToAbsent || heartRateBpm != null) {
      map['heart_rate_bpm'] = Variable<int>(heartRateBpm);
    }
    if (!nullToAbsent || respiratoryRateBpm != null) {
      map['respiratory_rate_bpm'] = Variable<int>(respiratoryRateBpm);
    }
    if (!nullToAbsent || bodyConditionScore != null) {
      map['body_condition_score'] = Variable<int>(bodyConditionScore);
    }
    if (!nullToAbsent || painScore != null) {
      map['pain_score'] = Variable<int>(painScore);
    }
    if (!nullToAbsent || mucousMembrane != null) {
      map['mucous_membrane'] = Variable<String>(mucousMembrane);
    }
    if (!nullToAbsent || crtSeconds != null) {
      map['crt_seconds'] = Variable<double>(crtSeconds);
    }
    if (!nullToAbsent || generalAttitude != null) {
      map['general_attitude'] = Variable<String>(generalAttitude);
    }
    if (!nullToAbsent || appetite != null) {
      map['appetite'] = Variable<String>(appetite);
    }
    if (!nullToAbsent || examFindings != null) {
      map['exam_findings'] = Variable<String>(examFindings);
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  ClinicalProgressNotesTableCompanion toCompanion(bool nullToAbsent) {
    return ClinicalProgressNotesTableCompanion(
      id: Value(id),
      caseId: Value(caseId),
      visitId: visitId == null && nullToAbsent
          ? const Value.absent()
          : Value(visitId),
      patientId: Value(patientId),
      veterinarianId: Value(veterinarianId),
      veterinarianName: Value(veterinarianName),
      noteType: Value(noteType),
      subjective: subjective == null && nullToAbsent
          ? const Value.absent()
          : Value(subjective),
      objective: objective == null && nullToAbsent
          ? const Value.absent()
          : Value(objective),
      assessment: assessment == null && nullToAbsent
          ? const Value.absent()
          : Value(assessment),
      plan: plan == null && nullToAbsent ? const Value.absent() : Value(plan),
      temperatureCelsius: temperatureCelsius == null && nullToAbsent
          ? const Value.absent()
          : Value(temperatureCelsius),
      heartRateBpm: heartRateBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(heartRateBpm),
      respiratoryRateBpm: respiratoryRateBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(respiratoryRateBpm),
      bodyConditionScore: bodyConditionScore == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyConditionScore),
      painScore: painScore == null && nullToAbsent
          ? const Value.absent()
          : Value(painScore),
      mucousMembrane: mucousMembrane == null && nullToAbsent
          ? const Value.absent()
          : Value(mucousMembrane),
      crtSeconds: crtSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(crtSeconds),
      generalAttitude: generalAttitude == null && nullToAbsent
          ? const Value.absent()
          : Value(generalAttitude),
      appetite: appetite == null && nullToAbsent
          ? const Value.absent()
          : Value(appetite),
      examFindings: examFindings == null && nullToAbsent
          ? const Value.absent()
          : Value(examFindings),
      recordedAt: Value(recordedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory ClinicalProgressNoteData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClinicalProgressNoteData(
      id: serializer.fromJson<String>(json['id']),
      caseId: serializer.fromJson<String>(json['caseId']),
      visitId: serializer.fromJson<String?>(json['visitId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      veterinarianId: serializer.fromJson<String>(json['veterinarianId']),
      veterinarianName: serializer.fromJson<String>(json['veterinarianName']),
      noteType: serializer.fromJson<String>(json['noteType']),
      subjective: serializer.fromJson<String?>(json['subjective']),
      objective: serializer.fromJson<String?>(json['objective']),
      assessment: serializer.fromJson<String?>(json['assessment']),
      plan: serializer.fromJson<String?>(json['plan']),
      temperatureCelsius:
          serializer.fromJson<double?>(json['temperatureCelsius']),
      heartRateBpm: serializer.fromJson<int?>(json['heartRateBpm']),
      respiratoryRateBpm: serializer.fromJson<int?>(json['respiratoryRateBpm']),
      bodyConditionScore: serializer.fromJson<int?>(json['bodyConditionScore']),
      painScore: serializer.fromJson<int?>(json['painScore']),
      mucousMembrane: serializer.fromJson<String?>(json['mucousMembrane']),
      crtSeconds: serializer.fromJson<double?>(json['crtSeconds']),
      generalAttitude: serializer.fromJson<String?>(json['generalAttitude']),
      appetite: serializer.fromJson<String?>(json['appetite']),
      examFindings: serializer.fromJson<String?>(json['examFindings']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'caseId': serializer.toJson<String>(caseId),
      'visitId': serializer.toJson<String?>(visitId),
      'patientId': serializer.toJson<String>(patientId),
      'veterinarianId': serializer.toJson<String>(veterinarianId),
      'veterinarianName': serializer.toJson<String>(veterinarianName),
      'noteType': serializer.toJson<String>(noteType),
      'subjective': serializer.toJson<String?>(subjective),
      'objective': serializer.toJson<String?>(objective),
      'assessment': serializer.toJson<String?>(assessment),
      'plan': serializer.toJson<String?>(plan),
      'temperatureCelsius': serializer.toJson<double?>(temperatureCelsius),
      'heartRateBpm': serializer.toJson<int?>(heartRateBpm),
      'respiratoryRateBpm': serializer.toJson<int?>(respiratoryRateBpm),
      'bodyConditionScore': serializer.toJson<int?>(bodyConditionScore),
      'painScore': serializer.toJson<int?>(painScore),
      'mucousMembrane': serializer.toJson<String?>(mucousMembrane),
      'crtSeconds': serializer.toJson<double?>(crtSeconds),
      'generalAttitude': serializer.toJson<String?>(generalAttitude),
      'appetite': serializer.toJson<String?>(appetite),
      'examFindings': serializer.toJson<String?>(examFindings),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  ClinicalProgressNoteData copyWith(
          {String? id,
          String? caseId,
          Value<String?> visitId = const Value.absent(),
          String? patientId,
          String? veterinarianId,
          String? veterinarianName,
          String? noteType,
          Value<String?> subjective = const Value.absent(),
          Value<String?> objective = const Value.absent(),
          Value<String?> assessment = const Value.absent(),
          Value<String?> plan = const Value.absent(),
          Value<double?> temperatureCelsius = const Value.absent(),
          Value<int?> heartRateBpm = const Value.absent(),
          Value<int?> respiratoryRateBpm = const Value.absent(),
          Value<int?> bodyConditionScore = const Value.absent(),
          Value<int?> painScore = const Value.absent(),
          Value<String?> mucousMembrane = const Value.absent(),
          Value<double?> crtSeconds = const Value.absent(),
          Value<String?> generalAttitude = const Value.absent(),
          Value<String?> appetite = const Value.absent(),
          Value<String?> examFindings = const Value.absent(),
          DateTime? recordedAt,
          DateTime? createdAt,
          DateTime? updatedAt,
          String? syncStatus}) =>
      ClinicalProgressNoteData(
        id: id ?? this.id,
        caseId: caseId ?? this.caseId,
        visitId: visitId.present ? visitId.value : this.visitId,
        patientId: patientId ?? this.patientId,
        veterinarianId: veterinarianId ?? this.veterinarianId,
        veterinarianName: veterinarianName ?? this.veterinarianName,
        noteType: noteType ?? this.noteType,
        subjective: subjective.present ? subjective.value : this.subjective,
        objective: objective.present ? objective.value : this.objective,
        assessment: assessment.present ? assessment.value : this.assessment,
        plan: plan.present ? plan.value : this.plan,
        temperatureCelsius: temperatureCelsius.present
            ? temperatureCelsius.value
            : this.temperatureCelsius,
        heartRateBpm:
            heartRateBpm.present ? heartRateBpm.value : this.heartRateBpm,
        respiratoryRateBpm: respiratoryRateBpm.present
            ? respiratoryRateBpm.value
            : this.respiratoryRateBpm,
        bodyConditionScore: bodyConditionScore.present
            ? bodyConditionScore.value
            : this.bodyConditionScore,
        painScore: painScore.present ? painScore.value : this.painScore,
        mucousMembrane:
            mucousMembrane.present ? mucousMembrane.value : this.mucousMembrane,
        crtSeconds: crtSeconds.present ? crtSeconds.value : this.crtSeconds,
        generalAttitude: generalAttitude.present
            ? generalAttitude.value
            : this.generalAttitude,
        appetite: appetite.present ? appetite.value : this.appetite,
        examFindings:
            examFindings.present ? examFindings.value : this.examFindings,
        recordedAt: recordedAt ?? this.recordedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  ClinicalProgressNoteData copyWithCompanion(
      ClinicalProgressNotesTableCompanion data) {
    return ClinicalProgressNoteData(
      id: data.id.present ? data.id.value : this.id,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      veterinarianId: data.veterinarianId.present
          ? data.veterinarianId.value
          : this.veterinarianId,
      veterinarianName: data.veterinarianName.present
          ? data.veterinarianName.value
          : this.veterinarianName,
      noteType: data.noteType.present ? data.noteType.value : this.noteType,
      subjective:
          data.subjective.present ? data.subjective.value : this.subjective,
      objective: data.objective.present ? data.objective.value : this.objective,
      assessment:
          data.assessment.present ? data.assessment.value : this.assessment,
      plan: data.plan.present ? data.plan.value : this.plan,
      temperatureCelsius: data.temperatureCelsius.present
          ? data.temperatureCelsius.value
          : this.temperatureCelsius,
      heartRateBpm: data.heartRateBpm.present
          ? data.heartRateBpm.value
          : this.heartRateBpm,
      respiratoryRateBpm: data.respiratoryRateBpm.present
          ? data.respiratoryRateBpm.value
          : this.respiratoryRateBpm,
      bodyConditionScore: data.bodyConditionScore.present
          ? data.bodyConditionScore.value
          : this.bodyConditionScore,
      painScore: data.painScore.present ? data.painScore.value : this.painScore,
      mucousMembrane: data.mucousMembrane.present
          ? data.mucousMembrane.value
          : this.mucousMembrane,
      crtSeconds:
          data.crtSeconds.present ? data.crtSeconds.value : this.crtSeconds,
      generalAttitude: data.generalAttitude.present
          ? data.generalAttitude.value
          : this.generalAttitude,
      appetite: data.appetite.present ? data.appetite.value : this.appetite,
      examFindings: data.examFindings.present
          ? data.examFindings.value
          : this.examFindings,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalProgressNoteData(')
          ..write('id: $id, ')
          ..write('caseId: $caseId, ')
          ..write('visitId: $visitId, ')
          ..write('patientId: $patientId, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('noteType: $noteType, ')
          ..write('subjective: $subjective, ')
          ..write('objective: $objective, ')
          ..write('assessment: $assessment, ')
          ..write('plan: $plan, ')
          ..write('temperatureCelsius: $temperatureCelsius, ')
          ..write('heartRateBpm: $heartRateBpm, ')
          ..write('respiratoryRateBpm: $respiratoryRateBpm, ')
          ..write('bodyConditionScore: $bodyConditionScore, ')
          ..write('painScore: $painScore, ')
          ..write('mucousMembrane: $mucousMembrane, ')
          ..write('crtSeconds: $crtSeconds, ')
          ..write('generalAttitude: $generalAttitude, ')
          ..write('appetite: $appetite, ')
          ..write('examFindings: $examFindings, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        caseId,
        visitId,
        patientId,
        veterinarianId,
        veterinarianName,
        noteType,
        subjective,
        objective,
        assessment,
        plan,
        temperatureCelsius,
        heartRateBpm,
        respiratoryRateBpm,
        bodyConditionScore,
        painScore,
        mucousMembrane,
        crtSeconds,
        generalAttitude,
        appetite,
        examFindings,
        recordedAt,
        createdAt,
        updatedAt,
        syncStatus
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClinicalProgressNoteData &&
          other.id == this.id &&
          other.caseId == this.caseId &&
          other.visitId == this.visitId &&
          other.patientId == this.patientId &&
          other.veterinarianId == this.veterinarianId &&
          other.veterinarianName == this.veterinarianName &&
          other.noteType == this.noteType &&
          other.subjective == this.subjective &&
          other.objective == this.objective &&
          other.assessment == this.assessment &&
          other.plan == this.plan &&
          other.temperatureCelsius == this.temperatureCelsius &&
          other.heartRateBpm == this.heartRateBpm &&
          other.respiratoryRateBpm == this.respiratoryRateBpm &&
          other.bodyConditionScore == this.bodyConditionScore &&
          other.painScore == this.painScore &&
          other.mucousMembrane == this.mucousMembrane &&
          other.crtSeconds == this.crtSeconds &&
          other.generalAttitude == this.generalAttitude &&
          other.appetite == this.appetite &&
          other.examFindings == this.examFindings &&
          other.recordedAt == this.recordedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class ClinicalProgressNotesTableCompanion
    extends UpdateCompanion<ClinicalProgressNoteData> {
  final Value<String> id;
  final Value<String> caseId;
  final Value<String?> visitId;
  final Value<String> patientId;
  final Value<String> veterinarianId;
  final Value<String> veterinarianName;
  final Value<String> noteType;
  final Value<String?> subjective;
  final Value<String?> objective;
  final Value<String?> assessment;
  final Value<String?> plan;
  final Value<double?> temperatureCelsius;
  final Value<int?> heartRateBpm;
  final Value<int?> respiratoryRateBpm;
  final Value<int?> bodyConditionScore;
  final Value<int?> painScore;
  final Value<String?> mucousMembrane;
  final Value<double?> crtSeconds;
  final Value<String?> generalAttitude;
  final Value<String?> appetite;
  final Value<String?> examFindings;
  final Value<DateTime> recordedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const ClinicalProgressNotesTableCompanion({
    this.id = const Value.absent(),
    this.caseId = const Value.absent(),
    this.visitId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.veterinarianId = const Value.absent(),
    this.veterinarianName = const Value.absent(),
    this.noteType = const Value.absent(),
    this.subjective = const Value.absent(),
    this.objective = const Value.absent(),
    this.assessment = const Value.absent(),
    this.plan = const Value.absent(),
    this.temperatureCelsius = const Value.absent(),
    this.heartRateBpm = const Value.absent(),
    this.respiratoryRateBpm = const Value.absent(),
    this.bodyConditionScore = const Value.absent(),
    this.painScore = const Value.absent(),
    this.mucousMembrane = const Value.absent(),
    this.crtSeconds = const Value.absent(),
    this.generalAttitude = const Value.absent(),
    this.appetite = const Value.absent(),
    this.examFindings = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClinicalProgressNotesTableCompanion.insert({
    required String id,
    required String caseId,
    this.visitId = const Value.absent(),
    required String patientId,
    required String veterinarianId,
    required String veterinarianName,
    this.noteType = const Value.absent(),
    this.subjective = const Value.absent(),
    this.objective = const Value.absent(),
    this.assessment = const Value.absent(),
    this.plan = const Value.absent(),
    this.temperatureCelsius = const Value.absent(),
    this.heartRateBpm = const Value.absent(),
    this.respiratoryRateBpm = const Value.absent(),
    this.bodyConditionScore = const Value.absent(),
    this.painScore = const Value.absent(),
    this.mucousMembrane = const Value.absent(),
    this.crtSeconds = const Value.absent(),
    this.generalAttitude = const Value.absent(),
    this.appetite = const Value.absent(),
    this.examFindings = const Value.absent(),
    required DateTime recordedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        caseId = Value(caseId),
        patientId = Value(patientId),
        veterinarianId = Value(veterinarianId),
        veterinarianName = Value(veterinarianName),
        recordedAt = Value(recordedAt),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ClinicalProgressNoteData> custom({
    Expression<String>? id,
    Expression<String>? caseId,
    Expression<String>? visitId,
    Expression<String>? patientId,
    Expression<String>? veterinarianId,
    Expression<String>? veterinarianName,
    Expression<String>? noteType,
    Expression<String>? subjective,
    Expression<String>? objective,
    Expression<String>? assessment,
    Expression<String>? plan,
    Expression<double>? temperatureCelsius,
    Expression<int>? heartRateBpm,
    Expression<int>? respiratoryRateBpm,
    Expression<int>? bodyConditionScore,
    Expression<int>? painScore,
    Expression<String>? mucousMembrane,
    Expression<double>? crtSeconds,
    Expression<String>? generalAttitude,
    Expression<String>? appetite,
    Expression<String>? examFindings,
    Expression<DateTime>? recordedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (caseId != null) 'case_id': caseId,
      if (visitId != null) 'visit_id': visitId,
      if (patientId != null) 'patient_id': patientId,
      if (veterinarianId != null) 'veterinarian_id': veterinarianId,
      if (veterinarianName != null) 'veterinarian_name': veterinarianName,
      if (noteType != null) 'note_type': noteType,
      if (subjective != null) 'subjective': subjective,
      if (objective != null) 'objective': objective,
      if (assessment != null) 'assessment': assessment,
      if (plan != null) 'plan': plan,
      if (temperatureCelsius != null) 'temperature_celsius': temperatureCelsius,
      if (heartRateBpm != null) 'heart_rate_bpm': heartRateBpm,
      if (respiratoryRateBpm != null)
        'respiratory_rate_bpm': respiratoryRateBpm,
      if (bodyConditionScore != null)
        'body_condition_score': bodyConditionScore,
      if (painScore != null) 'pain_score': painScore,
      if (mucousMembrane != null) 'mucous_membrane': mucousMembrane,
      if (crtSeconds != null) 'crt_seconds': crtSeconds,
      if (generalAttitude != null) 'general_attitude': generalAttitude,
      if (appetite != null) 'appetite': appetite,
      if (examFindings != null) 'exam_findings': examFindings,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClinicalProgressNotesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? caseId,
      Value<String?>? visitId,
      Value<String>? patientId,
      Value<String>? veterinarianId,
      Value<String>? veterinarianName,
      Value<String>? noteType,
      Value<String?>? subjective,
      Value<String?>? objective,
      Value<String?>? assessment,
      Value<String?>? plan,
      Value<double?>? temperatureCelsius,
      Value<int?>? heartRateBpm,
      Value<int?>? respiratoryRateBpm,
      Value<int?>? bodyConditionScore,
      Value<int?>? painScore,
      Value<String?>? mucousMembrane,
      Value<double?>? crtSeconds,
      Value<String?>? generalAttitude,
      Value<String?>? appetite,
      Value<String?>? examFindings,
      Value<DateTime>? recordedAt,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return ClinicalProgressNotesTableCompanion(
      id: id ?? this.id,
      caseId: caseId ?? this.caseId,
      visitId: visitId ?? this.visitId,
      patientId: patientId ?? this.patientId,
      veterinarianId: veterinarianId ?? this.veterinarianId,
      veterinarianName: veterinarianName ?? this.veterinarianName,
      noteType: noteType ?? this.noteType,
      subjective: subjective ?? this.subjective,
      objective: objective ?? this.objective,
      assessment: assessment ?? this.assessment,
      plan: plan ?? this.plan,
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
      heartRateBpm: heartRateBpm ?? this.heartRateBpm,
      respiratoryRateBpm: respiratoryRateBpm ?? this.respiratoryRateBpm,
      bodyConditionScore: bodyConditionScore ?? this.bodyConditionScore,
      painScore: painScore ?? this.painScore,
      mucousMembrane: mucousMembrane ?? this.mucousMembrane,
      crtSeconds: crtSeconds ?? this.crtSeconds,
      generalAttitude: generalAttitude ?? this.generalAttitude,
      appetite: appetite ?? this.appetite,
      examFindings: examFindings ?? this.examFindings,
      recordedAt: recordedAt ?? this.recordedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (visitId.present) {
      map['visit_id'] = Variable<String>(visitId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (veterinarianId.present) {
      map['veterinarian_id'] = Variable<String>(veterinarianId.value);
    }
    if (veterinarianName.present) {
      map['veterinarian_name'] = Variable<String>(veterinarianName.value);
    }
    if (noteType.present) {
      map['note_type'] = Variable<String>(noteType.value);
    }
    if (subjective.present) {
      map['subjective'] = Variable<String>(subjective.value);
    }
    if (objective.present) {
      map['objective'] = Variable<String>(objective.value);
    }
    if (assessment.present) {
      map['assessment'] = Variable<String>(assessment.value);
    }
    if (plan.present) {
      map['plan'] = Variable<String>(plan.value);
    }
    if (temperatureCelsius.present) {
      map['temperature_celsius'] = Variable<double>(temperatureCelsius.value);
    }
    if (heartRateBpm.present) {
      map['heart_rate_bpm'] = Variable<int>(heartRateBpm.value);
    }
    if (respiratoryRateBpm.present) {
      map['respiratory_rate_bpm'] = Variable<int>(respiratoryRateBpm.value);
    }
    if (bodyConditionScore.present) {
      map['body_condition_score'] = Variable<int>(bodyConditionScore.value);
    }
    if (painScore.present) {
      map['pain_score'] = Variable<int>(painScore.value);
    }
    if (mucousMembrane.present) {
      map['mucous_membrane'] = Variable<String>(mucousMembrane.value);
    }
    if (crtSeconds.present) {
      map['crt_seconds'] = Variable<double>(crtSeconds.value);
    }
    if (generalAttitude.present) {
      map['general_attitude'] = Variable<String>(generalAttitude.value);
    }
    if (appetite.present) {
      map['appetite'] = Variable<String>(appetite.value);
    }
    if (examFindings.present) {
      map['exam_findings'] = Variable<String>(examFindings.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalProgressNotesTableCompanion(')
          ..write('id: $id, ')
          ..write('caseId: $caseId, ')
          ..write('visitId: $visitId, ')
          ..write('patientId: $patientId, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('noteType: $noteType, ')
          ..write('subjective: $subjective, ')
          ..write('objective: $objective, ')
          ..write('assessment: $assessment, ')
          ..write('plan: $plan, ')
          ..write('temperatureCelsius: $temperatureCelsius, ')
          ..write('heartRateBpm: $heartRateBpm, ')
          ..write('respiratoryRateBpm: $respiratoryRateBpm, ')
          ..write('bodyConditionScore: $bodyConditionScore, ')
          ..write('painScore: $painScore, ')
          ..write('mucousMembrane: $mucousMembrane, ')
          ..write('crtSeconds: $crtSeconds, ')
          ..write('generalAttitude: $generalAttitude, ')
          ..write('appetite: $appetite, ')
          ..write('examFindings: $examFindings, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseAdministrationsTableTable extends DoseAdministrationsTable
    with TableInfo<$DoseAdministrationsTableTable, DoseAdministrationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseAdministrationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _visitIdMeta =
      const VerificationMeta('visitId');
  @override
  late final GeneratedColumn<String> visitId = GeneratedColumn<String>(
      'visit_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES visits (id)'));
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
      'case_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _medicineNameMeta =
      const VerificationMeta('medicineName');
  @override
  late final GeneratedColumn<String> medicineName = GeneratedColumn<String>(
      'medicine_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _doseQuantityMeta =
      const VerificationMeta('doseQuantity');
  @override
  late final GeneratedColumn<String> doseQuantity = GeneratedColumn<String>(
      'dose_quantity', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
      'route', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clinicalNotesMeta =
      const VerificationMeta('clinicalNotes');
  @override
  late final GeneratedColumn<String> clinicalNotes = GeneratedColumn<String>(
      'clinical_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _veterinarianIdMeta =
      const VerificationMeta('veterinarianId');
  @override
  late final GeneratedColumn<String> veterinarianId = GeneratedColumn<String>(
      'veterinarian_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _veterinarianNameMeta =
      const VerificationMeta('veterinarianName');
  @override
  late final GeneratedColumn<String> veterinarianName = GeneratedColumn<String>(
      'veterinarian_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _administeredAtMeta =
      const VerificationMeta('administeredAt');
  @override
  late final GeneratedColumn<DateTime> administeredAt =
      GeneratedColumn<DateTime>('administered_at', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        visitId,
        caseId,
        patientId,
        productId,
        medicineName,
        doseQuantity,
        unit,
        route,
        clinicalNotes,
        veterinarianId,
        veterinarianName,
        administeredAt,
        createdAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_administrations';
  @override
  VerificationContext validateIntegrity(
      Insertable<DoseAdministrationData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('visit_id')) {
      context.handle(_visitIdMeta,
          visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta));
    } else if (isInserting) {
      context.missing(_visitIdMeta);
    }
    if (data.containsKey('case_id')) {
      context.handle(_caseIdMeta,
          caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta));
    } else if (isInserting) {
      context.missing(_caseIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    }
    if (data.containsKey('medicine_name')) {
      context.handle(
          _medicineNameMeta,
          medicineName.isAcceptableOrUnknown(
              data['medicine_name']!, _medicineNameMeta));
    } else if (isInserting) {
      context.missing(_medicineNameMeta);
    }
    if (data.containsKey('dose_quantity')) {
      context.handle(
          _doseQuantityMeta,
          doseQuantity.isAcceptableOrUnknown(
              data['dose_quantity']!, _doseQuantityMeta));
    } else if (isInserting) {
      context.missing(_doseQuantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
          _routeMeta, route.isAcceptableOrUnknown(data['route']!, _routeMeta));
    } else if (isInserting) {
      context.missing(_routeMeta);
    }
    if (data.containsKey('clinical_notes')) {
      context.handle(
          _clinicalNotesMeta,
          clinicalNotes.isAcceptableOrUnknown(
              data['clinical_notes']!, _clinicalNotesMeta));
    }
    if (data.containsKey('veterinarian_id')) {
      context.handle(
          _veterinarianIdMeta,
          veterinarianId.isAcceptableOrUnknown(
              data['veterinarian_id']!, _veterinarianIdMeta));
    } else if (isInserting) {
      context.missing(_veterinarianIdMeta);
    }
    if (data.containsKey('veterinarian_name')) {
      context.handle(
          _veterinarianNameMeta,
          veterinarianName.isAcceptableOrUnknown(
              data['veterinarian_name']!, _veterinarianNameMeta));
    } else if (isInserting) {
      context.missing(_veterinarianNameMeta);
    }
    if (data.containsKey('administered_at')) {
      context.handle(
          _administeredAtMeta,
          administeredAt.isAcceptableOrUnknown(
              data['administered_at']!, _administeredAtMeta));
    } else if (isInserting) {
      context.missing(_administeredAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseAdministrationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseAdministrationData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      visitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}visit_id'])!,
      caseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id']),
      medicineName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medicine_name'])!,
      doseQuantity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dose_quantity'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      route: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}route'])!,
      clinicalNotes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}clinical_notes']),
      veterinarianId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_id'])!,
      veterinarianName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}veterinarian_name'])!,
      administeredAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}administered_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $DoseAdministrationsTableTable createAlias(String alias) {
    return $DoseAdministrationsTableTable(attachedDatabase, alias);
  }
}

class DoseAdministrationData extends DataClass
    implements Insertable<DoseAdministrationData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Scoped encounter/visit identifier
  final String visitId;

  /// Parent clinical case identifier
  final String caseId;

  /// Patient identifier
  final String patientId;

  /// Linked clinic inventory product identifier
  final String? productId;

  /// Name of the administered drug/medication
  final String medicineName;

  /// Administered dosage quantity (e.g. "1.5", "250")
  final String doseQuantity;

  /// Measurement unit (e.g. "ml", "mg", "tablets")
  final String unit;

  /// Administration route (e.g. "SQ (Subcutaneous)", "IV (Intravenous)", "PO (Oral)")
  final String route;

  /// Optional clinical administration notes
  final String? clinicalNotes;

  /// Administering clinician identifier
  final String veterinarianId;

  /// Administering clinician display name
  final String veterinarianName;

  /// Exact timestamp when dose was given
  final DateTime administeredAt;

  /// Creation timestamp
  final DateTime createdAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;
  const DoseAdministrationData(
      {required this.id,
      required this.tenantId,
      required this.visitId,
      required this.caseId,
      required this.patientId,
      this.productId,
      required this.medicineName,
      required this.doseQuantity,
      required this.unit,
      required this.route,
      this.clinicalNotes,
      required this.veterinarianId,
      required this.veterinarianName,
      required this.administeredAt,
      required this.createdAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['visit_id'] = Variable<String>(visitId);
    map['case_id'] = Variable<String>(caseId);
    map['patient_id'] = Variable<String>(patientId);
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    map['medicine_name'] = Variable<String>(medicineName);
    map['dose_quantity'] = Variable<String>(doseQuantity);
    map['unit'] = Variable<String>(unit);
    map['route'] = Variable<String>(route);
    if (!nullToAbsent || clinicalNotes != null) {
      map['clinical_notes'] = Variable<String>(clinicalNotes);
    }
    map['veterinarian_id'] = Variable<String>(veterinarianId);
    map['veterinarian_name'] = Variable<String>(veterinarianName);
    map['administered_at'] = Variable<DateTime>(administeredAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  DoseAdministrationsTableCompanion toCompanion(bool nullToAbsent) {
    return DoseAdministrationsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      visitId: Value(visitId),
      caseId: Value(caseId),
      patientId: Value(patientId),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      medicineName: Value(medicineName),
      doseQuantity: Value(doseQuantity),
      unit: Value(unit),
      route: Value(route),
      clinicalNotes: clinicalNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicalNotes),
      veterinarianId: Value(veterinarianId),
      veterinarianName: Value(veterinarianName),
      administeredAt: Value(administeredAt),
      createdAt: Value(createdAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory DoseAdministrationData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseAdministrationData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      visitId: serializer.fromJson<String>(json['visitId']),
      caseId: serializer.fromJson<String>(json['caseId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      productId: serializer.fromJson<String?>(json['productId']),
      medicineName: serializer.fromJson<String>(json['medicineName']),
      doseQuantity: serializer.fromJson<String>(json['doseQuantity']),
      unit: serializer.fromJson<String>(json['unit']),
      route: serializer.fromJson<String>(json['route']),
      clinicalNotes: serializer.fromJson<String?>(json['clinicalNotes']),
      veterinarianId: serializer.fromJson<String>(json['veterinarianId']),
      veterinarianName: serializer.fromJson<String>(json['veterinarianName']),
      administeredAt: serializer.fromJson<DateTime>(json['administeredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'visitId': serializer.toJson<String>(visitId),
      'caseId': serializer.toJson<String>(caseId),
      'patientId': serializer.toJson<String>(patientId),
      'productId': serializer.toJson<String?>(productId),
      'medicineName': serializer.toJson<String>(medicineName),
      'doseQuantity': serializer.toJson<String>(doseQuantity),
      'unit': serializer.toJson<String>(unit),
      'route': serializer.toJson<String>(route),
      'clinicalNotes': serializer.toJson<String?>(clinicalNotes),
      'veterinarianId': serializer.toJson<String>(veterinarianId),
      'veterinarianName': serializer.toJson<String>(veterinarianName),
      'administeredAt': serializer.toJson<DateTime>(administeredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  DoseAdministrationData copyWith(
          {String? id,
          String? tenantId,
          String? visitId,
          String? caseId,
          String? patientId,
          Value<String?> productId = const Value.absent(),
          String? medicineName,
          String? doseQuantity,
          String? unit,
          String? route,
          Value<String?> clinicalNotes = const Value.absent(),
          String? veterinarianId,
          String? veterinarianName,
          DateTime? administeredAt,
          DateTime? createdAt,
          String? syncStatus}) =>
      DoseAdministrationData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        visitId: visitId ?? this.visitId,
        caseId: caseId ?? this.caseId,
        patientId: patientId ?? this.patientId,
        productId: productId.present ? productId.value : this.productId,
        medicineName: medicineName ?? this.medicineName,
        doseQuantity: doseQuantity ?? this.doseQuantity,
        unit: unit ?? this.unit,
        route: route ?? this.route,
        clinicalNotes:
            clinicalNotes.present ? clinicalNotes.value : this.clinicalNotes,
        veterinarianId: veterinarianId ?? this.veterinarianId,
        veterinarianName: veterinarianName ?? this.veterinarianName,
        administeredAt: administeredAt ?? this.administeredAt,
        createdAt: createdAt ?? this.createdAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  DoseAdministrationData copyWithCompanion(
      DoseAdministrationsTableCompanion data) {
    return DoseAdministrationData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      productId: data.productId.present ? data.productId.value : this.productId,
      medicineName: data.medicineName.present
          ? data.medicineName.value
          : this.medicineName,
      doseQuantity: data.doseQuantity.present
          ? data.doseQuantity.value
          : this.doseQuantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      route: data.route.present ? data.route.value : this.route,
      clinicalNotes: data.clinicalNotes.present
          ? data.clinicalNotes.value
          : this.clinicalNotes,
      veterinarianId: data.veterinarianId.present
          ? data.veterinarianId.value
          : this.veterinarianId,
      veterinarianName: data.veterinarianName.present
          ? data.veterinarianName.value
          : this.veterinarianName,
      administeredAt: data.administeredAt.present
          ? data.administeredAt.value
          : this.administeredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseAdministrationData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('visitId: $visitId, ')
          ..write('caseId: $caseId, ')
          ..write('patientId: $patientId, ')
          ..write('productId: $productId, ')
          ..write('medicineName: $medicineName, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('unit: $unit, ')
          ..write('route: $route, ')
          ..write('clinicalNotes: $clinicalNotes, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('administeredAt: $administeredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      visitId,
      caseId,
      patientId,
      productId,
      medicineName,
      doseQuantity,
      unit,
      route,
      clinicalNotes,
      veterinarianId,
      veterinarianName,
      administeredAt,
      createdAt,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseAdministrationData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.visitId == this.visitId &&
          other.caseId == this.caseId &&
          other.patientId == this.patientId &&
          other.productId == this.productId &&
          other.medicineName == this.medicineName &&
          other.doseQuantity == this.doseQuantity &&
          other.unit == this.unit &&
          other.route == this.route &&
          other.clinicalNotes == this.clinicalNotes &&
          other.veterinarianId == this.veterinarianId &&
          other.veterinarianName == this.veterinarianName &&
          other.administeredAt == this.administeredAt &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus);
}

class DoseAdministrationsTableCompanion
    extends UpdateCompanion<DoseAdministrationData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> visitId;
  final Value<String> caseId;
  final Value<String> patientId;
  final Value<String?> productId;
  final Value<String> medicineName;
  final Value<String> doseQuantity;
  final Value<String> unit;
  final Value<String> route;
  final Value<String?> clinicalNotes;
  final Value<String> veterinarianId;
  final Value<String> veterinarianName;
  final Value<DateTime> administeredAt;
  final Value<DateTime> createdAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const DoseAdministrationsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.visitId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.productId = const Value.absent(),
    this.medicineName = const Value.absent(),
    this.doseQuantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.route = const Value.absent(),
    this.clinicalNotes = const Value.absent(),
    this.veterinarianId = const Value.absent(),
    this.veterinarianName = const Value.absent(),
    this.administeredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseAdministrationsTableCompanion.insert({
    required String id,
    required String tenantId,
    required String visitId,
    required String caseId,
    required String patientId,
    this.productId = const Value.absent(),
    required String medicineName,
    required String doseQuantity,
    required String unit,
    required String route,
    this.clinicalNotes = const Value.absent(),
    required String veterinarianId,
    required String veterinarianName,
    required DateTime administeredAt,
    required DateTime createdAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        visitId = Value(visitId),
        caseId = Value(caseId),
        patientId = Value(patientId),
        medicineName = Value(medicineName),
        doseQuantity = Value(doseQuantity),
        unit = Value(unit),
        route = Value(route),
        veterinarianId = Value(veterinarianId),
        veterinarianName = Value(veterinarianName),
        administeredAt = Value(administeredAt),
        createdAt = Value(createdAt);
  static Insertable<DoseAdministrationData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? visitId,
    Expression<String>? caseId,
    Expression<String>? patientId,
    Expression<String>? productId,
    Expression<String>? medicineName,
    Expression<String>? doseQuantity,
    Expression<String>? unit,
    Expression<String>? route,
    Expression<String>? clinicalNotes,
    Expression<String>? veterinarianId,
    Expression<String>? veterinarianName,
    Expression<DateTime>? administeredAt,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (visitId != null) 'visit_id': visitId,
      if (caseId != null) 'case_id': caseId,
      if (patientId != null) 'patient_id': patientId,
      if (productId != null) 'product_id': productId,
      if (medicineName != null) 'medicine_name': medicineName,
      if (doseQuantity != null) 'dose_quantity': doseQuantity,
      if (unit != null) 'unit': unit,
      if (route != null) 'route': route,
      if (clinicalNotes != null) 'clinical_notes': clinicalNotes,
      if (veterinarianId != null) 'veterinarian_id': veterinarianId,
      if (veterinarianName != null) 'veterinarian_name': veterinarianName,
      if (administeredAt != null) 'administered_at': administeredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseAdministrationsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? visitId,
      Value<String>? caseId,
      Value<String>? patientId,
      Value<String?>? productId,
      Value<String>? medicineName,
      Value<String>? doseQuantity,
      Value<String>? unit,
      Value<String>? route,
      Value<String?>? clinicalNotes,
      Value<String>? veterinarianId,
      Value<String>? veterinarianName,
      Value<DateTime>? administeredAt,
      Value<DateTime>? createdAt,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return DoseAdministrationsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      visitId: visitId ?? this.visitId,
      caseId: caseId ?? this.caseId,
      patientId: patientId ?? this.patientId,
      productId: productId ?? this.productId,
      medicineName: medicineName ?? this.medicineName,
      doseQuantity: doseQuantity ?? this.doseQuantity,
      unit: unit ?? this.unit,
      route: route ?? this.route,
      clinicalNotes: clinicalNotes ?? this.clinicalNotes,
      veterinarianId: veterinarianId ?? this.veterinarianId,
      veterinarianName: veterinarianName ?? this.veterinarianName,
      administeredAt: administeredAt ?? this.administeredAt,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (visitId.present) {
      map['visit_id'] = Variable<String>(visitId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (medicineName.present) {
      map['medicine_name'] = Variable<String>(medicineName.value);
    }
    if (doseQuantity.present) {
      map['dose_quantity'] = Variable<String>(doseQuantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (clinicalNotes.present) {
      map['clinical_notes'] = Variable<String>(clinicalNotes.value);
    }
    if (veterinarianId.present) {
      map['veterinarian_id'] = Variable<String>(veterinarianId.value);
    }
    if (veterinarianName.present) {
      map['veterinarian_name'] = Variable<String>(veterinarianName.value);
    }
    if (administeredAt.present) {
      map['administered_at'] = Variable<DateTime>(administeredAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseAdministrationsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('visitId: $visitId, ')
          ..write('caseId: $caseId, ')
          ..write('patientId: $patientId, ')
          ..write('productId: $productId, ')
          ..write('medicineName: $medicineName, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('unit: $unit, ')
          ..write('route: $route, ')
          ..write('clinicalNotes: $clinicalNotes, ')
          ..write('veterinarianId: $veterinarianId, ')
          ..write('veterinarianName: $veterinarianName, ')
          ..write('administeredAt: $administeredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiagnosesTableTable extends DiagnosesTable
    with TableInfo<$DiagnosesTableTable, DiagnosisData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES patients (id)'));
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
      'case_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _diagnosisMeta =
      const VerificationMeta('diagnosis');
  @override
  late final GeneratedColumn<String> diagnosis = GeneratedColumn<String>(
      'diagnosis', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _diagnosedAtMeta =
      const VerificationMeta('diagnosedAt');
  @override
  late final GeneratedColumn<DateTime> diagnosedAt = GeneratedColumn<DateTime>(
      'diagnosed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        patientId,
        userId,
        caseId,
        diagnosis,
        description,
        status,
        notes,
        diagnosedAt,
        createdAt,
        updatedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnoses';
  @override
  VerificationContext validateIntegrity(Insertable<DiagnosisData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('case_id')) {
      context.handle(_caseIdMeta,
          caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta));
    }
    if (data.containsKey('diagnosis')) {
      context.handle(_diagnosisMeta,
          diagnosis.isAcceptableOrUnknown(data['diagnosis']!, _diagnosisMeta));
    } else if (isInserting) {
      context.missing(_diagnosisMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('diagnosed_at')) {
      context.handle(
          _diagnosedAtMeta,
          diagnosedAt.isAcceptableOrUnknown(
              data['diagnosed_at']!, _diagnosedAtMeta));
    } else if (isInserting) {
      context.missing(_diagnosedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiagnosisData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosisData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      caseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_id']),
      diagnosis: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}diagnosis'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      diagnosedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}diagnosed_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $DiagnosesTableTable createAlias(String alias) {
    return $DiagnosesTableTable(attachedDatabase, alias);
  }
}

class DiagnosisData extends DataClass implements Insertable<DiagnosisData> {
  /// Primary UUID identifier
  final String id;

  /// Foreign key linking diagnosis to animal patient
  final String patientId;

  /// Clinician who established diagnosis
  final String userId;

  /// Optional foreign key linking diagnosis to an encounter
  final String? caseId;

  /// Primary diagnostic term (e.g. "Canine Parvoviral Enteritis", "Feline Lower Urinary Tract Disease")
  final String diagnosis;

  /// Pathological details, staging, or etiology
  final String? description;

  /// Diagnostic status: active, resolved, rule_out, chronic
  final String status;

  /// Clinician notes regarding response to treatment
  final String? notes;

  /// Timestamp when diagnosis was confirmed
  final DateTime diagnosedAt;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;
  const DiagnosisData(
      {required this.id,
      required this.patientId,
      required this.userId,
      this.caseId,
      required this.diagnosis,
      this.description,
      required this.status,
      this.notes,
      required this.diagnosedAt,
      required this.createdAt,
      required this.updatedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || caseId != null) {
      map['case_id'] = Variable<String>(caseId);
    }
    map['diagnosis'] = Variable<String>(diagnosis);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['diagnosed_at'] = Variable<DateTime>(diagnosedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  DiagnosesTableCompanion toCompanion(bool nullToAbsent) {
    return DiagnosesTableCompanion(
      id: Value(id),
      patientId: Value(patientId),
      userId: Value(userId),
      caseId:
          caseId == null && nullToAbsent ? const Value.absent() : Value(caseId),
      diagnosis: Value(diagnosis),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      status: Value(status),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      diagnosedAt: Value(diagnosedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory DiagnosisData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosisData(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      userId: serializer.fromJson<String>(json['userId']),
      caseId: serializer.fromJson<String?>(json['caseId']),
      diagnosis: serializer.fromJson<String>(json['diagnosis']),
      description: serializer.fromJson<String?>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      diagnosedAt: serializer.fromJson<DateTime>(json['diagnosedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'userId': serializer.toJson<String>(userId),
      'caseId': serializer.toJson<String?>(caseId),
      'diagnosis': serializer.toJson<String>(diagnosis),
      'description': serializer.toJson<String?>(description),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'diagnosedAt': serializer.toJson<DateTime>(diagnosedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  DiagnosisData copyWith(
          {String? id,
          String? patientId,
          String? userId,
          Value<String?> caseId = const Value.absent(),
          String? diagnosis,
          Value<String?> description = const Value.absent(),
          String? status,
          Value<String?> notes = const Value.absent(),
          DateTime? diagnosedAt,
          DateTime? createdAt,
          DateTime? updatedAt,
          String? syncStatus}) =>
      DiagnosisData(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        userId: userId ?? this.userId,
        caseId: caseId.present ? caseId.value : this.caseId,
        diagnosis: diagnosis ?? this.diagnosis,
        description: description.present ? description.value : this.description,
        status: status ?? this.status,
        notes: notes.present ? notes.value : this.notes,
        diagnosedAt: diagnosedAt ?? this.diagnosedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  DiagnosisData copyWithCompanion(DiagnosesTableCompanion data) {
    return DiagnosisData(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      userId: data.userId.present ? data.userId.value : this.userId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      diagnosis: data.diagnosis.present ? data.diagnosis.value : this.diagnosis,
      description:
          data.description.present ? data.description.value : this.description,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      diagnosedAt:
          data.diagnosedAt.present ? data.diagnosedAt.value : this.diagnosedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosisData(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('userId: $userId, ')
          ..write('caseId: $caseId, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('diagnosedAt: $diagnosedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      patientId,
      userId,
      caseId,
      diagnosis,
      description,
      status,
      notes,
      diagnosedAt,
      createdAt,
      updatedAt,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosisData &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.userId == this.userId &&
          other.caseId == this.caseId &&
          other.diagnosis == this.diagnosis &&
          other.description == this.description &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.diagnosedAt == this.diagnosedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class DiagnosesTableCompanion extends UpdateCompanion<DiagnosisData> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> userId;
  final Value<String?> caseId;
  final Value<String> diagnosis;
  final Value<String?> description;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> diagnosedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const DiagnosesTableCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.userId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.diagnosedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosesTableCompanion.insert({
    required String id,
    required String patientId,
    required String userId,
    this.caseId = const Value.absent(),
    required String diagnosis,
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime diagnosedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        userId = Value(userId),
        diagnosis = Value(diagnosis),
        diagnosedAt = Value(diagnosedAt),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<DiagnosisData> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? userId,
    Expression<String>? caseId,
    Expression<String>? diagnosis,
    Expression<String>? description,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? diagnosedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (userId != null) 'user_id': userId,
      if (caseId != null) 'case_id': caseId,
      if (diagnosis != null) 'diagnosis': diagnosis,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (diagnosedAt != null) 'diagnosed_at': diagnosedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<String>? userId,
      Value<String?>? caseId,
      Value<String>? diagnosis,
      Value<String?>? description,
      Value<String>? status,
      Value<String?>? notes,
      Value<DateTime>? diagnosedAt,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return DiagnosesTableCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      userId: userId ?? this.userId,
      caseId: caseId ?? this.caseId,
      diagnosis: diagnosis ?? this.diagnosis,
      description: description ?? this.description,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      diagnosedAt: diagnosedAt ?? this.diagnosedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (diagnosis.present) {
      map['diagnosis'] = Variable<String>(diagnosis.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (diagnosedAt.present) {
      map['diagnosed_at'] = Variable<DateTime>(diagnosedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosesTableCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('userId: $userId, ')
          ..write('caseId: $caseId, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('diagnosedAt: $diagnosedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaUploadQueueTableTable extends MediaUploadQueueTable
    with TableInfo<$MediaUploadQueueTableTable, MediaUploadQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaUploadQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
      'case_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _visitIdMeta =
      const VerificationMeta('visitId');
  @override
  late final GeneratedColumn<String> visitId = GeneratedColumn<String>(
      'visit_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES visits (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES patients (id)'));
  static const VerificationMeta _localFilePathMeta =
      const VerificationMeta('localFilePath');
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
      'local_file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _remoteUrlMeta =
      const VerificationMeta('remoteUrl');
  @override
  late final GeneratedColumn<String> remoteUrl = GeneratedColumn<String>(
      'remote_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('image/webp'));
  static const VerificationMeta _fileSizeBytesMeta =
      const VerificationMeta('fileSizeBytes');
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
      'file_size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _checksumSha256Meta =
      const VerificationMeta('checksumSha256');
  @override
  late final GeneratedColumn<String> checksumSha256 = GeneratedColumn<String>(
      'checksum_sha256', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 64, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 191),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('clinical'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _errorMessageMeta =
      const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
      'error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _uploadedAtMeta =
      const VerificationMeta('uploadedAt');
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
      'uploaded_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        caseId,
        visitId,
        patientId,
        localFilePath,
        remoteUrl,
        mimeType,
        fileSizeBytes,
        checksumSha256,
        title,
        category,
        status,
        retryCount,
        errorMessage,
        createdAt,
        uploadedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_upload_queue';
  @override
  VerificationContext validateIntegrity(
      Insertable<MediaUploadQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('case_id')) {
      context.handle(_caseIdMeta,
          caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta));
    }
    if (data.containsKey('visit_id')) {
      context.handle(_visitIdMeta,
          visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta));
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
          _localFilePathMeta,
          localFilePath.isAcceptableOrUnknown(
              data['local_file_path']!, _localFilePathMeta));
    } else if (isInserting) {
      context.missing(_localFilePathMeta);
    }
    if (data.containsKey('remote_url')) {
      context.handle(_remoteUrlMeta,
          remoteUrl.isAcceptableOrUnknown(data['remote_url']!, _remoteUrlMeta));
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
          _fileSizeBytesMeta,
          fileSizeBytes.isAcceptableOrUnknown(
              data['file_size_bytes']!, _fileSizeBytesMeta));
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('checksum_sha256')) {
      context.handle(
          _checksumSha256Meta,
          checksumSha256.isAcceptableOrUnknown(
              data['checksum_sha256']!, _checksumSha256Meta));
    } else if (isInserting) {
      context.missing(_checksumSha256Meta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    }
    if (data.containsKey('error_message')) {
      context.handle(
          _errorMessageMeta,
          errorMessage.isAcceptableOrUnknown(
              data['error_message']!, _errorMessageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
          _uploadedAtMeta,
          uploadedAt.isAcceptableOrUnknown(
              data['uploaded_at']!, _uploadedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaUploadQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaUploadQueueData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      caseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}case_id']),
      visitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}visit_id']),
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id']),
      localFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}local_file_path'])!,
      remoteUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_url']),
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type'])!,
      fileSizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}file_size_bytes'])!,
      checksumSha256: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}checksum_sha256'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      errorMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_message']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      uploadedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}uploaded_at']),
    );
  }

  @override
  $MediaUploadQueueTableTable createAlias(String alias) {
    return $MediaUploadQueueTableTable(attachedDatabase, alias);
  }
}

class MediaUploadQueueData extends DataClass
    implements Insertable<MediaUploadQueueData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Optional association to clinical encounter
  final String? caseId;

  /// Optional association to specific visit
  final String? visitId;

  /// Optional association directly to patient record
  final String? patientId;

  /// Local cached device file path (WebP compressed artifact)
  final String localFilePath;

  /// Cloudflare R2 public / presigned URL once uploaded
  final String? remoteUrl;

  /// Media MIME type: image/webp, image/jpeg, application/pdf
  final String mimeType;

  /// Byte length for progress tracking and storage audits
  final int fileSizeBytes;

  /// SHA-256 cryptographic digest for payload integrity verification
  final String checksumSha256;

  /// Optional clinician description (e.g., "Right lateral abdominal radiograph")
  final String? title;

  /// Media category: clinical, identification_form
  final String category;

  /// Processing state: pending, uploading, completed, failed
  final String status;

  /// Number of retry attempts executed
  final int retryCount;

  /// Diagnostic error log from Cloudflare R2 or network failure
  final String? errorMessage;

  /// Queue entry timestamp
  final DateTime createdAt;

  /// Completion timestamp
  final DateTime? uploadedAt;
  const MediaUploadQueueData(
      {required this.id,
      required this.tenantId,
      this.caseId,
      this.visitId,
      this.patientId,
      required this.localFilePath,
      this.remoteUrl,
      required this.mimeType,
      required this.fileSizeBytes,
      required this.checksumSha256,
      this.title,
      required this.category,
      required this.status,
      required this.retryCount,
      this.errorMessage,
      required this.createdAt,
      this.uploadedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    if (!nullToAbsent || caseId != null) {
      map['case_id'] = Variable<String>(caseId);
    }
    if (!nullToAbsent || visitId != null) {
      map['visit_id'] = Variable<String>(visitId);
    }
    if (!nullToAbsent || patientId != null) {
      map['patient_id'] = Variable<String>(patientId);
    }
    map['local_file_path'] = Variable<String>(localFilePath);
    if (!nullToAbsent || remoteUrl != null) {
      map['remote_url'] = Variable<String>(remoteUrl);
    }
    map['mime_type'] = Variable<String>(mimeType);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    map['checksum_sha256'] = Variable<String>(checksumSha256);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['category'] = Variable<String>(category);
    map['status'] = Variable<String>(status);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || uploadedAt != null) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    }
    return map;
  }

  MediaUploadQueueTableCompanion toCompanion(bool nullToAbsent) {
    return MediaUploadQueueTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      caseId:
          caseId == null && nullToAbsent ? const Value.absent() : Value(caseId),
      visitId: visitId == null && nullToAbsent
          ? const Value.absent()
          : Value(visitId),
      patientId: patientId == null && nullToAbsent
          ? const Value.absent()
          : Value(patientId),
      localFilePath: Value(localFilePath),
      remoteUrl: remoteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUrl),
      mimeType: Value(mimeType),
      fileSizeBytes: Value(fileSizeBytes),
      checksumSha256: Value(checksumSha256),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      category: Value(category),
      status: Value(status),
      retryCount: Value(retryCount),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      createdAt: Value(createdAt),
      uploadedAt: uploadedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(uploadedAt),
    );
  }

  factory MediaUploadQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaUploadQueueData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      caseId: serializer.fromJson<String?>(json['caseId']),
      visitId: serializer.fromJson<String?>(json['visitId']),
      patientId: serializer.fromJson<String?>(json['patientId']),
      localFilePath: serializer.fromJson<String>(json['localFilePath']),
      remoteUrl: serializer.fromJson<String?>(json['remoteUrl']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      checksumSha256: serializer.fromJson<String>(json['checksumSha256']),
      title: serializer.fromJson<String?>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      status: serializer.fromJson<String>(json['status']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      uploadedAt: serializer.fromJson<DateTime?>(json['uploadedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'caseId': serializer.toJson<String?>(caseId),
      'visitId': serializer.toJson<String?>(visitId),
      'patientId': serializer.toJson<String?>(patientId),
      'localFilePath': serializer.toJson<String>(localFilePath),
      'remoteUrl': serializer.toJson<String?>(remoteUrl),
      'mimeType': serializer.toJson<String>(mimeType),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'checksumSha256': serializer.toJson<String>(checksumSha256),
      'title': serializer.toJson<String?>(title),
      'category': serializer.toJson<String>(category),
      'status': serializer.toJson<String>(status),
      'retryCount': serializer.toJson<int>(retryCount),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'uploadedAt': serializer.toJson<DateTime?>(uploadedAt),
    };
  }

  MediaUploadQueueData copyWith(
          {String? id,
          String? tenantId,
          Value<String?> caseId = const Value.absent(),
          Value<String?> visitId = const Value.absent(),
          Value<String?> patientId = const Value.absent(),
          String? localFilePath,
          Value<String?> remoteUrl = const Value.absent(),
          String? mimeType,
          int? fileSizeBytes,
          String? checksumSha256,
          Value<String?> title = const Value.absent(),
          String? category,
          String? status,
          int? retryCount,
          Value<String?> errorMessage = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> uploadedAt = const Value.absent()}) =>
      MediaUploadQueueData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        caseId: caseId.present ? caseId.value : this.caseId,
        visitId: visitId.present ? visitId.value : this.visitId,
        patientId: patientId.present ? patientId.value : this.patientId,
        localFilePath: localFilePath ?? this.localFilePath,
        remoteUrl: remoteUrl.present ? remoteUrl.value : this.remoteUrl,
        mimeType: mimeType ?? this.mimeType,
        fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
        checksumSha256: checksumSha256 ?? this.checksumSha256,
        title: title.present ? title.value : this.title,
        category: category ?? this.category,
        status: status ?? this.status,
        retryCount: retryCount ?? this.retryCount,
        errorMessage:
            errorMessage.present ? errorMessage.value : this.errorMessage,
        createdAt: createdAt ?? this.createdAt,
        uploadedAt: uploadedAt.present ? uploadedAt.value : this.uploadedAt,
      );
  MediaUploadQueueData copyWithCompanion(MediaUploadQueueTableCompanion data) {
    return MediaUploadQueueData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      remoteUrl: data.remoteUrl.present ? data.remoteUrl.value : this.remoteUrl,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      checksumSha256: data.checksumSha256.present
          ? data.checksumSha256.value
          : this.checksumSha256,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      status: data.status.present ? data.status.value : this.status,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      uploadedAt:
          data.uploadedAt.present ? data.uploadedAt.value : this.uploadedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaUploadQueueData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseId: $caseId, ')
          ..write('visitId: $visitId, ')
          ..write('patientId: $patientId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('checksumSha256: $checksumSha256, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('uploadedAt: $uploadedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      caseId,
      visitId,
      patientId,
      localFilePath,
      remoteUrl,
      mimeType,
      fileSizeBytes,
      checksumSha256,
      title,
      category,
      status,
      retryCount,
      errorMessage,
      createdAt,
      uploadedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaUploadQueueData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.caseId == this.caseId &&
          other.visitId == this.visitId &&
          other.patientId == this.patientId &&
          other.localFilePath == this.localFilePath &&
          other.remoteUrl == this.remoteUrl &&
          other.mimeType == this.mimeType &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.checksumSha256 == this.checksumSha256 &&
          other.title == this.title &&
          other.category == this.category &&
          other.status == this.status &&
          other.retryCount == this.retryCount &&
          other.errorMessage == this.errorMessage &&
          other.createdAt == this.createdAt &&
          other.uploadedAt == this.uploadedAt);
}

class MediaUploadQueueTableCompanion
    extends UpdateCompanion<MediaUploadQueueData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String?> caseId;
  final Value<String?> visitId;
  final Value<String?> patientId;
  final Value<String> localFilePath;
  final Value<String?> remoteUrl;
  final Value<String> mimeType;
  final Value<int> fileSizeBytes;
  final Value<String> checksumSha256;
  final Value<String?> title;
  final Value<String> category;
  final Value<String> status;
  final Value<int> retryCount;
  final Value<String?> errorMessage;
  final Value<DateTime> createdAt;
  final Value<DateTime?> uploadedAt;
  final Value<int> rowid;
  const MediaUploadQueueTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.visitId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.checksumSha256 = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaUploadQueueTableCompanion.insert({
    required String id,
    required String tenantId,
    this.caseId = const Value.absent(),
    this.visitId = const Value.absent(),
    this.patientId = const Value.absent(),
    required String localFilePath,
    this.remoteUrl = const Value.absent(),
    this.mimeType = const Value.absent(),
    required int fileSizeBytes,
    required String checksumSha256,
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    required DateTime createdAt,
    this.uploadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        localFilePath = Value(localFilePath),
        fileSizeBytes = Value(fileSizeBytes),
        checksumSha256 = Value(checksumSha256),
        createdAt = Value(createdAt);
  static Insertable<MediaUploadQueueData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? caseId,
    Expression<String>? visitId,
    Expression<String>? patientId,
    Expression<String>? localFilePath,
    Expression<String>? remoteUrl,
    Expression<String>? mimeType,
    Expression<int>? fileSizeBytes,
    Expression<String>? checksumSha256,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? status,
    Expression<int>? retryCount,
    Expression<String>? errorMessage,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? uploadedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (caseId != null) 'case_id': caseId,
      if (visitId != null) 'visit_id': visitId,
      if (patientId != null) 'patient_id': patientId,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (remoteUrl != null) 'remote_url': remoteUrl,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (checksumSha256 != null) 'checksum_sha256': checksumSha256,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (status != null) 'status': status,
      if (retryCount != null) 'retry_count': retryCount,
      if (errorMessage != null) 'error_message': errorMessage,
      if (createdAt != null) 'created_at': createdAt,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaUploadQueueTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String?>? caseId,
      Value<String?>? visitId,
      Value<String?>? patientId,
      Value<String>? localFilePath,
      Value<String?>? remoteUrl,
      Value<String>? mimeType,
      Value<int>? fileSizeBytes,
      Value<String>? checksumSha256,
      Value<String?>? title,
      Value<String>? category,
      Value<String>? status,
      Value<int>? retryCount,
      Value<String?>? errorMessage,
      Value<DateTime>? createdAt,
      Value<DateTime?>? uploadedAt,
      Value<int>? rowid}) {
    return MediaUploadQueueTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      caseId: caseId ?? this.caseId,
      visitId: visitId ?? this.visitId,
      patientId: patientId ?? this.patientId,
      localFilePath: localFilePath ?? this.localFilePath,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      mimeType: mimeType ?? this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      checksumSha256: checksumSha256 ?? this.checksumSha256,
      title: title ?? this.title,
      category: category ?? this.category,
      status: status ?? this.status,
      retryCount: retryCount ?? this.retryCount,
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (visitId.present) {
      map['visit_id'] = Variable<String>(visitId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (remoteUrl.present) {
      map['remote_url'] = Variable<String>(remoteUrl.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (checksumSha256.present) {
      map['checksum_sha256'] = Variable<String>(checksumSha256.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaUploadQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('caseId: $caseId, ')
          ..write('visitId: $visitId, ')
          ..write('patientId: $patientId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('checksumSha256: $checksumSha256, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTableTable extends SyncQueueTable
    with TableInfo<$SyncQueueTableTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 16),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientTimestampMeta =
      const VerificationMeta('clientTimestamp');
  @override
  late final GeneratedColumn<DateTime> clientTimestamp =
      GeneratedColumn<DateTime>('client_timestamp', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 16, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        entityType,
        entityId,
        action,
        payload,
        clientTimestamp,
        idempotencyKey,
        status,
        attempts,
        lastError,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('client_timestamp')) {
      context.handle(
          _clientTimestampMeta,
          clientTimestamp.isAcceptableOrUnknown(
              data['client_timestamp']!, _clientTimestampMeta));
    } else if (isInserting) {
      context.missing(_clientTimestampMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      clientTimestamp: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}client_timestamp'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SyncQueueTableTable createAlias(String alias) {
    return $SyncQueueTableTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  /// Primary UUID identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Domain entity type: client, patient, case, progress_note, diagnosis
  final String entityType;

  /// Entity UUID
  final String entityId;

  /// Mutation verb: create, update, delete
  final String action;

  /// Full JSON snapshot payload sent to backend sync endpoint
  final String payload;

  /// Offline client local timestamp of mutation
  final DateTime clientTimestamp;

  /// Unique UUIDv7 idempotency key preventing duplicate server execution
  final String idempotencyKey;

  /// Queue status: pending, in_flight, failed, synced
  final String status;

  /// Cumulative transmission attempts
  final int attempts;

  /// Detailed error string or HTTP response upon sync failure
  final String? lastError;

  /// Creation timestamp
  final DateTime createdAt;
  const SyncQueueData(
      {required this.id,
      required this.tenantId,
      required this.entityType,
      required this.entityId,
      required this.action,
      required this.payload,
      required this.clientTimestamp,
      required this.idempotencyKey,
      required this.status,
      required this.attempts,
      this.lastError,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    map['payload'] = Variable<String>(payload);
    map['client_timestamp'] = Variable<DateTime>(clientTimestamp);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueTableCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      payload: Value(payload),
      clientTimestamp: Value(clientTimestamp),
      idempotencyKey: Value(idempotencyKey),
      status: Value(status),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      payload: serializer.fromJson<String>(json['payload']),
      clientTimestamp: serializer.fromJson<DateTime>(json['clientTimestamp']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'payload': serializer.toJson<String>(payload),
      'clientTimestamp': serializer.toJson<DateTime>(clientTimestamp),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueData copyWith(
          {String? id,
          String? tenantId,
          String? entityType,
          String? entityId,
          String? action,
          String? payload,
          DateTime? clientTimestamp,
          String? idempotencyKey,
          String? status,
          int? attempts,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt}) =>
      SyncQueueData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        action: action ?? this.action,
        payload: payload ?? this.payload,
        clientTimestamp: clientTimestamp ?? this.clientTimestamp,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        status: status ?? this.status,
        attempts: attempts ?? this.attempts,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
      );
  SyncQueueData copyWithCompanion(SyncQueueTableCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      payload: data.payload.present ? data.payload.value : this.payload,
      clientTimestamp: data.clientTimestamp.present
          ? data.clientTimestamp.value
          : this.clientTimestamp,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('payload: $payload, ')
          ..write('clientTimestamp: $clientTimestamp, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      entityType,
      entityId,
      action,
      payload,
      clientTimestamp,
      idempotencyKey,
      status,
      attempts,
      lastError,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.payload == this.payload &&
          other.clientTimestamp == this.clientTimestamp &&
          other.idempotencyKey == this.idempotencyKey &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncQueueTableCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String> payload;
  final Value<DateTime> clientTimestamp;
  final Value<String> idempotencyKey;
  final Value<String> status;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SyncQueueTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.payload = const Value.absent(),
    this.clientTimestamp = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQueueTableCompanion.insert({
    required String id,
    required String tenantId,
    required String entityType,
    required String entityId,
    required String action,
    required String payload,
    required DateTime clientTimestamp,
    required String idempotencyKey,
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        entityType = Value(entityType),
        entityId = Value(entityId),
        action = Value(action),
        payload = Value(payload),
        clientTimestamp = Value(clientTimestamp),
        idempotencyKey = Value(idempotencyKey),
        createdAt = Value(createdAt);
  static Insertable<SyncQueueData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? payload,
    Expression<DateTime>? clientTimestamp,
    Expression<String>? idempotencyKey,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (payload != null) 'payload': payload,
      if (clientTimestamp != null) 'client_timestamp': clientTimestamp,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQueueTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? action,
      Value<String>? payload,
      Value<DateTime>? clientTimestamp,
      Value<String>? idempotencyKey,
      Value<String>? status,
      Value<int>? attempts,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return SyncQueueTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      payload: payload ?? this.payload,
      clientTimestamp: clientTimestamp ?? this.clientTimestamp,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (clientTimestamp.present) {
      map['client_timestamp'] = Variable<DateTime>(clientTimestamp.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('payload: $payload, ')
          ..write('clientTimestamp: $clientTimestamp, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryProductsTableTable extends InventoryProductsTable
    with TableInfo<$InventoryProductsTableTable, InventoryProductData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryProductsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _skuMeta = const VerificationMeta('sku');
  @override
  late final GeneratedColumn<String> sku = GeneratedColumn<String>(
      'sku', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _baseUnitMeta =
      const VerificationMeta('baseUnit');
  @override
  late final GeneratedColumn<String> baseUnit = GeneratedColumn<String>(
      'base_unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ml'));
  static const VerificationMeta _isControlledMeta =
      const VerificationMeta('isControlled');
  @override
  late final GeneratedColumn<bool> isControlled = GeneratedColumn<bool>(
      'is_controlled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_controlled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _controlledScheduleMeta =
      const VerificationMeta('controlledSchedule');
  @override
  late final GeneratedColumn<String> controlledSchedule =
      GeneratedColumn<String>('controlled_schedule', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> minThreshold =
      GeneratedColumn<String>('min_threshold', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('0'))
          .withConverter<Decimal>(
              $InventoryProductsTableTable.$converterminThreshold);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> currentStockQty =
      GeneratedColumn<String>('current_stock_qty', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('0'))
          .withConverter<Decimal>(
              $InventoryProductsTableTable.$convertercurrentStockQty);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        sku,
        name,
        description,
        baseUnit,
        isControlled,
        controlledSchedule,
        minThreshold,
        currentStockQty,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_products';
  @override
  VerificationContext validateIntegrity(
      Insertable<InventoryProductData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('sku')) {
      context.handle(
          _skuMeta, sku.isAcceptableOrUnknown(data['sku']!, _skuMeta));
    } else if (isInserting) {
      context.missing(_skuMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('base_unit')) {
      context.handle(_baseUnitMeta,
          baseUnit.isAcceptableOrUnknown(data['base_unit']!, _baseUnitMeta));
    }
    if (data.containsKey('is_controlled')) {
      context.handle(
          _isControlledMeta,
          isControlled.isAcceptableOrUnknown(
              data['is_controlled']!, _isControlledMeta));
    }
    if (data.containsKey('controlled_schedule')) {
      context.handle(
          _controlledScheduleMeta,
          controlledSchedule.isAcceptableOrUnknown(
              data['controlled_schedule']!, _controlledScheduleMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryProductData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryProductData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      sku: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sku'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      baseUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}base_unit'])!,
      isControlled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_controlled'])!,
      controlledSchedule: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}controlled_schedule']),
      minThreshold: $InventoryProductsTableTable.$converterminThreshold.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}min_threshold'])!),
      currentStockQty: $InventoryProductsTableTable.$convertercurrentStockQty
          .fromSql(attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}current_stock_qty'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $InventoryProductsTableTable createAlias(String alias) {
    return $InventoryProductsTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterminThreshold =
      const DecimalConverter();
  static TypeConverter<Decimal, String> $convertercurrentStockQty =
      const DecimalConverter();
}

class InventoryProductData extends DataClass
    implements Insertable<InventoryProductData> {
  /// Primary UUID v7 identifier
  final String id;

  /// Multi-tenant clinical practice isolation key
  final String tenantId;

  /// Stock Keeping Unit or internal item barcode identifier
  final String sku;

  /// Commercial trade name or generic pharmaceutical designation
  final String name;

  /// Formulation details, active concentrations, or indications
  final String? description;

  /// Base measurement unit for inventory calculation: ml, mg, tablet, bolus, vial
  final String baseUnit;

  /// Flag indicating whether the drug is subject to controlled substance protocols
  final bool isControlled;

  /// DEA/National Controlled Substance Schedule (e.g., 'schedule_ii', 'schedule_iii', 'schedule_iv', 'schedule_v')
  final String? controlledSchedule;

  /// Safety restock threshold in base units
  final Decimal minThreshold;

  /// Aggregated cached stock on hand in base units
  final Decimal currentStockQty;

  /// Record creation timestamp
  final DateTime createdAt;

  /// Record modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const InventoryProductData(
      {required this.id,
      required this.tenantId,
      required this.sku,
      required this.name,
      this.description,
      required this.baseUnit,
      required this.isControlled,
      this.controlledSchedule,
      required this.minThreshold,
      required this.currentStockQty,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['sku'] = Variable<String>(sku);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['base_unit'] = Variable<String>(baseUnit);
    map['is_controlled'] = Variable<bool>(isControlled);
    if (!nullToAbsent || controlledSchedule != null) {
      map['controlled_schedule'] = Variable<String>(controlledSchedule);
    }
    {
      map['min_threshold'] = Variable<String>($InventoryProductsTableTable
          .$converterminThreshold
          .toSql(minThreshold));
    }
    {
      map['current_stock_qty'] = Variable<String>($InventoryProductsTableTable
          .$convertercurrentStockQty
          .toSql(currentStockQty));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  InventoryProductsTableCompanion toCompanion(bool nullToAbsent) {
    return InventoryProductsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      sku: Value(sku),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      baseUnit: Value(baseUnit),
      isControlled: Value(isControlled),
      controlledSchedule: controlledSchedule == null && nullToAbsent
          ? const Value.absent()
          : Value(controlledSchedule),
      minThreshold: Value(minThreshold),
      currentStockQty: Value(currentStockQty),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory InventoryProductData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryProductData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      sku: serializer.fromJson<String>(json['sku']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      baseUnit: serializer.fromJson<String>(json['baseUnit']),
      isControlled: serializer.fromJson<bool>(json['isControlled']),
      controlledSchedule:
          serializer.fromJson<String?>(json['controlledSchedule']),
      minThreshold: serializer.fromJson<Decimal>(json['minThreshold']),
      currentStockQty: serializer.fromJson<Decimal>(json['currentStockQty']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'sku': serializer.toJson<String>(sku),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'baseUnit': serializer.toJson<String>(baseUnit),
      'isControlled': serializer.toJson<bool>(isControlled),
      'controlledSchedule': serializer.toJson<String?>(controlledSchedule),
      'minThreshold': serializer.toJson<Decimal>(minThreshold),
      'currentStockQty': serializer.toJson<Decimal>(currentStockQty),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  InventoryProductData copyWith(
          {String? id,
          String? tenantId,
          String? sku,
          String? name,
          Value<String?> description = const Value.absent(),
          String? baseUnit,
          bool? isControlled,
          Value<String?> controlledSchedule = const Value.absent(),
          Decimal? minThreshold,
          Decimal? currentStockQty,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      InventoryProductData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        sku: sku ?? this.sku,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        baseUnit: baseUnit ?? this.baseUnit,
        isControlled: isControlled ?? this.isControlled,
        controlledSchedule: controlledSchedule.present
            ? controlledSchedule.value
            : this.controlledSchedule,
        minThreshold: minThreshold ?? this.minThreshold,
        currentStockQty: currentStockQty ?? this.currentStockQty,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  InventoryProductData copyWithCompanion(InventoryProductsTableCompanion data) {
    return InventoryProductData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      sku: data.sku.present ? data.sku.value : this.sku,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      baseUnit: data.baseUnit.present ? data.baseUnit.value : this.baseUnit,
      isControlled: data.isControlled.present
          ? data.isControlled.value
          : this.isControlled,
      controlledSchedule: data.controlledSchedule.present
          ? data.controlledSchedule.value
          : this.controlledSchedule,
      minThreshold: data.minThreshold.present
          ? data.minThreshold.value
          : this.minThreshold,
      currentStockQty: data.currentStockQty.present
          ? data.currentStockQty.value
          : this.currentStockQty,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryProductData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('baseUnit: $baseUnit, ')
          ..write('isControlled: $isControlled, ')
          ..write('controlledSchedule: $controlledSchedule, ')
          ..write('minThreshold: $minThreshold, ')
          ..write('currentStockQty: $currentStockQty, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      sku,
      name,
      description,
      baseUnit,
      isControlled,
      controlledSchedule,
      minThreshold,
      currentStockQty,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryProductData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.sku == this.sku &&
          other.name == this.name &&
          other.description == this.description &&
          other.baseUnit == this.baseUnit &&
          other.isControlled == this.isControlled &&
          other.controlledSchedule == this.controlledSchedule &&
          other.minThreshold == this.minThreshold &&
          other.currentStockQty == this.currentStockQty &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class InventoryProductsTableCompanion
    extends UpdateCompanion<InventoryProductData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> sku;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> baseUnit;
  final Value<bool> isControlled;
  final Value<String?> controlledSchedule;
  final Value<Decimal> minThreshold;
  final Value<Decimal> currentStockQty;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const InventoryProductsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.sku = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.baseUnit = const Value.absent(),
    this.isControlled = const Value.absent(),
    this.controlledSchedule = const Value.absent(),
    this.minThreshold = const Value.absent(),
    this.currentStockQty = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryProductsTableCompanion.insert({
    required String id,
    required String tenantId,
    required String sku,
    required String name,
    this.description = const Value.absent(),
    this.baseUnit = const Value.absent(),
    this.isControlled = const Value.absent(),
    this.controlledSchedule = const Value.absent(),
    this.minThreshold = const Value.absent(),
    this.currentStockQty = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        sku = Value(sku),
        name = Value(name),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<InventoryProductData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? sku,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? baseUnit,
    Expression<bool>? isControlled,
    Expression<String>? controlledSchedule,
    Expression<String>? minThreshold,
    Expression<String>? currentStockQty,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (sku != null) 'sku': sku,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (baseUnit != null) 'base_unit': baseUnit,
      if (isControlled != null) 'is_controlled': isControlled,
      if (controlledSchedule != null) 'controlled_schedule': controlledSchedule,
      if (minThreshold != null) 'min_threshold': minThreshold,
      if (currentStockQty != null) 'current_stock_qty': currentStockQty,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryProductsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? sku,
      Value<String>? name,
      Value<String?>? description,
      Value<String>? baseUnit,
      Value<bool>? isControlled,
      Value<String?>? controlledSchedule,
      Value<Decimal>? minThreshold,
      Value<Decimal>? currentStockQty,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return InventoryProductsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      description: description ?? this.description,
      baseUnit: baseUnit ?? this.baseUnit,
      isControlled: isControlled ?? this.isControlled,
      controlledSchedule: controlledSchedule ?? this.controlledSchedule,
      minThreshold: minThreshold ?? this.minThreshold,
      currentStockQty: currentStockQty ?? this.currentStockQty,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (sku.present) {
      map['sku'] = Variable<String>(sku.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (baseUnit.present) {
      map['base_unit'] = Variable<String>(baseUnit.value);
    }
    if (isControlled.present) {
      map['is_controlled'] = Variable<bool>(isControlled.value);
    }
    if (controlledSchedule.present) {
      map['controlled_schedule'] = Variable<String>(controlledSchedule.value);
    }
    if (minThreshold.present) {
      map['min_threshold'] = Variable<String>($InventoryProductsTableTable
          .$converterminThreshold
          .toSql(minThreshold.value));
    }
    if (currentStockQty.present) {
      map['current_stock_qty'] = Variable<String>($InventoryProductsTableTable
          .$convertercurrentStockQty
          .toSql(currentStockQty.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryProductsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('baseUnit: $baseUnit, ')
          ..write('isControlled: $isControlled, ')
          ..write('controlledSchedule: $controlledSchedule, ')
          ..write('minThreshold: $minThreshold, ')
          ..write('currentStockQty: $currentStockQty, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryBatchesTableTable extends InventoryBatchesTable
    with TableInfo<$InventoryBatchesTableTable, InventoryBatchData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryBatchesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_products (id)'));
  static const VerificationMeta _lotNumberMeta =
      const VerificationMeta('lotNumber');
  @override
  late final GeneratedColumn<String> lotNumber = GeneratedColumn<String>(
      'lot_number', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> unitCost =
      GeneratedColumn<String>('unit_cost', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('0'))
          .withConverter<Decimal>(
              $InventoryBatchesTableTable.$converterunitCost);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> initialBaseQty =
      GeneratedColumn<String>('initial_base_qty', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryBatchesTableTable.$converterinitialBaseQty);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String>
      remainingBaseQty = GeneratedColumn<String>(
              'remaining_base_qty', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryBatchesTableTable.$converterremainingBaseQty);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        productId,
        lotNumber,
        expiresAt,
        unitCost,
        initialBaseQty,
        remainingBaseQty,
        status,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_batches';
  @override
  VerificationContext validateIntegrity(Insertable<InventoryBatchData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('lot_number')) {
      context.handle(_lotNumberMeta,
          lotNumber.isAcceptableOrUnknown(data['lot_number']!, _lotNumberMeta));
    } else if (isInserting) {
      context.missing(_lotNumberMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryBatchData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryBatchData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id'])!,
      lotNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lot_number'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
      unitCost: $InventoryBatchesTableTable.$converterunitCost.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.string, data['${effectivePrefix}unit_cost'])!),
      initialBaseQty: $InventoryBatchesTableTable.$converterinitialBaseQty
          .fromSql(attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}initial_base_qty'])!),
      remainingBaseQty: $InventoryBatchesTableTable.$converterremainingBaseQty
          .fromSql(attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}remaining_base_qty'])!),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $InventoryBatchesTableTable createAlias(String alias) {
    return $InventoryBatchesTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterunitCost =
      const DecimalConverter();
  static TypeConverter<Decimal, String> $converterinitialBaseQty =
      const DecimalConverter();
  static TypeConverter<Decimal, String> $converterremainingBaseQty =
      const DecimalConverter();
}

class InventoryBatchData extends DataClass
    implements Insertable<InventoryBatchData> {
  /// Primary UUID v7 identifier
  final String id;

  /// Multi-tenant clinical practice isolation key
  final String tenantId;

  /// Foreign key linking batch to parent product catalog item
  final String productId;

  /// Manufacturer lot or batch code
  final String lotNumber;

  /// Batch expiration date (fundamental for FEFO ordering)
  final DateTime expiresAt;

  /// Purchase unit cost per base unit (high precision)
  final Decimal unitCost;

  /// Total initial base quantity received in this batch
  final Decimal initialBaseQty;

  /// Remaining available base quantity remaining in this batch
  final Decimal remainingBaseQty;

  /// Batch status: active, quarantined, recalled, expired, depleted
  final String status;

  /// Record creation timestamp
  final DateTime createdAt;

  /// Record modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const InventoryBatchData(
      {required this.id,
      required this.tenantId,
      required this.productId,
      required this.lotNumber,
      required this.expiresAt,
      required this.unitCost,
      required this.initialBaseQty,
      required this.remainingBaseQty,
      required this.status,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['product_id'] = Variable<String>(productId);
    map['lot_number'] = Variable<String>(lotNumber);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    {
      map['unit_cost'] = Variable<String>(
          $InventoryBatchesTableTable.$converterunitCost.toSql(unitCost));
    }
    {
      map['initial_base_qty'] = Variable<String>($InventoryBatchesTableTable
          .$converterinitialBaseQty
          .toSql(initialBaseQty));
    }
    {
      map['remaining_base_qty'] = Variable<String>($InventoryBatchesTableTable
          .$converterremainingBaseQty
          .toSql(remainingBaseQty));
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  InventoryBatchesTableCompanion toCompanion(bool nullToAbsent) {
    return InventoryBatchesTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      productId: Value(productId),
      lotNumber: Value(lotNumber),
      expiresAt: Value(expiresAt),
      unitCost: Value(unitCost),
      initialBaseQty: Value(initialBaseQty),
      remainingBaseQty: Value(remainingBaseQty),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory InventoryBatchData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryBatchData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      productId: serializer.fromJson<String>(json['productId']),
      lotNumber: serializer.fromJson<String>(json['lotNumber']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      unitCost: serializer.fromJson<Decimal>(json['unitCost']),
      initialBaseQty: serializer.fromJson<Decimal>(json['initialBaseQty']),
      remainingBaseQty: serializer.fromJson<Decimal>(json['remainingBaseQty']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'productId': serializer.toJson<String>(productId),
      'lotNumber': serializer.toJson<String>(lotNumber),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'unitCost': serializer.toJson<Decimal>(unitCost),
      'initialBaseQty': serializer.toJson<Decimal>(initialBaseQty),
      'remainingBaseQty': serializer.toJson<Decimal>(remainingBaseQty),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  InventoryBatchData copyWith(
          {String? id,
          String? tenantId,
          String? productId,
          String? lotNumber,
          DateTime? expiresAt,
          Decimal? unitCost,
          Decimal? initialBaseQty,
          Decimal? remainingBaseQty,
          String? status,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      InventoryBatchData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        productId: productId ?? this.productId,
        lotNumber: lotNumber ?? this.lotNumber,
        expiresAt: expiresAt ?? this.expiresAt,
        unitCost: unitCost ?? this.unitCost,
        initialBaseQty: initialBaseQty ?? this.initialBaseQty,
        remainingBaseQty: remainingBaseQty ?? this.remainingBaseQty,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  InventoryBatchData copyWithCompanion(InventoryBatchesTableCompanion data) {
    return InventoryBatchData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      productId: data.productId.present ? data.productId.value : this.productId,
      lotNumber: data.lotNumber.present ? data.lotNumber.value : this.lotNumber,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      unitCost: data.unitCost.present ? data.unitCost.value : this.unitCost,
      initialBaseQty: data.initialBaseQty.present
          ? data.initialBaseQty.value
          : this.initialBaseQty,
      remainingBaseQty: data.remainingBaseQty.present
          ? data.remainingBaseQty.value
          : this.remainingBaseQty,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryBatchData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('productId: $productId, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('unitCost: $unitCost, ')
          ..write('initialBaseQty: $initialBaseQty, ')
          ..write('remainingBaseQty: $remainingBaseQty, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      productId,
      lotNumber,
      expiresAt,
      unitCost,
      initialBaseQty,
      remainingBaseQty,
      status,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryBatchData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.productId == this.productId &&
          other.lotNumber == this.lotNumber &&
          other.expiresAt == this.expiresAt &&
          other.unitCost == this.unitCost &&
          other.initialBaseQty == this.initialBaseQty &&
          other.remainingBaseQty == this.remainingBaseQty &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class InventoryBatchesTableCompanion
    extends UpdateCompanion<InventoryBatchData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> productId;
  final Value<String> lotNumber;
  final Value<DateTime> expiresAt;
  final Value<Decimal> unitCost;
  final Value<Decimal> initialBaseQty;
  final Value<Decimal> remainingBaseQty;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const InventoryBatchesTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.productId = const Value.absent(),
    this.lotNumber = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.unitCost = const Value.absent(),
    this.initialBaseQty = const Value.absent(),
    this.remainingBaseQty = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryBatchesTableCompanion.insert({
    required String id,
    required String tenantId,
    required String productId,
    required String lotNumber,
    required DateTime expiresAt,
    this.unitCost = const Value.absent(),
    required Decimal initialBaseQty,
    required Decimal remainingBaseQty,
    this.status = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        productId = Value(productId),
        lotNumber = Value(lotNumber),
        expiresAt = Value(expiresAt),
        initialBaseQty = Value(initialBaseQty),
        remainingBaseQty = Value(remainingBaseQty),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<InventoryBatchData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? productId,
    Expression<String>? lotNumber,
    Expression<DateTime>? expiresAt,
    Expression<String>? unitCost,
    Expression<String>? initialBaseQty,
    Expression<String>? remainingBaseQty,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (productId != null) 'product_id': productId,
      if (lotNumber != null) 'lot_number': lotNumber,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (unitCost != null) 'unit_cost': unitCost,
      if (initialBaseQty != null) 'initial_base_qty': initialBaseQty,
      if (remainingBaseQty != null) 'remaining_base_qty': remainingBaseQty,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryBatchesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? productId,
      Value<String>? lotNumber,
      Value<DateTime>? expiresAt,
      Value<Decimal>? unitCost,
      Value<Decimal>? initialBaseQty,
      Value<Decimal>? remainingBaseQty,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return InventoryBatchesTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      productId: productId ?? this.productId,
      lotNumber: lotNumber ?? this.lotNumber,
      expiresAt: expiresAt ?? this.expiresAt,
      unitCost: unitCost ?? this.unitCost,
      initialBaseQty: initialBaseQty ?? this.initialBaseQty,
      remainingBaseQty: remainingBaseQty ?? this.remainingBaseQty,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (lotNumber.present) {
      map['lot_number'] = Variable<String>(lotNumber.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (unitCost.present) {
      map['unit_cost'] = Variable<String>(
          $InventoryBatchesTableTable.$converterunitCost.toSql(unitCost.value));
    }
    if (initialBaseQty.present) {
      map['initial_base_qty'] = Variable<String>($InventoryBatchesTableTable
          .$converterinitialBaseQty
          .toSql(initialBaseQty.value));
    }
    if (remainingBaseQty.present) {
      map['remaining_base_qty'] = Variable<String>($InventoryBatchesTableTable
          .$converterremainingBaseQty
          .toSql(remainingBaseQty.value));
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryBatchesTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('productId: $productId, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('unitCost: $unitCost, ')
          ..write('initialBaseQty: $initialBaseQty, ')
          ..write('remainingBaseQty: $remainingBaseQty, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryContainersTableTable extends InventoryContainersTable
    with TableInfo<$InventoryContainersTableTable, InventoryContainerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryContainersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _batchIdMeta =
      const VerificationMeta('batchId');
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
      'batch_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_batches (id)'));
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_products (id)'));
  static const VerificationMeta _barcodeMeta =
      const VerificationMeta('barcode');
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
      'barcode', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 128),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> initialVolume =
      GeneratedColumn<String>('initial_volume', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryContainersTableTable.$converterinitialVolume);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String>
      remainingBalance = GeneratedColumn<String>(
              'remaining_balance', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryContainersTableTable.$converterremainingBalance);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('sealed'));
  static const VerificationMeta _openedAtMeta =
      const VerificationMeta('openedAt');
  @override
  late final GeneratedColumn<DateTime> openedAt = GeneratedColumn<DateTime>(
      'opened_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _openedByUserIdMeta =
      const VerificationMeta('openedByUserId');
  @override
  late final GeneratedColumn<String> openedByUserId = GeneratedColumn<String>(
      'opened_by_user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        batchId,
        productId,
        barcode,
        initialVolume,
        remainingBalance,
        status,
        openedAt,
        openedByUserId,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_containers';
  @override
  VerificationContext validateIntegrity(
      Insertable<InventoryContainerData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(_batchIdMeta,
          batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta));
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('barcode')) {
      context.handle(_barcodeMeta,
          barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta));
    } else if (isInserting) {
      context.missing(_barcodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('opened_at')) {
      context.handle(_openedAtMeta,
          openedAt.isAcceptableOrUnknown(data['opened_at']!, _openedAtMeta));
    }
    if (data.containsKey('opened_by_user_id')) {
      context.handle(
          _openedByUserIdMeta,
          openedByUserId.isAcceptableOrUnknown(
              data['opened_by_user_id']!, _openedByUserIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryContainerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryContainerData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      batchId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}batch_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id'])!,
      barcode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode'])!,
      initialVolume: $InventoryContainersTableTable.$converterinitialVolume
          .fromSql(attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}initial_volume'])!),
      remainingBalance: $InventoryContainersTableTable
          .$converterremainingBalance
          .fromSql(attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}remaining_balance'])!),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      openedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}opened_at']),
      openedByUserId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}opened_by_user_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $InventoryContainersTableTable createAlias(String alias) {
    return $InventoryContainersTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterinitialVolume =
      const DecimalConverter();
  static TypeConverter<Decimal, String> $converterremainingBalance =
      const DecimalConverter();
}

class InventoryContainerData extends DataClass
    implements Insertable<InventoryContainerData> {
  /// Primary UUID v7 identifier
  final String id;

  /// Multi-tenant clinical practice isolation key
  final String tenantId;

  /// Foreign key linking physical container to its manufacturer batch
  final String batchId;

  /// Foreign key linking physical container to product catalog item
  final String productId;

  /// Unique serialized barcode on the physical bottle/vial
  final String barcode;

  /// Total physical capacity or initial volume of this container
  final Decimal initialVolume;

  /// Current remaining volume or count inside this physical container
  final Decimal remainingBalance;

  /// Physical containment state: sealed, open, depleted
  final String status;

  /// Timestamp when container seal was pierced / opened
  final DateTime? openedAt;

  /// Attending veterinarian or technician who first unsealed the container
  final String? openedByUserId;

  /// Record creation timestamp
  final DateTime createdAt;

  /// Record modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const InventoryContainerData(
      {required this.id,
      required this.tenantId,
      required this.batchId,
      required this.productId,
      required this.barcode,
      required this.initialVolume,
      required this.remainingBalance,
      required this.status,
      this.openedAt,
      this.openedByUserId,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['batch_id'] = Variable<String>(batchId);
    map['product_id'] = Variable<String>(productId);
    map['barcode'] = Variable<String>(barcode);
    {
      map['initial_volume'] = Variable<String>($InventoryContainersTableTable
          .$converterinitialVolume
          .toSql(initialVolume));
    }
    {
      map['remaining_balance'] = Variable<String>($InventoryContainersTableTable
          .$converterremainingBalance
          .toSql(remainingBalance));
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || openedAt != null) {
      map['opened_at'] = Variable<DateTime>(openedAt);
    }
    if (!nullToAbsent || openedByUserId != null) {
      map['opened_by_user_id'] = Variable<String>(openedByUserId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  InventoryContainersTableCompanion toCompanion(bool nullToAbsent) {
    return InventoryContainersTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      batchId: Value(batchId),
      productId: Value(productId),
      barcode: Value(barcode),
      initialVolume: Value(initialVolume),
      remainingBalance: Value(remainingBalance),
      status: Value(status),
      openedAt: openedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(openedAt),
      openedByUserId: openedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(openedByUserId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory InventoryContainerData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryContainerData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      batchId: serializer.fromJson<String>(json['batchId']),
      productId: serializer.fromJson<String>(json['productId']),
      barcode: serializer.fromJson<String>(json['barcode']),
      initialVolume: serializer.fromJson<Decimal>(json['initialVolume']),
      remainingBalance: serializer.fromJson<Decimal>(json['remainingBalance']),
      status: serializer.fromJson<String>(json['status']),
      openedAt: serializer.fromJson<DateTime?>(json['openedAt']),
      openedByUserId: serializer.fromJson<String?>(json['openedByUserId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'batchId': serializer.toJson<String>(batchId),
      'productId': serializer.toJson<String>(productId),
      'barcode': serializer.toJson<String>(barcode),
      'initialVolume': serializer.toJson<Decimal>(initialVolume),
      'remainingBalance': serializer.toJson<Decimal>(remainingBalance),
      'status': serializer.toJson<String>(status),
      'openedAt': serializer.toJson<DateTime?>(openedAt),
      'openedByUserId': serializer.toJson<String?>(openedByUserId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  InventoryContainerData copyWith(
          {String? id,
          String? tenantId,
          String? batchId,
          String? productId,
          String? barcode,
          Decimal? initialVolume,
          Decimal? remainingBalance,
          String? status,
          Value<DateTime?> openedAt = const Value.absent(),
          Value<String?> openedByUserId = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      InventoryContainerData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        batchId: batchId ?? this.batchId,
        productId: productId ?? this.productId,
        barcode: barcode ?? this.barcode,
        initialVolume: initialVolume ?? this.initialVolume,
        remainingBalance: remainingBalance ?? this.remainingBalance,
        status: status ?? this.status,
        openedAt: openedAt.present ? openedAt.value : this.openedAt,
        openedByUserId:
            openedByUserId.present ? openedByUserId.value : this.openedByUserId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  InventoryContainerData copyWithCompanion(
      InventoryContainersTableCompanion data) {
    return InventoryContainerData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      productId: data.productId.present ? data.productId.value : this.productId,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      initialVolume: data.initialVolume.present
          ? data.initialVolume.value
          : this.initialVolume,
      remainingBalance: data.remainingBalance.present
          ? data.remainingBalance.value
          : this.remainingBalance,
      status: data.status.present ? data.status.value : this.status,
      openedAt: data.openedAt.present ? data.openedAt.value : this.openedAt,
      openedByUserId: data.openedByUserId.present
          ? data.openedByUserId.value
          : this.openedByUserId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryContainerData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('batchId: $batchId, ')
          ..write('productId: $productId, ')
          ..write('barcode: $barcode, ')
          ..write('initialVolume: $initialVolume, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('status: $status, ')
          ..write('openedAt: $openedAt, ')
          ..write('openedByUserId: $openedByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      batchId,
      productId,
      barcode,
      initialVolume,
      remainingBalance,
      status,
      openedAt,
      openedByUserId,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryContainerData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.batchId == this.batchId &&
          other.productId == this.productId &&
          other.barcode == this.barcode &&
          other.initialVolume == this.initialVolume &&
          other.remainingBalance == this.remainingBalance &&
          other.status == this.status &&
          other.openedAt == this.openedAt &&
          other.openedByUserId == this.openedByUserId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class InventoryContainersTableCompanion
    extends UpdateCompanion<InventoryContainerData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> batchId;
  final Value<String> productId;
  final Value<String> barcode;
  final Value<Decimal> initialVolume;
  final Value<Decimal> remainingBalance;
  final Value<String> status;
  final Value<DateTime?> openedAt;
  final Value<String?> openedByUserId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const InventoryContainersTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.productId = const Value.absent(),
    this.barcode = const Value.absent(),
    this.initialVolume = const Value.absent(),
    this.remainingBalance = const Value.absent(),
    this.status = const Value.absent(),
    this.openedAt = const Value.absent(),
    this.openedByUserId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryContainersTableCompanion.insert({
    required String id,
    required String tenantId,
    required String batchId,
    required String productId,
    required String barcode,
    required Decimal initialVolume,
    required Decimal remainingBalance,
    this.status = const Value.absent(),
    this.openedAt = const Value.absent(),
    this.openedByUserId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        batchId = Value(batchId),
        productId = Value(productId),
        barcode = Value(barcode),
        initialVolume = Value(initialVolume),
        remainingBalance = Value(remainingBalance),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<InventoryContainerData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? batchId,
    Expression<String>? productId,
    Expression<String>? barcode,
    Expression<String>? initialVolume,
    Expression<String>? remainingBalance,
    Expression<String>? status,
    Expression<DateTime>? openedAt,
    Expression<String>? openedByUserId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (batchId != null) 'batch_id': batchId,
      if (productId != null) 'product_id': productId,
      if (barcode != null) 'barcode': barcode,
      if (initialVolume != null) 'initial_volume': initialVolume,
      if (remainingBalance != null) 'remaining_balance': remainingBalance,
      if (status != null) 'status': status,
      if (openedAt != null) 'opened_at': openedAt,
      if (openedByUserId != null) 'opened_by_user_id': openedByUserId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryContainersTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? batchId,
      Value<String>? productId,
      Value<String>? barcode,
      Value<Decimal>? initialVolume,
      Value<Decimal>? remainingBalance,
      Value<String>? status,
      Value<DateTime?>? openedAt,
      Value<String?>? openedByUserId,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return InventoryContainersTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      batchId: batchId ?? this.batchId,
      productId: productId ?? this.productId,
      barcode: barcode ?? this.barcode,
      initialVolume: initialVolume ?? this.initialVolume,
      remainingBalance: remainingBalance ?? this.remainingBalance,
      status: status ?? this.status,
      openedAt: openedAt ?? this.openedAt,
      openedByUserId: openedByUserId ?? this.openedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (initialVolume.present) {
      map['initial_volume'] = Variable<String>($InventoryContainersTableTable
          .$converterinitialVolume
          .toSql(initialVolume.value));
    }
    if (remainingBalance.present) {
      map['remaining_balance'] = Variable<String>($InventoryContainersTableTable
          .$converterremainingBalance
          .toSql(remainingBalance.value));
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (openedAt.present) {
      map['opened_at'] = Variable<DateTime>(openedAt.value);
    }
    if (openedByUserId.present) {
      map['opened_by_user_id'] = Variable<String>(openedByUserId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryContainersTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('batchId: $batchId, ')
          ..write('productId: $productId, ')
          ..write('barcode: $barcode, ')
          ..write('initialVolume: $initialVolume, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('status: $status, ')
          ..write('openedAt: $openedAt, ')
          ..write('openedByUserId: $openedByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryMovementLedgerTableTable extends InventoryMovementLedgerTable
    with
        TableInfo<$InventoryMovementLedgerTableTable,
            InventoryMovementLedgerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryMovementLedgerTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_products (id)'));
  static const VerificationMeta _batchIdMeta =
      const VerificationMeta('batchId');
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
      'batch_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_batches (id)'));
  static const VerificationMeta _containerIdMeta =
      const VerificationMeta('containerId');
  @override
  late final GeneratedColumn<String> containerId = GeneratedColumn<String>(
      'container_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_containers (id)'));
  static const VerificationMeta _movementTypeMeta =
      const VerificationMeta('movementType');
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
      'movement_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> quantity =
      GeneratedColumn<String>('quantity', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryMovementLedgerTableTable.$converterquantity);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> balanceAfter =
      GeneratedColumn<String>('balance_after', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Decimal>(
              $InventoryMovementLedgerTableTable.$converterbalanceAfter);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 36, maxTextLength: 36),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _recordedByUserIdMeta =
      const VerificationMeta('recordedByUserId');
  @override
  late final GeneratedColumn<String> recordedByUserId = GeneratedColumn<String>(
      'recorded_by_user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _witnessedByUserIdMeta =
      const VerificationMeta('witnessedByUserId');
  @override
  late final GeneratedColumn<String> witnessedByUserId =
      GeneratedColumn<String>('witnessed_by_user_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _witnessPinVerifiedMeta =
      const VerificationMeta('witnessPinVerified');
  @override
  late final GeneratedColumn<bool> witnessPinVerified = GeneratedColumn<bool>(
      'witness_pin_verified', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("witness_pin_verified" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _clinicalCaseIdMeta =
      const VerificationMeta('clinicalCaseId');
  @override
  late final GeneratedColumn<String> clinicalCaseId = GeneratedColumn<String>(
      'clinical_case_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cases (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES patients (id)'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        productId,
        batchId,
        containerId,
        movementType,
        quantity,
        balanceAfter,
        idempotencyKey,
        recordedByUserId,
        witnessedByUserId,
        witnessPinVerified,
        clinicalCaseId,
        patientId,
        notes,
        createdAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_movement_ledger';
  @override
  VerificationContext validateIntegrity(
      Insertable<InventoryMovementLedgerData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(_batchIdMeta,
          batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta));
    }
    if (data.containsKey('container_id')) {
      context.handle(
          _containerIdMeta,
          containerId.isAcceptableOrUnknown(
              data['container_id']!, _containerIdMeta));
    }
    if (data.containsKey('movement_type')) {
      context.handle(
          _movementTypeMeta,
          movementType.isAcceptableOrUnknown(
              data['movement_type']!, _movementTypeMeta));
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('recorded_by_user_id')) {
      context.handle(
          _recordedByUserIdMeta,
          recordedByUserId.isAcceptableOrUnknown(
              data['recorded_by_user_id']!, _recordedByUserIdMeta));
    } else if (isInserting) {
      context.missing(_recordedByUserIdMeta);
    }
    if (data.containsKey('witnessed_by_user_id')) {
      context.handle(
          _witnessedByUserIdMeta,
          witnessedByUserId.isAcceptableOrUnknown(
              data['witnessed_by_user_id']!, _witnessedByUserIdMeta));
    }
    if (data.containsKey('witness_pin_verified')) {
      context.handle(
          _witnessPinVerifiedMeta,
          witnessPinVerified.isAcceptableOrUnknown(
              data['witness_pin_verified']!, _witnessPinVerifiedMeta));
    }
    if (data.containsKey('clinical_case_id')) {
      context.handle(
          _clinicalCaseIdMeta,
          clinicalCaseId.isAcceptableOrUnknown(
              data['clinical_case_id']!, _clinicalCaseIdMeta));
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryMovementLedgerData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryMovementLedgerData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id'])!,
      batchId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}batch_id']),
      containerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}container_id']),
      movementType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}movement_type'])!,
      quantity: $InventoryMovementLedgerTableTable.$converterquantity.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.string, data['${effectivePrefix}quantity'])!),
      balanceAfter: $InventoryMovementLedgerTableTable.$converterbalanceAfter
          .fromSql(attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}balance_after'])!),
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      recordedByUserId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}recorded_by_user_id'])!,
      witnessedByUserId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}witnessed_by_user_id']),
      witnessPinVerified: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}witness_pin_verified'])!,
      clinicalCaseId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}clinical_case_id']),
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $InventoryMovementLedgerTableTable createAlias(String alias) {
    return $InventoryMovementLedgerTableTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterquantity =
      const DecimalConverter();
  static TypeConverter<Decimal, String> $converterbalanceAfter =
      const DecimalConverter();
}

class InventoryMovementLedgerData extends DataClass
    implements Insertable<InventoryMovementLedgerData> {
  /// Primary UUID v7 identifier
  final String id;

  /// Multi-tenant clinical practice isolation key
  final String tenantId;

  /// Foreign key referencing affected product catalog item
  final String productId;

  /// Foreign key referencing affected batch/lot (nullable for global adjustments)
  final String? batchId;

  /// Foreign key referencing physical container/vial (nullable if not containerized)
  final String? containerId;

  /// Immutable transaction classification: received, consumed, wasted, reversal_void, adjustment, expired_writeoff
  final String movementType;

  /// Quantity moved, administered, or wasted (strictly positive Decimal)
  final Decimal quantity;

  /// Balance remaining in container or batch immediately following this transaction
  final Decimal balanceAfter;

  /// Client-side UUID v7 idempotency token to prevent duplicate sync commits
  final String idempotencyKey;

  /// Identifier of practitioner who administered or recorded the transaction
  final String recordedByUserId;

  /// Identifier of secondary practitioner who co-signed/witnessed (required for Schedule II-V)
  final String? witnessedByUserId;

  /// Indicates whether the witness 4-digit PIN verification succeeded
  final bool witnessPinVerified;

  /// Optional clinical encounter associated with this dose administration
  final String? clinicalCaseId;

  /// Optional animal patient that received the medication
  final String? patientId;

  /// Transaction narrative, dosage justification, or void reason
  final String? notes;

  /// Timestamp when event occurred (immutable append-only; no updatedAt or deletedAt)
  final DateTime createdAt;

  /// Offline synchronization lifecycle: synced, pending_push
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const InventoryMovementLedgerData(
      {required this.id,
      required this.tenantId,
      required this.productId,
      this.batchId,
      this.containerId,
      required this.movementType,
      required this.quantity,
      required this.balanceAfter,
      required this.idempotencyKey,
      required this.recordedByUserId,
      this.witnessedByUserId,
      required this.witnessPinVerified,
      this.clinicalCaseId,
      this.patientId,
      this.notes,
      required this.createdAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['product_id'] = Variable<String>(productId);
    if (!nullToAbsent || batchId != null) {
      map['batch_id'] = Variable<String>(batchId);
    }
    if (!nullToAbsent || containerId != null) {
      map['container_id'] = Variable<String>(containerId);
    }
    map['movement_type'] = Variable<String>(movementType);
    {
      map['quantity'] = Variable<String>($InventoryMovementLedgerTableTable
          .$converterquantity
          .toSql(quantity));
    }
    {
      map['balance_after'] = Variable<String>($InventoryMovementLedgerTableTable
          .$converterbalanceAfter
          .toSql(balanceAfter));
    }
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['recorded_by_user_id'] = Variable<String>(recordedByUserId);
    if (!nullToAbsent || witnessedByUserId != null) {
      map['witnessed_by_user_id'] = Variable<String>(witnessedByUserId);
    }
    map['witness_pin_verified'] = Variable<bool>(witnessPinVerified);
    if (!nullToAbsent || clinicalCaseId != null) {
      map['clinical_case_id'] = Variable<String>(clinicalCaseId);
    }
    if (!nullToAbsent || patientId != null) {
      map['patient_id'] = Variable<String>(patientId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  InventoryMovementLedgerTableCompanion toCompanion(bool nullToAbsent) {
    return InventoryMovementLedgerTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      productId: Value(productId),
      batchId: batchId == null && nullToAbsent
          ? const Value.absent()
          : Value(batchId),
      containerId: containerId == null && nullToAbsent
          ? const Value.absent()
          : Value(containerId),
      movementType: Value(movementType),
      quantity: Value(quantity),
      balanceAfter: Value(balanceAfter),
      idempotencyKey: Value(idempotencyKey),
      recordedByUserId: Value(recordedByUserId),
      witnessedByUserId: witnessedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(witnessedByUserId),
      witnessPinVerified: Value(witnessPinVerified),
      clinicalCaseId: clinicalCaseId == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicalCaseId),
      patientId: patientId == null && nullToAbsent
          ? const Value.absent()
          : Value(patientId),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory InventoryMovementLedgerData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryMovementLedgerData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      productId: serializer.fromJson<String>(json['productId']),
      batchId: serializer.fromJson<String?>(json['batchId']),
      containerId: serializer.fromJson<String?>(json['containerId']),
      movementType: serializer.fromJson<String>(json['movementType']),
      quantity: serializer.fromJson<Decimal>(json['quantity']),
      balanceAfter: serializer.fromJson<Decimal>(json['balanceAfter']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      recordedByUserId: serializer.fromJson<String>(json['recordedByUserId']),
      witnessedByUserId:
          serializer.fromJson<String?>(json['witnessedByUserId']),
      witnessPinVerified: serializer.fromJson<bool>(json['witnessPinVerified']),
      clinicalCaseId: serializer.fromJson<String?>(json['clinicalCaseId']),
      patientId: serializer.fromJson<String?>(json['patientId']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'productId': serializer.toJson<String>(productId),
      'batchId': serializer.toJson<String?>(batchId),
      'containerId': serializer.toJson<String?>(containerId),
      'movementType': serializer.toJson<String>(movementType),
      'quantity': serializer.toJson<Decimal>(quantity),
      'balanceAfter': serializer.toJson<Decimal>(balanceAfter),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'recordedByUserId': serializer.toJson<String>(recordedByUserId),
      'witnessedByUserId': serializer.toJson<String?>(witnessedByUserId),
      'witnessPinVerified': serializer.toJson<bool>(witnessPinVerified),
      'clinicalCaseId': serializer.toJson<String?>(clinicalCaseId),
      'patientId': serializer.toJson<String?>(patientId),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  InventoryMovementLedgerData copyWith(
          {String? id,
          String? tenantId,
          String? productId,
          Value<String?> batchId = const Value.absent(),
          Value<String?> containerId = const Value.absent(),
          String? movementType,
          Decimal? quantity,
          Decimal? balanceAfter,
          String? idempotencyKey,
          String? recordedByUserId,
          Value<String?> witnessedByUserId = const Value.absent(),
          bool? witnessPinVerified,
          Value<String?> clinicalCaseId = const Value.absent(),
          Value<String?> patientId = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      InventoryMovementLedgerData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        productId: productId ?? this.productId,
        batchId: batchId.present ? batchId.value : this.batchId,
        containerId: containerId.present ? containerId.value : this.containerId,
        movementType: movementType ?? this.movementType,
        quantity: quantity ?? this.quantity,
        balanceAfter: balanceAfter ?? this.balanceAfter,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        recordedByUserId: recordedByUserId ?? this.recordedByUserId,
        witnessedByUserId: witnessedByUserId.present
            ? witnessedByUserId.value
            : this.witnessedByUserId,
        witnessPinVerified: witnessPinVerified ?? this.witnessPinVerified,
        clinicalCaseId:
            clinicalCaseId.present ? clinicalCaseId.value : this.clinicalCaseId,
        patientId: patientId.present ? patientId.value : this.patientId,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  InventoryMovementLedgerData copyWithCompanion(
      InventoryMovementLedgerTableCompanion data) {
    return InventoryMovementLedgerData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      productId: data.productId.present ? data.productId.value : this.productId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      containerId:
          data.containerId.present ? data.containerId.value : this.containerId,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      recordedByUserId: data.recordedByUserId.present
          ? data.recordedByUserId.value
          : this.recordedByUserId,
      witnessedByUserId: data.witnessedByUserId.present
          ? data.witnessedByUserId.value
          : this.witnessedByUserId,
      witnessPinVerified: data.witnessPinVerified.present
          ? data.witnessPinVerified.value
          : this.witnessPinVerified,
      clinicalCaseId: data.clinicalCaseId.present
          ? data.clinicalCaseId.value
          : this.clinicalCaseId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementLedgerData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('productId: $productId, ')
          ..write('batchId: $batchId, ')
          ..write('containerId: $containerId, ')
          ..write('movementType: $movementType, ')
          ..write('quantity: $quantity, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('recordedByUserId: $recordedByUserId, ')
          ..write('witnessedByUserId: $witnessedByUserId, ')
          ..write('witnessPinVerified: $witnessPinVerified, ')
          ..write('clinicalCaseId: $clinicalCaseId, ')
          ..write('patientId: $patientId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      productId,
      batchId,
      containerId,
      movementType,
      quantity,
      balanceAfter,
      idempotencyKey,
      recordedByUserId,
      witnessedByUserId,
      witnessPinVerified,
      clinicalCaseId,
      patientId,
      notes,
      createdAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryMovementLedgerData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.productId == this.productId &&
          other.batchId == this.batchId &&
          other.containerId == this.containerId &&
          other.movementType == this.movementType &&
          other.quantity == this.quantity &&
          other.balanceAfter == this.balanceAfter &&
          other.idempotencyKey == this.idempotencyKey &&
          other.recordedByUserId == this.recordedByUserId &&
          other.witnessedByUserId == this.witnessedByUserId &&
          other.witnessPinVerified == this.witnessPinVerified &&
          other.clinicalCaseId == this.clinicalCaseId &&
          other.patientId == this.patientId &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class InventoryMovementLedgerTableCompanion
    extends UpdateCompanion<InventoryMovementLedgerData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> productId;
  final Value<String?> batchId;
  final Value<String?> containerId;
  final Value<String> movementType;
  final Value<Decimal> quantity;
  final Value<Decimal> balanceAfter;
  final Value<String> idempotencyKey;
  final Value<String> recordedByUserId;
  final Value<String?> witnessedByUserId;
  final Value<bool> witnessPinVerified;
  final Value<String?> clinicalCaseId;
  final Value<String?> patientId;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const InventoryMovementLedgerTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.productId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.containerId = const Value.absent(),
    this.movementType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.recordedByUserId = const Value.absent(),
    this.witnessedByUserId = const Value.absent(),
    this.witnessPinVerified = const Value.absent(),
    this.clinicalCaseId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryMovementLedgerTableCompanion.insert({
    required String id,
    required String tenantId,
    required String productId,
    this.batchId = const Value.absent(),
    this.containerId = const Value.absent(),
    required String movementType,
    required Decimal quantity,
    required Decimal balanceAfter,
    required String idempotencyKey,
    required String recordedByUserId,
    this.witnessedByUserId = const Value.absent(),
    this.witnessPinVerified = const Value.absent(),
    this.clinicalCaseId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        productId = Value(productId),
        movementType = Value(movementType),
        quantity = Value(quantity),
        balanceAfter = Value(balanceAfter),
        idempotencyKey = Value(idempotencyKey),
        recordedByUserId = Value(recordedByUserId),
        createdAt = Value(createdAt);
  static Insertable<InventoryMovementLedgerData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? productId,
    Expression<String>? batchId,
    Expression<String>? containerId,
    Expression<String>? movementType,
    Expression<String>? quantity,
    Expression<String>? balanceAfter,
    Expression<String>? idempotencyKey,
    Expression<String>? recordedByUserId,
    Expression<String>? witnessedByUserId,
    Expression<bool>? witnessPinVerified,
    Expression<String>? clinicalCaseId,
    Expression<String>? patientId,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (productId != null) 'product_id': productId,
      if (batchId != null) 'batch_id': batchId,
      if (containerId != null) 'container_id': containerId,
      if (movementType != null) 'movement_type': movementType,
      if (quantity != null) 'quantity': quantity,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (recordedByUserId != null) 'recorded_by_user_id': recordedByUserId,
      if (witnessedByUserId != null) 'witnessed_by_user_id': witnessedByUserId,
      if (witnessPinVerified != null)
        'witness_pin_verified': witnessPinVerified,
      if (clinicalCaseId != null) 'clinical_case_id': clinicalCaseId,
      if (patientId != null) 'patient_id': patientId,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryMovementLedgerTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? productId,
      Value<String?>? batchId,
      Value<String?>? containerId,
      Value<String>? movementType,
      Value<Decimal>? quantity,
      Value<Decimal>? balanceAfter,
      Value<String>? idempotencyKey,
      Value<String>? recordedByUserId,
      Value<String?>? witnessedByUserId,
      Value<bool>? witnessPinVerified,
      Value<String?>? clinicalCaseId,
      Value<String?>? patientId,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return InventoryMovementLedgerTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      productId: productId ?? this.productId,
      batchId: batchId ?? this.batchId,
      containerId: containerId ?? this.containerId,
      movementType: movementType ?? this.movementType,
      quantity: quantity ?? this.quantity,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      recordedByUserId: recordedByUserId ?? this.recordedByUserId,
      witnessedByUserId: witnessedByUserId ?? this.witnessedByUserId,
      witnessPinVerified: witnessPinVerified ?? this.witnessPinVerified,
      clinicalCaseId: clinicalCaseId ?? this.clinicalCaseId,
      patientId: patientId ?? this.patientId,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (containerId.present) {
      map['container_id'] = Variable<String>(containerId.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<String>($InventoryMovementLedgerTableTable
          .$converterquantity
          .toSql(quantity.value));
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<String>($InventoryMovementLedgerTableTable
          .$converterbalanceAfter
          .toSql(balanceAfter.value));
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (recordedByUserId.present) {
      map['recorded_by_user_id'] = Variable<String>(recordedByUserId.value);
    }
    if (witnessedByUserId.present) {
      map['witnessed_by_user_id'] = Variable<String>(witnessedByUserId.value);
    }
    if (witnessPinVerified.present) {
      map['witness_pin_verified'] = Variable<bool>(witnessPinVerified.value);
    }
    if (clinicalCaseId.present) {
      map['clinical_case_id'] = Variable<String>(clinicalCaseId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementLedgerTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('productId: $productId, ')
          ..write('batchId: $batchId, ')
          ..write('containerId: $containerId, ')
          ..write('movementType: $movementType, ')
          ..write('quantity: $quantity, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('recordedByUserId: $recordedByUserId, ')
          ..write('witnessedByUserId: $witnessedByUserId, ')
          ..write('witnessPinVerified: $witnessPinVerified, ')
          ..write('clinicalCaseId: $clinicalCaseId, ')
          ..write('patientId: $patientId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpeciesTableTable extends SpeciesTable
    with TableInfo<$SpeciesTableTable, SpeciesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _isSystemDefaultMeta =
      const VerificationMeta('isSystemDefault');
  @override
  late final GeneratedColumn<bool> isSystemDefault = GeneratedColumn<bool>(
      'is_system_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_system_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        name,
        code,
        icon,
        isSystemDefault,
        isActive,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species';
  @override
  VerificationContext validateIntegrity(Insertable<SpeciesData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('is_system_default')) {
      context.handle(
          _isSystemDefaultMeta,
          isSystemDefault.isAcceptableOrUnknown(
              data['is_system_default']!, _isSystemDefaultMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeciesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon']),
      isSystemDefault: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_system_default'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $SpeciesTableTable createAlias(String alias) {
    return $SpeciesTableTable(attachedDatabase, alias);
  }
}

class SpeciesData extends DataClass implements Insertable<SpeciesData> {
  /// Primary UUID v7 identifier
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Display name of the species (e.g. Canine, Feline, Falcon, Camel)
  final String name;

  /// Unique code / slug per tenant (e.g. canine, feline, falcon, camel)
  final String code;

  /// Optional icon identifier or asset key
  final String? icon;

  /// Indicates if this is a system-seeded default species
  final bool isSystemDefault;

  /// Active status flag
  final bool isActive;

  /// Creation timestamp
  final DateTime createdAt;

  /// Modification timestamp
  final DateTime updatedAt;

  /// Soft deletion timestamp
  final DateTime? deletedAt;

  /// Offline synchronization lifecycle: synced, pending_create, pending_update, pending_delete
  final String syncStatus;

  /// Last server sync timestamp
  final DateTime? lastSyncedAt;
  const SpeciesData(
      {required this.id,
      required this.tenantId,
      required this.name,
      required this.code,
      this.icon,
      required this.isSystemDefault,
      required this.isActive,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['is_system_default'] = Variable<bool>(isSystemDefault);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  SpeciesTableCompanion toCompanion(bool nullToAbsent) {
    return SpeciesTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      name: Value(name),
      code: Value(code),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      isSystemDefault: Value(isSystemDefault),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory SpeciesData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      icon: serializer.fromJson<String?>(json['icon']),
      isSystemDefault: serializer.fromJson<bool>(json['isSystemDefault']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'icon': serializer.toJson<String?>(icon),
      'isSystemDefault': serializer.toJson<bool>(isSystemDefault),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  SpeciesData copyWith(
          {String? id,
          String? tenantId,
          String? name,
          String? code,
          Value<String?> icon = const Value.absent(),
          bool? isSystemDefault,
          bool? isActive,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      SpeciesData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        name: name ?? this.name,
        code: code ?? this.code,
        icon: icon.present ? icon.value : this.icon,
        isSystemDefault: isSystemDefault ?? this.isSystemDefault,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  SpeciesData copyWithCompanion(SpeciesTableCompanion data) {
    return SpeciesData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      icon: data.icon.present ? data.icon.value : this.icon,
      isSystemDefault: data.isSystemDefault.present
          ? data.isSystemDefault.value
          : this.isSystemDefault,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('icon: $icon, ')
          ..write('isSystemDefault: $isSystemDefault, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tenantId,
      name,
      code,
      icon,
      isSystemDefault,
      isActive,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.name == this.name &&
          other.code == this.code &&
          other.icon == this.icon &&
          other.isSystemDefault == this.isSystemDefault &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class SpeciesTableCompanion extends UpdateCompanion<SpeciesData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> name;
  final Value<String> code;
  final Value<String?> icon;
  final Value<bool> isSystemDefault;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const SpeciesTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.icon = const Value.absent(),
    this.isSystemDefault = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpeciesTableCompanion.insert({
    required String id,
    required String tenantId,
    required String name,
    required String code,
    this.icon = const Value.absent(),
    this.isSystemDefault = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        name = Value(name),
        code = Value(code),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SpeciesData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? name,
    Expression<String>? code,
    Expression<String>? icon,
    Expression<bool>? isSystemDefault,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (icon != null) 'icon': icon,
      if (isSystemDefault != null) 'is_system_default': isSystemDefault,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpeciesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? name,
      Value<String>? code,
      Value<String?>? icon,
      Value<bool>? isSystemDefault,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return SpeciesTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      name: name ?? this.name,
      code: code ?? this.code,
      icon: icon ?? this.icon,
      isSystemDefault: isSystemDefault ?? this.isSystemDefault,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (isSystemDefault.present) {
      map['is_system_default'] = Variable<bool>(isSystemDefault.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('icon: $icon, ')
          ..write('isSystemDefault: $isSystemDefault, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQuarantineTableTable extends SyncQuarantineTable
    with TableInfo<$SyncQuarantineTableTable, SyncQuarantineData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQuarantineTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isRetryableMeta =
      const VerificationMeta('isRetryable');
  @override
  late final GeneratedColumn<bool> isRetryable = GeneratedColumn<bool>(
      'is_retryable', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_retryable" IN (0, 1))'));
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _firstSeenAtMeta =
      const VerificationMeta('firstSeenAt');
  @override
  late final GeneratedColumn<DateTime> firstSeenAt = GeneratedColumn<DateTime>(
      'first_seen_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastSeenAtMeta =
      const VerificationMeta('lastSeenAt');
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
      'last_seen_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        entityType,
        entityId,
        reason,
        isRetryable,
        payload,
        attempts,
        firstSeenAt,
        lastSeenAt,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_quarantine';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQuarantineData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('is_retryable')) {
      context.handle(
          _isRetryableMeta,
          isRetryable.isAcceptableOrUnknown(
              data['is_retryable']!, _isRetryableMeta));
    } else if (isInserting) {
      context.missing(_isRetryableMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('first_seen_at')) {
      context.handle(
          _firstSeenAtMeta,
          firstSeenAt.isAcceptableOrUnknown(
              data['first_seen_at']!, _firstSeenAtMeta));
    } else if (isInserting) {
      context.missing(_firstSeenAtMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
          _lastSeenAtMeta,
          lastSeenAt.isAcceptableOrUnknown(
              data['last_seen_at']!, _lastSeenAtMeta));
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {tenantId, entityType, entityId},
      ];
  @override
  SyncQuarantineData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQuarantineData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason'])!,
      isRetryable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_retryable'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload']),
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      firstSeenAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}first_seen_at'])!,
      lastSeenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_seen_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SyncQuarantineTableTable createAlias(String alias) {
    return $SyncQuarantineTableTable(attachedDatabase, alias);
  }
}

class SyncQuarantineData extends DataClass
    implements Insertable<SyncQuarantineData> {
  /// Primary UUID identifier for quarantine record
  final String id;

  /// Practice tenant isolation identifier
  final String tenantId;

  /// Type of entity quarantined (e.g. 'dose_administrations')
  final String entityType;

  /// Target entity identifier
  final String entityId;

  /// Forensic classification reason for quarantine or rejection
  final String reason;

  /// Whether the payload is eligible for automatic out-of-order recovery
  final bool isRetryable;

  /// Raw snapshot of incoming payload JSON
  final String? payload;

  /// Number of ingestion attempts recorded for this quarantined item
  final int attempts;

  /// Timestamp when the item was first quarantined
  final DateTime firstSeenAt;

  /// Timestamp when the item was most recently seen or retried
  final DateTime lastSeenAt;

  /// Record creation timestamp
  final DateTime createdAt;
  const SyncQuarantineData(
      {required this.id,
      required this.tenantId,
      required this.entityType,
      required this.entityId,
      required this.reason,
      required this.isRetryable,
      this.payload,
      required this.attempts,
      required this.firstSeenAt,
      required this.lastSeenAt,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['reason'] = Variable<String>(reason);
    map['is_retryable'] = Variable<bool>(isRetryable);
    if (!nullToAbsent || payload != null) {
      map['payload'] = Variable<String>(payload);
    }
    map['attempts'] = Variable<int>(attempts);
    map['first_seen_at'] = Variable<DateTime>(firstSeenAt);
    map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQuarantineTableCompanion toCompanion(bool nullToAbsent) {
    return SyncQuarantineTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      reason: Value(reason),
      isRetryable: Value(isRetryable),
      payload: payload == null && nullToAbsent
          ? const Value.absent()
          : Value(payload),
      attempts: Value(attempts),
      firstSeenAt: Value(firstSeenAt),
      lastSeenAt: Value(lastSeenAt),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQuarantineData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQuarantineData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      reason: serializer.fromJson<String>(json['reason']),
      isRetryable: serializer.fromJson<bool>(json['isRetryable']),
      payload: serializer.fromJson<String?>(json['payload']),
      attempts: serializer.fromJson<int>(json['attempts']),
      firstSeenAt: serializer.fromJson<DateTime>(json['firstSeenAt']),
      lastSeenAt: serializer.fromJson<DateTime>(json['lastSeenAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'reason': serializer.toJson<String>(reason),
      'isRetryable': serializer.toJson<bool>(isRetryable),
      'payload': serializer.toJson<String?>(payload),
      'attempts': serializer.toJson<int>(attempts),
      'firstSeenAt': serializer.toJson<DateTime>(firstSeenAt),
      'lastSeenAt': serializer.toJson<DateTime>(lastSeenAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQuarantineData copyWith(
          {String? id,
          String? tenantId,
          String? entityType,
          String? entityId,
          String? reason,
          bool? isRetryable,
          Value<String?> payload = const Value.absent(),
          int? attempts,
          DateTime? firstSeenAt,
          DateTime? lastSeenAt,
          DateTime? createdAt}) =>
      SyncQuarantineData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        reason: reason ?? this.reason,
        isRetryable: isRetryable ?? this.isRetryable,
        payload: payload.present ? payload.value : this.payload,
        attempts: attempts ?? this.attempts,
        firstSeenAt: firstSeenAt ?? this.firstSeenAt,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        createdAt: createdAt ?? this.createdAt,
      );
  SyncQuarantineData copyWithCompanion(SyncQuarantineTableCompanion data) {
    return SyncQuarantineData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      reason: data.reason.present ? data.reason.value : this.reason,
      isRetryable:
          data.isRetryable.present ? data.isRetryable.value : this.isRetryable,
      payload: data.payload.present ? data.payload.value : this.payload,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      firstSeenAt:
          data.firstSeenAt.present ? data.firstSeenAt.value : this.firstSeenAt,
      lastSeenAt:
          data.lastSeenAt.present ? data.lastSeenAt.value : this.lastSeenAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQuarantineData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('reason: $reason, ')
          ..write('isRetryable: $isRetryable, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tenantId, entityType, entityId, reason,
      isRetryable, payload, attempts, firstSeenAt, lastSeenAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQuarantineData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.reason == this.reason &&
          other.isRetryable == this.isRetryable &&
          other.payload == this.payload &&
          other.attempts == this.attempts &&
          other.firstSeenAt == this.firstSeenAt &&
          other.lastSeenAt == this.lastSeenAt &&
          other.createdAt == this.createdAt);
}

class SyncQuarantineTableCompanion extends UpdateCompanion<SyncQuarantineData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> reason;
  final Value<bool> isRetryable;
  final Value<String?> payload;
  final Value<int> attempts;
  final Value<DateTime> firstSeenAt;
  final Value<DateTime> lastSeenAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SyncQuarantineTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.reason = const Value.absent(),
    this.isRetryable = const Value.absent(),
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    this.firstSeenAt = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQuarantineTableCompanion.insert({
    required String id,
    required String tenantId,
    required String entityType,
    required String entityId,
    required String reason,
    required bool isRetryable,
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    required DateTime firstSeenAt,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        entityType = Value(entityType),
        entityId = Value(entityId),
        reason = Value(reason),
        isRetryable = Value(isRetryable),
        firstSeenAt = Value(firstSeenAt),
        lastSeenAt = Value(lastSeenAt),
        createdAt = Value(createdAt);
  static Insertable<SyncQuarantineData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? reason,
    Expression<bool>? isRetryable,
    Expression<String>? payload,
    Expression<int>? attempts,
    Expression<DateTime>? firstSeenAt,
    Expression<DateTime>? lastSeenAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (reason != null) 'reason': reason,
      if (isRetryable != null) 'is_retryable': isRetryable,
      if (payload != null) 'payload': payload,
      if (attempts != null) 'attempts': attempts,
      if (firstSeenAt != null) 'first_seen_at': firstSeenAt,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQuarantineTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? reason,
      Value<bool>? isRetryable,
      Value<String?>? payload,
      Value<int>? attempts,
      Value<DateTime>? firstSeenAt,
      Value<DateTime>? lastSeenAt,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return SyncQuarantineTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      reason: reason ?? this.reason,
      isRetryable: isRetryable ?? this.isRetryable,
      payload: payload ?? this.payload,
      attempts: attempts ?? this.attempts,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (isRetryable.present) {
      map['is_retryable'] = Variable<bool>(isRetryable.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (firstSeenAt.present) {
      map['first_seen_at'] = Variable<DateTime>(firstSeenAt.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQuarantineTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('reason: $reason, ')
          ..write('isRetryable: $isRetryable, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTableTable extends NotificationsTable
    with TableInfo<$NotificationsTableTable, NotificationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tenantIdMeta =
      const VerificationMeta('tenantId');
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
      'tenant_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _metaJsonMeta =
      const VerificationMeta('metaJson');
  @override
  late final GeneratedColumn<String> metaJson = GeneratedColumn<String>(
      'meta_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
      'read_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _pendingReadSyncMeta =
      const VerificationMeta('pendingReadSync');
  @override
  late final GeneratedColumn<bool> pendingReadSync = GeneratedColumn<bool>(
      'pending_read_sync', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pending_read_sync" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tenantId,
        userId,
        type,
        title,
        body,
        entityType,
        entityId,
        metaJson,
        readAt,
        createdAt,
        pendingReadSync
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(Insertable<NotificationData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(_tenantIdMeta,
          tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta));
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('meta_json')) {
      context.handle(_metaJsonMeta,
          metaJson.isAcceptableOrUnknown(data['meta_json']!, _metaJsonMeta));
    }
    if (data.containsKey('read_at')) {
      context.handle(_readAtMeta,
          readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('pending_read_sync')) {
      context.handle(
          _pendingReadSyncMeta,
          pendingReadSync.isAcceptableOrUnknown(
              data['pending_read_sync']!, _pendingReadSyncMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tenantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tenant_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      metaJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meta_json'])!,
      readAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}read_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      pendingReadSync: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}pending_read_sync'])!,
    );
  }

  @override
  $NotificationsTableTable createAlias(String alias) {
    return $NotificationsTableTable(attachedDatabase, alias);
  }
}

class NotificationData extends DataClass
    implements Insertable<NotificationData> {
  /// Notification UUID (matches Laravel DatabaseNotification id)
  final String id;

  /// Active practice tenant isolation identifier
  final String tenantId;

  /// Recipient staff user UUID
  final String userId;

  /// Notification type: case_assigned, patient_assigned, sync_mutation_rejected, low_stock, negative_stock, batch_expiring_soon
  final String type;

  /// Default localized title
  final String title;

  /// Default localized body
  final String body;

  /// Target entity type: case, patient, sync_log, inventory_product, inventory_batch
  final String entityType;

  /// Target entity UUID or identifier
  final String entityId;

  /// JSON-encoded metadata including multilingual translations
  final String metaJson;

  /// Timestamp when marked as read (null = unread)
  final DateTime? readAt;

  /// Creation timestamp
  final DateTime createdAt;

  /// Whether a local offline read needs to be pushed to the server
  final bool pendingReadSync;
  const NotificationData(
      {required this.id,
      required this.tenantId,
      required this.userId,
      required this.type,
      required this.title,
      required this.body,
      required this.entityType,
      required this.entityId,
      required this.metaJson,
      this.readAt,
      required this.createdAt,
      required this.pendingReadSync});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['user_id'] = Variable<String>(userId);
    map['type'] = Variable<String>(type);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['meta_json'] = Variable<String>(metaJson);
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['pending_read_sync'] = Variable<bool>(pendingReadSync);
    return map;
  }

  NotificationsTableCompanion toCompanion(bool nullToAbsent) {
    return NotificationsTableCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      userId: Value(userId),
      type: Value(type),
      title: Value(title),
      body: Value(body),
      entityType: Value(entityType),
      entityId: Value(entityId),
      metaJson: Value(metaJson),
      readAt:
          readAt == null && nullToAbsent ? const Value.absent() : Value(readAt),
      createdAt: Value(createdAt),
      pendingReadSync: Value(pendingReadSync),
    );
  }

  factory NotificationData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationData(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      userId: serializer.fromJson<String>(json['userId']),
      type: serializer.fromJson<String>(json['type']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      metaJson: serializer.fromJson<String>(json['metaJson']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      pendingReadSync: serializer.fromJson<bool>(json['pendingReadSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'userId': serializer.toJson<String>(userId),
      'type': serializer.toJson<String>(type),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'metaJson': serializer.toJson<String>(metaJson),
      'readAt': serializer.toJson<DateTime?>(readAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'pendingReadSync': serializer.toJson<bool>(pendingReadSync),
    };
  }

  NotificationData copyWith(
          {String? id,
          String? tenantId,
          String? userId,
          String? type,
          String? title,
          String? body,
          String? entityType,
          String? entityId,
          String? metaJson,
          Value<DateTime?> readAt = const Value.absent(),
          DateTime? createdAt,
          bool? pendingReadSync}) =>
      NotificationData(
        id: id ?? this.id,
        tenantId: tenantId ?? this.tenantId,
        userId: userId ?? this.userId,
        type: type ?? this.type,
        title: title ?? this.title,
        body: body ?? this.body,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        metaJson: metaJson ?? this.metaJson,
        readAt: readAt.present ? readAt.value : this.readAt,
        createdAt: createdAt ?? this.createdAt,
        pendingReadSync: pendingReadSync ?? this.pendingReadSync,
      );
  NotificationData copyWithCompanion(NotificationsTableCompanion data) {
    return NotificationData(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      userId: data.userId.present ? data.userId.value : this.userId,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      pendingReadSync: data.pendingReadSync.present
          ? data.pendingReadSync.value
          : this.pendingReadSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationData(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('metaJson: $metaJson, ')
          ..write('readAt: $readAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('pendingReadSync: $pendingReadSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tenantId, userId, type, title, body,
      entityType, entityId, metaJson, readAt, createdAt, pendingReadSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationData &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.userId == this.userId &&
          other.type == this.type &&
          other.title == this.title &&
          other.body == this.body &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.metaJson == this.metaJson &&
          other.readAt == this.readAt &&
          other.createdAt == this.createdAt &&
          other.pendingReadSync == this.pendingReadSync);
}

class NotificationsTableCompanion extends UpdateCompanion<NotificationData> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<String> userId;
  final Value<String> type;
  final Value<String> title;
  final Value<String> body;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> metaJson;
  final Value<DateTime?> readAt;
  final Value<DateTime> createdAt;
  final Value<bool> pendingReadSync;
  final Value<int> rowid;
  const NotificationsTableCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.userId = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.readAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.pendingReadSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationsTableCompanion.insert({
    required String id,
    required String tenantId,
    required String userId,
    required String type,
    required String title,
    required String body,
    required String entityType,
    required String entityId,
    this.metaJson = const Value.absent(),
    this.readAt = const Value.absent(),
    required DateTime createdAt,
    this.pendingReadSync = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tenantId = Value(tenantId),
        userId = Value(userId),
        type = Value(type),
        title = Value(title),
        body = Value(body),
        entityType = Value(entityType),
        entityId = Value(entityId),
        createdAt = Value(createdAt);
  static Insertable<NotificationData> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<String>? userId,
    Expression<String>? type,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? metaJson,
    Expression<DateTime>? readAt,
    Expression<DateTime>? createdAt,
    Expression<bool>? pendingReadSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (userId != null) 'user_id': userId,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (metaJson != null) 'meta_json': metaJson,
      if (readAt != null) 'read_at': readAt,
      if (createdAt != null) 'created_at': createdAt,
      if (pendingReadSync != null) 'pending_read_sync': pendingReadSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? tenantId,
      Value<String>? userId,
      Value<String>? type,
      Value<String>? title,
      Value<String>? body,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? metaJson,
      Value<DateTime?>? readAt,
      Value<DateTime>? createdAt,
      Value<bool>? pendingReadSync,
      Value<int>? rowid}) {
    return NotificationsTableCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      metaJson: metaJson ?? this.metaJson,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt ?? this.createdAt,
      pendingReadSync: pendingReadSync ?? this.pendingReadSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(metaJson.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (pendingReadSync.present) {
      map['pending_read_sync'] = Variable<bool>(pendingReadSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsTableCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('metaJson: $metaJson, ')
          ..write('readAt: $readAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('pendingReadSync: $pendingReadSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientsTableTable clientsTable = $ClientsTableTable(this);
  late final $PatientsTableTable patientsTable = $PatientsTableTable(this);
  late final $ClinicalCasesTableTable clinicalCasesTable =
      $ClinicalCasesTableTable(this);
  late final $VisitsTableTable visitsTable = $VisitsTableTable(this);
  late final $ClinicalProgressNotesTableTable clinicalProgressNotesTable =
      $ClinicalProgressNotesTableTable(this);
  late final $DoseAdministrationsTableTable doseAdministrationsTable =
      $DoseAdministrationsTableTable(this);
  late final $DiagnosesTableTable diagnosesTable = $DiagnosesTableTable(this);
  late final $MediaUploadQueueTableTable mediaUploadQueueTable =
      $MediaUploadQueueTableTable(this);
  late final $SyncQueueTableTable syncQueueTable = $SyncQueueTableTable(this);
  late final $InventoryProductsTableTable inventoryProductsTable =
      $InventoryProductsTableTable(this);
  late final $InventoryBatchesTableTable inventoryBatchesTable =
      $InventoryBatchesTableTable(this);
  late final $InventoryContainersTableTable inventoryContainersTable =
      $InventoryContainersTableTable(this);
  late final $InventoryMovementLedgerTableTable inventoryMovementLedgerTable =
      $InventoryMovementLedgerTableTable(this);
  late final $SpeciesTableTable speciesTable = $SpeciesTableTable(this);
  late final $SyncQuarantineTableTable syncQuarantineTable =
      $SyncQuarantineTableTable(this);
  late final $NotificationsTableTable notificationsTable =
      $NotificationsTableTable(this);
  late final ClientPatientDao clientPatientDao =
      ClientPatientDao(this as AppDatabase);
  late final ClinicalCaseDao clinicalCaseDao =
      ClinicalCaseDao(this as AppDatabase);
  late final InventoryDao inventoryDao = InventoryDao(this as AppDatabase);
  late final SpeciesDao speciesDao = SpeciesDao(this as AppDatabase);
  late final NotificationDao notificationDao =
      NotificationDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        clientsTable,
        patientsTable,
        clinicalCasesTable,
        visitsTable,
        clinicalProgressNotesTable,
        doseAdministrationsTable,
        diagnosesTable,
        mediaUploadQueueTable,
        syncQueueTable,
        inventoryProductsTable,
        inventoryBatchesTable,
        inventoryContainersTable,
        inventoryMovementLedgerTable,
        speciesTable,
        syncQuarantineTable,
        notificationsTable
      ];
}

typedef $$ClientsTableTableCreateCompanionBuilder = ClientsTableCompanion
    Function({
  required String id,
  required String tenantId,
  Value<String> clientType,
  required String name,
  Value<String?> contactPerson,
  required String phonePrimary,
  Value<String?> phoneSecondary,
  Value<String?> physicalAddress,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$ClientsTableTableUpdateCompanionBuilder = ClientsTableCompanion
    Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> clientType,
  Value<String> name,
  Value<String?> contactPerson,
  Value<String> phonePrimary,
  Value<String?> phoneSecondary,
  Value<String?> physicalAddress,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$ClientsTableTableReferences
    extends BaseReferences<_$AppDatabase, $ClientsTableTable, ClientData> {
  $$ClientsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PatientsTableTable, List<PatientData>>
      _patientsTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.patientsTable,
              aliasName: $_aliasNameGenerator(
                  db.clientsTable.id, db.patientsTable.clientId));

  $$PatientsTableTableProcessedTableManager get patientsTableRefs {
    final manager = $$PatientsTableTableTableManager($_db, $_db.patientsTable)
        .filter((f) => f.clientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_patientsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contactPerson => $composableBuilder(
      column: $table.contactPerson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phonePrimary => $composableBuilder(
      column: $table.phonePrimary, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phoneSecondary => $composableBuilder(
      column: $table.phoneSecondary,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get physicalAddress => $composableBuilder(
      column: $table.physicalAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> patientsTableRefs(
      Expression<bool> Function($$PatientsTableTableFilterComposer f) f) {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableFilterComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contactPerson => $composableBuilder(
      column: $table.contactPerson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phonePrimary => $composableBuilder(
      column: $table.phonePrimary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phoneSecondary => $composableBuilder(
      column: $table.phoneSecondary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get physicalAddress => $composableBuilder(
      column: $table.physicalAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$ClientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get contactPerson => $composableBuilder(
      column: $table.contactPerson, builder: (column) => column);

  GeneratedColumn<String> get phonePrimary => $composableBuilder(
      column: $table.phonePrimary, builder: (column) => column);

  GeneratedColumn<String> get phoneSecondary => $composableBuilder(
      column: $table.phoneSecondary, builder: (column) => column);

  GeneratedColumn<String> get physicalAddress => $composableBuilder(
      column: $table.physicalAddress, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  Expression<T> patientsTableRefs<T extends Object>(
      Expression<T> Function($$PatientsTableTableAnnotationComposer a) f) {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientsTableTable,
    ClientData,
    $$ClientsTableTableFilterComposer,
    $$ClientsTableTableOrderingComposer,
    $$ClientsTableTableAnnotationComposer,
    $$ClientsTableTableCreateCompanionBuilder,
    $$ClientsTableTableUpdateCompanionBuilder,
    (ClientData, $$ClientsTableTableReferences),
    ClientData,
    PrefetchHooks Function({bool patientsTableRefs})> {
  $$ClientsTableTableTableManager(_$AppDatabase db, $ClientsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> clientType = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> contactPerson = const Value.absent(),
            Value<String> phonePrimary = const Value.absent(),
            Value<String?> phoneSecondary = const Value.absent(),
            Value<String?> physicalAddress = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientsTableCompanion(
            id: id,
            tenantId: tenantId,
            clientType: clientType,
            name: name,
            contactPerson: contactPerson,
            phonePrimary: phonePrimary,
            phoneSecondary: phoneSecondary,
            physicalAddress: physicalAddress,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            Value<String> clientType = const Value.absent(),
            required String name,
            Value<String?> contactPerson = const Value.absent(),
            required String phonePrimary,
            Value<String?> phoneSecondary = const Value.absent(),
            Value<String?> physicalAddress = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            clientType: clientType,
            name: name,
            contactPerson: contactPerson,
            phonePrimary: phonePrimary,
            phoneSecondary: phoneSecondary,
            physicalAddress: physicalAddress,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClientsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({patientsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (patientsTableRefs) db.patientsTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (patientsTableRefs)
                    await $_getPrefetchedData<ClientData, $ClientsTableTable,
                            PatientData>(
                        currentTable: table,
                        referencedTable: $$ClientsTableTableReferences
                            ._patientsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableTableReferences(db, table, p0)
                                .patientsTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ClientsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientsTableTable,
    ClientData,
    $$ClientsTableTableFilterComposer,
    $$ClientsTableTableOrderingComposer,
    $$ClientsTableTableAnnotationComposer,
    $$ClientsTableTableCreateCompanionBuilder,
    $$ClientsTableTableUpdateCompanionBuilder,
    (ClientData, $$ClientsTableTableReferences),
    ClientData,
    PrefetchHooks Function({bool patientsTableRefs})>;
typedef $$PatientsTableTableCreateCompanionBuilder = PatientsTableCompanion
    Function({
  required String id,
  required String tenantId,
  required String clientId,
  required String nameOrTag,
  required String species,
  Value<String?> breed,
  Value<String> gender,
  Value<int?> age,
  Value<DateTime?> dateOfBirth,
  Value<bool> isApproximateAge,
  Value<String?> microchipNumber,
  Value<String?> earTagId,
  Value<String?> coatColorMarkings,
  Value<double?> currentWeightKg,
  Value<DateTime?> weightRecordedAt,
  Value<String?> history,
  Value<String?> notes,
  Value<String> status,
  Value<DateTime?> deceasedAt,
  Value<String?> allergies,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$PatientsTableTableUpdateCompanionBuilder = PatientsTableCompanion
    Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> clientId,
  Value<String> nameOrTag,
  Value<String> species,
  Value<String?> breed,
  Value<String> gender,
  Value<int?> age,
  Value<DateTime?> dateOfBirth,
  Value<bool> isApproximateAge,
  Value<String?> microchipNumber,
  Value<String?> earTagId,
  Value<String?> coatColorMarkings,
  Value<double?> currentWeightKg,
  Value<DateTime?> weightRecordedAt,
  Value<String?> history,
  Value<String?> notes,
  Value<String> status,
  Value<DateTime?> deceasedAt,
  Value<String?> allergies,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$PatientsTableTableReferences
    extends BaseReferences<_$AppDatabase, $PatientsTableTable, PatientData> {
  $$PatientsTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTableTable _clientIdTable(_$AppDatabase db) =>
      db.clientsTable.createAlias(
          $_aliasNameGenerator(db.patientsTable.clientId, db.clientsTable.id));

  $$ClientsTableTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<String>('client_id')!;

    final manager = $$ClientsTableTableTableManager($_db, $_db.clientsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ClinicalCasesTableTable, List<ClinicalCaseData>>
      _clinicalCasesTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.clinicalCasesTable,
              aliasName: $_aliasNameGenerator(
                  db.patientsTable.id, db.clinicalCasesTable.patientId));

  $$ClinicalCasesTableTableProcessedTableManager get clinicalCasesTableRefs {
    final manager = $$ClinicalCasesTableTableTableManager(
            $_db, $_db.clinicalCasesTable)
        .filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_clinicalCasesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DiagnosesTableTable, List<DiagnosisData>>
      _diagnosesTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.diagnosesTable,
              aliasName: $_aliasNameGenerator(
                  db.patientsTable.id, db.diagnosesTable.patientId));

  $$DiagnosesTableTableProcessedTableManager get diagnosesTableRefs {
    final manager = $$DiagnosesTableTableTableManager($_db, $_db.diagnosesTable)
        .filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_diagnosesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MediaUploadQueueTableTable,
      List<MediaUploadQueueData>> _mediaUploadQueueTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.mediaUploadQueueTable,
          aliasName: $_aliasNameGenerator(
              db.patientsTable.id, db.mediaUploadQueueTable.patientId));

  $$MediaUploadQueueTableTableProcessedTableManager
      get mediaUploadQueueTableRefs {
    final manager = $$MediaUploadQueueTableTableTableManager(
            $_db, $_db.mediaUploadQueueTable)
        .filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_mediaUploadQueueTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InventoryMovementLedgerTableTable,
      List<InventoryMovementLedgerData>> _inventoryMovementLedgerTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryMovementLedgerTable,
          aliasName: $_aliasNameGenerator(
              db.patientsTable.id, db.inventoryMovementLedgerTable.patientId));

  $$InventoryMovementLedgerTableTableProcessedTableManager
      get inventoryMovementLedgerTableRefs {
    final manager = $$InventoryMovementLedgerTableTableTableManager(
            $_db, $_db.inventoryMovementLedgerTable)
        .filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_inventoryMovementLedgerTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PatientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameOrTag => $composableBuilder(
      column: $table.nameOrTag, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get breed => $composableBuilder(
      column: $table.breed, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isApproximateAge => $composableBuilder(
      column: $table.isApproximateAge,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get microchipNumber => $composableBuilder(
      column: $table.microchipNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get earTagId => $composableBuilder(
      column: $table.earTagId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get coatColorMarkings => $composableBuilder(
      column: $table.coatColorMarkings,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentWeightKg => $composableBuilder(
      column: $table.currentWeightKg,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get weightRecordedAt => $composableBuilder(
      column: $table.weightRecordedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get history => $composableBuilder(
      column: $table.history, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deceasedAt => $composableBuilder(
      column: $table.deceasedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get allergies => $composableBuilder(
      column: $table.allergies, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableTableFilterComposer get clientId {
    final $$ClientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableTableFilterComposer(
              $db: $db,
              $table: $db.clientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> clinicalCasesTableRefs(
      Expression<bool> Function($$ClinicalCasesTableTableFilterComposer f) f) {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> diagnosesTableRefs(
      Expression<bool> Function($$DiagnosesTableTableFilterComposer f) f) {
    final $$DiagnosesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosesTable,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosesTableTableFilterComposer(
              $db: $db,
              $table: $db.diagnosesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> mediaUploadQueueTableRefs(
      Expression<bool> Function($$MediaUploadQueueTableTableFilterComposer f)
          f) {
    final $$MediaUploadQueueTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableFilterComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> inventoryMovementLedgerTableRefs(
      Expression<bool> Function(
              $$InventoryMovementLedgerTableTableFilterComposer f)
          f) {
    final $$InventoryMovementLedgerTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PatientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameOrTag => $composableBuilder(
      column: $table.nameOrTag, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get breed => $composableBuilder(
      column: $table.breed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isApproximateAge => $composableBuilder(
      column: $table.isApproximateAge,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get microchipNumber => $composableBuilder(
      column: $table.microchipNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get earTagId => $composableBuilder(
      column: $table.earTagId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get coatColorMarkings => $composableBuilder(
      column: $table.coatColorMarkings,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentWeightKg => $composableBuilder(
      column: $table.currentWeightKg,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get weightRecordedAt => $composableBuilder(
      column: $table.weightRecordedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get history => $composableBuilder(
      column: $table.history, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deceasedAt => $composableBuilder(
      column: $table.deceasedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get allergies => $composableBuilder(
      column: $table.allergies, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  $$ClientsTableTableOrderingComposer get clientId {
    final $$ClientsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableTableOrderingComposer(
              $db: $db,
              $table: $db.clientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PatientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get nameOrTag =>
      $composableBuilder(column: $table.nameOrTag, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => column);

  GeneratedColumn<bool> get isApproximateAge => $composableBuilder(
      column: $table.isApproximateAge, builder: (column) => column);

  GeneratedColumn<String> get microchipNumber => $composableBuilder(
      column: $table.microchipNumber, builder: (column) => column);

  GeneratedColumn<String> get earTagId =>
      $composableBuilder(column: $table.earTagId, builder: (column) => column);

  GeneratedColumn<String> get coatColorMarkings => $composableBuilder(
      column: $table.coatColorMarkings, builder: (column) => column);

  GeneratedColumn<double> get currentWeightKg => $composableBuilder(
      column: $table.currentWeightKg, builder: (column) => column);

  GeneratedColumn<DateTime> get weightRecordedAt => $composableBuilder(
      column: $table.weightRecordedAt, builder: (column) => column);

  GeneratedColumn<String> get history =>
      $composableBuilder(column: $table.history, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get deceasedAt => $composableBuilder(
      column: $table.deceasedAt, builder: (column) => column);

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  $$ClientsTableTableAnnotationComposer get clientId {
    final $$ClientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.clientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> clinicalCasesTableRefs<T extends Object>(
      Expression<T> Function($$ClinicalCasesTableTableAnnotationComposer a) f) {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> diagnosesTableRefs<T extends Object>(
      Expression<T> Function($$DiagnosesTableTableAnnotationComposer a) f) {
    final $$DiagnosesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosesTable,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> mediaUploadQueueTableRefs<T extends Object>(
      Expression<T> Function($$MediaUploadQueueTableTableAnnotationComposer a)
          f) {
    final $$MediaUploadQueueTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inventoryMovementLedgerTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryMovementLedgerTableTableAnnotationComposer a)
          f) {
    final $$InventoryMovementLedgerTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PatientsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PatientsTableTable,
    PatientData,
    $$PatientsTableTableFilterComposer,
    $$PatientsTableTableOrderingComposer,
    $$PatientsTableTableAnnotationComposer,
    $$PatientsTableTableCreateCompanionBuilder,
    $$PatientsTableTableUpdateCompanionBuilder,
    (PatientData, $$PatientsTableTableReferences),
    PatientData,
    PrefetchHooks Function(
        {bool clientId,
        bool clinicalCasesTableRefs,
        bool diagnosesTableRefs,
        bool mediaUploadQueueTableRefs,
        bool inventoryMovementLedgerTableRefs})> {
  $$PatientsTableTableTableManager(_$AppDatabase db, $PatientsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> clientId = const Value.absent(),
            Value<String> nameOrTag = const Value.absent(),
            Value<String> species = const Value.absent(),
            Value<String?> breed = const Value.absent(),
            Value<String> gender = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<DateTime?> dateOfBirth = const Value.absent(),
            Value<bool> isApproximateAge = const Value.absent(),
            Value<String?> microchipNumber = const Value.absent(),
            Value<String?> earTagId = const Value.absent(),
            Value<String?> coatColorMarkings = const Value.absent(),
            Value<double?> currentWeightKg = const Value.absent(),
            Value<DateTime?> weightRecordedAt = const Value.absent(),
            Value<String?> history = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> deceasedAt = const Value.absent(),
            Value<String?> allergies = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PatientsTableCompanion(
            id: id,
            tenantId: tenantId,
            clientId: clientId,
            nameOrTag: nameOrTag,
            species: species,
            breed: breed,
            gender: gender,
            age: age,
            dateOfBirth: dateOfBirth,
            isApproximateAge: isApproximateAge,
            microchipNumber: microchipNumber,
            earTagId: earTagId,
            coatColorMarkings: coatColorMarkings,
            currentWeightKg: currentWeightKg,
            weightRecordedAt: weightRecordedAt,
            history: history,
            notes: notes,
            status: status,
            deceasedAt: deceasedAt,
            allergies: allergies,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String clientId,
            required String nameOrTag,
            required String species,
            Value<String?> breed = const Value.absent(),
            Value<String> gender = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<DateTime?> dateOfBirth = const Value.absent(),
            Value<bool> isApproximateAge = const Value.absent(),
            Value<String?> microchipNumber = const Value.absent(),
            Value<String?> earTagId = const Value.absent(),
            Value<String?> coatColorMarkings = const Value.absent(),
            Value<double?> currentWeightKg = const Value.absent(),
            Value<DateTime?> weightRecordedAt = const Value.absent(),
            Value<String?> history = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> deceasedAt = const Value.absent(),
            Value<String?> allergies = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PatientsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            clientId: clientId,
            nameOrTag: nameOrTag,
            species: species,
            breed: breed,
            gender: gender,
            age: age,
            dateOfBirth: dateOfBirth,
            isApproximateAge: isApproximateAge,
            microchipNumber: microchipNumber,
            earTagId: earTagId,
            coatColorMarkings: coatColorMarkings,
            currentWeightKg: currentWeightKg,
            weightRecordedAt: weightRecordedAt,
            history: history,
            notes: notes,
            status: status,
            deceasedAt: deceasedAt,
            allergies: allergies,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PatientsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clientId = false,
              clinicalCasesTableRefs = false,
              diagnosesTableRefs = false,
              mediaUploadQueueTableRefs = false,
              inventoryMovementLedgerTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (clinicalCasesTableRefs) db.clinicalCasesTable,
                if (diagnosesTableRefs) db.diagnosesTable,
                if (mediaUploadQueueTableRefs) db.mediaUploadQueueTable,
                if (inventoryMovementLedgerTableRefs)
                  db.inventoryMovementLedgerTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$PatientsTableTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$PatientsTableTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (clinicalCasesTableRefs)
                    await $_getPrefetchedData<PatientData, $PatientsTableTable,
                            ClinicalCaseData>(
                        currentTable: table,
                        referencedTable: $$PatientsTableTableReferences
                            ._clinicalCasesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PatientsTableTableReferences(db, table, p0)
                                .clinicalCasesTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (diagnosesTableRefs)
                    await $_getPrefetchedData<PatientData, $PatientsTableTable,
                            DiagnosisData>(
                        currentTable: table,
                        referencedTable: $$PatientsTableTableReferences
                            ._diagnosesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PatientsTableTableReferences(db, table, p0)
                                .diagnosesTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (mediaUploadQueueTableRefs)
                    await $_getPrefetchedData<PatientData, $PatientsTableTable,
                            MediaUploadQueueData>(
                        currentTable: table,
                        referencedTable: $$PatientsTableTableReferences
                            ._mediaUploadQueueTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PatientsTableTableReferences(db, table, p0)
                                .mediaUploadQueueTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (inventoryMovementLedgerTableRefs)
                    await $_getPrefetchedData<PatientData, $PatientsTableTable,
                            InventoryMovementLedgerData>(
                        currentTable: table,
                        referencedTable: $$PatientsTableTableReferences
                            ._inventoryMovementLedgerTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PatientsTableTableReferences(db, table, p0)
                                .inventoryMovementLedgerTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PatientsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PatientsTableTable,
    PatientData,
    $$PatientsTableTableFilterComposer,
    $$PatientsTableTableOrderingComposer,
    $$PatientsTableTableAnnotationComposer,
    $$PatientsTableTableCreateCompanionBuilder,
    $$PatientsTableTableUpdateCompanionBuilder,
    (PatientData, $$PatientsTableTableReferences),
    PatientData,
    PrefetchHooks Function(
        {bool clientId,
        bool clinicalCasesTableRefs,
        bool diagnosesTableRefs,
        bool mediaUploadQueueTableRefs,
        bool inventoryMovementLedgerTableRefs})>;
typedef $$ClinicalCasesTableTableCreateCompanionBuilder
    = ClinicalCasesTableCompanion Function({
  required String id,
  required String tenantId,
  required String caseNumber,
  required String patientId,
  required String primaryVeterinarianId,
  Value<String?> primaryVeterinarianName,
  Value<String> assignedVeterinarianIds,
  Value<String> caseType,
  Value<String> status,
  Value<String> priority,
  required String chiefComplaint,
  Value<String?> provisionalDiagnosis,
  Value<String?> finalDiagnosis,
  required DateTime admittedAt,
  Value<DateTime?> dischargedAt,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$ClinicalCasesTableTableUpdateCompanionBuilder
    = ClinicalCasesTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> caseNumber,
  Value<String> patientId,
  Value<String> primaryVeterinarianId,
  Value<String?> primaryVeterinarianName,
  Value<String> assignedVeterinarianIds,
  Value<String> caseType,
  Value<String> status,
  Value<String> priority,
  Value<String> chiefComplaint,
  Value<String?> provisionalDiagnosis,
  Value<String?> finalDiagnosis,
  Value<DateTime> admittedAt,
  Value<DateTime?> dischargedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$ClinicalCasesTableTableReferences extends BaseReferences<
    _$AppDatabase, $ClinicalCasesTableTable, ClinicalCaseData> {
  $$ClinicalCasesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias($_aliasNameGenerator(
          db.clinicalCasesTable.patientId, db.patientsTable.id));

  $$PatientsTableTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableTableManager($_db, $_db.patientsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$VisitsTableTable, List<VisitData>>
      _visitsTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.visitsTable,
              aliasName: $_aliasNameGenerator(
                  db.clinicalCasesTable.id, db.visitsTable.caseId));

  $$VisitsTableTableProcessedTableManager get visitsTableRefs {
    final manager = $$VisitsTableTableTableManager($_db, $_db.visitsTable)
        .filter((f) => f.caseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_visitsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ClinicalProgressNotesTableTable,
      List<ClinicalProgressNoteData>> _clinicalProgressNotesTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.clinicalProgressNotesTable,
          aliasName: $_aliasNameGenerator(
              db.clinicalCasesTable.id, db.clinicalProgressNotesTable.caseId));

  $$ClinicalProgressNotesTableTableProcessedTableManager
      get clinicalProgressNotesTableRefs {
    final manager = $$ClinicalProgressNotesTableTableTableManager(
            $_db, $_db.clinicalProgressNotesTable)
        .filter((f) => f.caseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_clinicalProgressNotesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DoseAdministrationsTableTable,
      List<DoseAdministrationData>> _doseAdministrationsTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.doseAdministrationsTable,
          aliasName: $_aliasNameGenerator(
              db.clinicalCasesTable.id, db.doseAdministrationsTable.caseId));

  $$DoseAdministrationsTableTableProcessedTableManager
      get doseAdministrationsTableRefs {
    final manager = $$DoseAdministrationsTableTableTableManager(
            $_db, $_db.doseAdministrationsTable)
        .filter((f) => f.caseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_doseAdministrationsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DiagnosesTableTable, List<DiagnosisData>>
      _diagnosesTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.diagnosesTable,
              aliasName: $_aliasNameGenerator(
                  db.clinicalCasesTable.id, db.diagnosesTable.caseId));

  $$DiagnosesTableTableProcessedTableManager get diagnosesTableRefs {
    final manager = $$DiagnosesTableTableTableManager($_db, $_db.diagnosesTable)
        .filter((f) => f.caseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_diagnosesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MediaUploadQueueTableTable,
      List<MediaUploadQueueData>> _mediaUploadQueueTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.mediaUploadQueueTable,
          aliasName: $_aliasNameGenerator(
              db.clinicalCasesTable.id, db.mediaUploadQueueTable.caseId));

  $$MediaUploadQueueTableTableProcessedTableManager
      get mediaUploadQueueTableRefs {
    final manager = $$MediaUploadQueueTableTableTableManager(
            $_db, $_db.mediaUploadQueueTable)
        .filter((f) => f.caseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_mediaUploadQueueTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InventoryMovementLedgerTableTable,
      List<InventoryMovementLedgerData>> _inventoryMovementLedgerTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryMovementLedgerTable,
          aliasName: $_aliasNameGenerator(db.clinicalCasesTable.id,
              db.inventoryMovementLedgerTable.clinicalCaseId));

  $$InventoryMovementLedgerTableTableProcessedTableManager
      get inventoryMovementLedgerTableRefs {
    final manager = $$InventoryMovementLedgerTableTableTableManager(
            $_db, $_db.inventoryMovementLedgerTable)
        .filter(
            (f) => f.clinicalCaseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_inventoryMovementLedgerTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClinicalCasesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClinicalCasesTableTable> {
  $$ClinicalCasesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get caseNumber => $composableBuilder(
      column: $table.caseNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get primaryVeterinarianId => $composableBuilder(
      column: $table.primaryVeterinarianId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get primaryVeterinarianName => $composableBuilder(
      column: $table.primaryVeterinarianName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assignedVeterinarianIds => $composableBuilder(
      column: $table.assignedVeterinarianIds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get caseType => $composableBuilder(
      column: $table.caseType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chiefComplaint => $composableBuilder(
      column: $table.chiefComplaint,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get provisionalDiagnosis => $composableBuilder(
      column: $table.provisionalDiagnosis,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get finalDiagnosis => $composableBuilder(
      column: $table.finalDiagnosis,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get admittedAt => $composableBuilder(
      column: $table.admittedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dischargedAt => $composableBuilder(
      column: $table.dischargedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableFilterComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> visitsTableRefs(
      Expression<bool> Function($$VisitsTableTableFilterComposer f) f) {
    final $$VisitsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.caseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableFilterComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> clinicalProgressNotesTableRefs(
      Expression<bool> Function(
              $$ClinicalProgressNotesTableTableFilterComposer f)
          f) {
    final $$ClinicalProgressNotesTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.clinicalProgressNotesTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalProgressNotesTableTableFilterComposer(
                  $db: $db,
                  $table: $db.clinicalProgressNotesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> doseAdministrationsTableRefs(
      Expression<bool> Function($$DoseAdministrationsTableTableFilterComposer f)
          f) {
    final $$DoseAdministrationsTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.doseAdministrationsTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DoseAdministrationsTableTableFilterComposer(
                  $db: $db,
                  $table: $db.doseAdministrationsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> diagnosesTableRefs(
      Expression<bool> Function($$DiagnosesTableTableFilterComposer f) f) {
    final $$DiagnosesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosesTable,
        getReferencedColumn: (t) => t.caseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosesTableTableFilterComposer(
              $db: $db,
              $table: $db.diagnosesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> mediaUploadQueueTableRefs(
      Expression<bool> Function($$MediaUploadQueueTableTableFilterComposer f)
          f) {
    final $$MediaUploadQueueTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableFilterComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> inventoryMovementLedgerTableRefs(
      Expression<bool> Function(
              $$InventoryMovementLedgerTableTableFilterComposer f)
          f) {
    final $$InventoryMovementLedgerTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.clinicalCaseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ClinicalCasesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClinicalCasesTableTable> {
  $$ClinicalCasesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get caseNumber => $composableBuilder(
      column: $table.caseNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get primaryVeterinarianId => $composableBuilder(
      column: $table.primaryVeterinarianId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get primaryVeterinarianName => $composableBuilder(
      column: $table.primaryVeterinarianName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assignedVeterinarianIds => $composableBuilder(
      column: $table.assignedVeterinarianIds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get caseType => $composableBuilder(
      column: $table.caseType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chiefComplaint => $composableBuilder(
      column: $table.chiefComplaint,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get provisionalDiagnosis => $composableBuilder(
      column: $table.provisionalDiagnosis,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get finalDiagnosis => $composableBuilder(
      column: $table.finalDiagnosis,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get admittedAt => $composableBuilder(
      column: $table.admittedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dischargedAt => $composableBuilder(
      column: $table.dischargedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableOrderingComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClinicalCasesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClinicalCasesTableTable> {
  $$ClinicalCasesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get caseNumber => $composableBuilder(
      column: $table.caseNumber, builder: (column) => column);

  GeneratedColumn<String> get primaryVeterinarianId => $composableBuilder(
      column: $table.primaryVeterinarianId, builder: (column) => column);

  GeneratedColumn<String> get primaryVeterinarianName => $composableBuilder(
      column: $table.primaryVeterinarianName, builder: (column) => column);

  GeneratedColumn<String> get assignedVeterinarianIds => $composableBuilder(
      column: $table.assignedVeterinarianIds, builder: (column) => column);

  GeneratedColumn<String> get caseType =>
      $composableBuilder(column: $table.caseType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get chiefComplaint => $composableBuilder(
      column: $table.chiefComplaint, builder: (column) => column);

  GeneratedColumn<String> get provisionalDiagnosis => $composableBuilder(
      column: $table.provisionalDiagnosis, builder: (column) => column);

  GeneratedColumn<String> get finalDiagnosis => $composableBuilder(
      column: $table.finalDiagnosis, builder: (column) => column);

  GeneratedColumn<DateTime> get admittedAt => $composableBuilder(
      column: $table.admittedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get dischargedAt => $composableBuilder(
      column: $table.dischargedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> visitsTableRefs<T extends Object>(
      Expression<T> Function($$VisitsTableTableAnnotationComposer a) f) {
    final $$VisitsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.caseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> clinicalProgressNotesTableRefs<T extends Object>(
      Expression<T> Function(
              $$ClinicalProgressNotesTableTableAnnotationComposer a)
          f) {
    final $$ClinicalProgressNotesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.clinicalProgressNotesTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalProgressNotesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalProgressNotesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> doseAdministrationsTableRefs<T extends Object>(
      Expression<T> Function(
              $$DoseAdministrationsTableTableAnnotationComposer a)
          f) {
    final $$DoseAdministrationsTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.doseAdministrationsTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DoseAdministrationsTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.doseAdministrationsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> diagnosesTableRefs<T extends Object>(
      Expression<T> Function($$DiagnosesTableTableAnnotationComposer a) f) {
    final $$DiagnosesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosesTable,
        getReferencedColumn: (t) => t.caseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> mediaUploadQueueTableRefs<T extends Object>(
      Expression<T> Function($$MediaUploadQueueTableTableAnnotationComposer a)
          f) {
    final $$MediaUploadQueueTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.caseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inventoryMovementLedgerTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryMovementLedgerTableTableAnnotationComposer a)
          f) {
    final $$InventoryMovementLedgerTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.clinicalCaseId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ClinicalCasesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClinicalCasesTableTable,
    ClinicalCaseData,
    $$ClinicalCasesTableTableFilterComposer,
    $$ClinicalCasesTableTableOrderingComposer,
    $$ClinicalCasesTableTableAnnotationComposer,
    $$ClinicalCasesTableTableCreateCompanionBuilder,
    $$ClinicalCasesTableTableUpdateCompanionBuilder,
    (ClinicalCaseData, $$ClinicalCasesTableTableReferences),
    ClinicalCaseData,
    PrefetchHooks Function(
        {bool patientId,
        bool visitsTableRefs,
        bool clinicalProgressNotesTableRefs,
        bool doseAdministrationsTableRefs,
        bool diagnosesTableRefs,
        bool mediaUploadQueueTableRefs,
        bool inventoryMovementLedgerTableRefs})> {
  $$ClinicalCasesTableTableTableManager(
      _$AppDatabase db, $ClinicalCasesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClinicalCasesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClinicalCasesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClinicalCasesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> caseNumber = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> primaryVeterinarianId = const Value.absent(),
            Value<String?> primaryVeterinarianName = const Value.absent(),
            Value<String> assignedVeterinarianIds = const Value.absent(),
            Value<String> caseType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> priority = const Value.absent(),
            Value<String> chiefComplaint = const Value.absent(),
            Value<String?> provisionalDiagnosis = const Value.absent(),
            Value<String?> finalDiagnosis = const Value.absent(),
            Value<DateTime> admittedAt = const Value.absent(),
            Value<DateTime?> dischargedAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClinicalCasesTableCompanion(
            id: id,
            tenantId: tenantId,
            caseNumber: caseNumber,
            patientId: patientId,
            primaryVeterinarianId: primaryVeterinarianId,
            primaryVeterinarianName: primaryVeterinarianName,
            assignedVeterinarianIds: assignedVeterinarianIds,
            caseType: caseType,
            status: status,
            priority: priority,
            chiefComplaint: chiefComplaint,
            provisionalDiagnosis: provisionalDiagnosis,
            finalDiagnosis: finalDiagnosis,
            admittedAt: admittedAt,
            dischargedAt: dischargedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String caseNumber,
            required String patientId,
            required String primaryVeterinarianId,
            Value<String?> primaryVeterinarianName = const Value.absent(),
            Value<String> assignedVeterinarianIds = const Value.absent(),
            Value<String> caseType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> priority = const Value.absent(),
            required String chiefComplaint,
            Value<String?> provisionalDiagnosis = const Value.absent(),
            Value<String?> finalDiagnosis = const Value.absent(),
            required DateTime admittedAt,
            Value<DateTime?> dischargedAt = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClinicalCasesTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            caseNumber: caseNumber,
            patientId: patientId,
            primaryVeterinarianId: primaryVeterinarianId,
            primaryVeterinarianName: primaryVeterinarianName,
            assignedVeterinarianIds: assignedVeterinarianIds,
            caseType: caseType,
            status: status,
            priority: priority,
            chiefComplaint: chiefComplaint,
            provisionalDiagnosis: provisionalDiagnosis,
            finalDiagnosis: finalDiagnosis,
            admittedAt: admittedAt,
            dischargedAt: dischargedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClinicalCasesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {patientId = false,
              visitsTableRefs = false,
              clinicalProgressNotesTableRefs = false,
              doseAdministrationsTableRefs = false,
              diagnosesTableRefs = false,
              mediaUploadQueueTableRefs = false,
              inventoryMovementLedgerTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (visitsTableRefs) db.visitsTable,
                if (clinicalProgressNotesTableRefs)
                  db.clinicalProgressNotesTable,
                if (doseAdministrationsTableRefs) db.doseAdministrationsTable,
                if (diagnosesTableRefs) db.diagnosesTable,
                if (mediaUploadQueueTableRefs) db.mediaUploadQueueTable,
                if (inventoryMovementLedgerTableRefs)
                  db.inventoryMovementLedgerTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$ClinicalCasesTableTableReferences._patientIdTable(db),
                    referencedColumn: $$ClinicalCasesTableTableReferences
                        ._patientIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (visitsTableRefs)
                    await $_getPrefetchedData<ClinicalCaseData,
                            $ClinicalCasesTableTable, VisitData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._visitsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .visitsTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.caseId == item.id),
                        typedResults: items),
                  if (clinicalProgressNotesTableRefs)
                    await $_getPrefetchedData<ClinicalCaseData,
                            $ClinicalCasesTableTable, ClinicalProgressNoteData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._clinicalProgressNotesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .clinicalProgressNotesTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.caseId == item.id),
                        typedResults: items),
                  if (doseAdministrationsTableRefs)
                    await $_getPrefetchedData<ClinicalCaseData,
                            $ClinicalCasesTableTable, DoseAdministrationData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._doseAdministrationsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .doseAdministrationsTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.caseId == item.id),
                        typedResults: items),
                  if (diagnosesTableRefs)
                    await $_getPrefetchedData<ClinicalCaseData,
                            $ClinicalCasesTableTable, DiagnosisData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._diagnosesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .diagnosesTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.caseId == item.id),
                        typedResults: items),
                  if (mediaUploadQueueTableRefs)
                    await $_getPrefetchedData<ClinicalCaseData,
                            $ClinicalCasesTableTable, MediaUploadQueueData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._mediaUploadQueueTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .mediaUploadQueueTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.caseId == item.id),
                        typedResults: items),
                  if (inventoryMovementLedgerTableRefs)
                    await $_getPrefetchedData<
                            ClinicalCaseData,
                            $ClinicalCasesTableTable,
                            InventoryMovementLedgerData>(
                        currentTable: table,
                        referencedTable: $$ClinicalCasesTableTableReferences
                            ._inventoryMovementLedgerTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClinicalCasesTableTableReferences(db, table, p0)
                                .inventoryMovementLedgerTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clinicalCaseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ClinicalCasesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClinicalCasesTableTable,
    ClinicalCaseData,
    $$ClinicalCasesTableTableFilterComposer,
    $$ClinicalCasesTableTableOrderingComposer,
    $$ClinicalCasesTableTableAnnotationComposer,
    $$ClinicalCasesTableTableCreateCompanionBuilder,
    $$ClinicalCasesTableTableUpdateCompanionBuilder,
    (ClinicalCaseData, $$ClinicalCasesTableTableReferences),
    ClinicalCaseData,
    PrefetchHooks Function(
        {bool patientId,
        bool visitsTableRefs,
        bool clinicalProgressNotesTableRefs,
        bool doseAdministrationsTableRefs,
        bool diagnosesTableRefs,
        bool mediaUploadQueueTableRefs,
        bool inventoryMovementLedgerTableRefs})>;
typedef $$VisitsTableTableCreateCompanionBuilder = VisitsTableCompanion
    Function({
  required String id,
  required String tenantId,
  required String caseId,
  required String patientId,
  required String veterinarianId,
  required String veterinarianName,
  required String title,
  Value<String> visitType,
  Value<String> status,
  Value<bool> isSigned,
  Value<DateTime?> signedAt,
  Value<String?> signedBy,
  required DateTime visitDate,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$VisitsTableTableUpdateCompanionBuilder = VisitsTableCompanion
    Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> caseId,
  Value<String> patientId,
  Value<String> veterinarianId,
  Value<String> veterinarianName,
  Value<String> title,
  Value<String> visitType,
  Value<String> status,
  Value<bool> isSigned,
  Value<DateTime?> signedAt,
  Value<String?> signedBy,
  Value<DateTime> visitDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

final class $$VisitsTableTableReferences
    extends BaseReferences<_$AppDatabase, $VisitsTableTable, VisitData> {
  $$VisitsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClinicalCasesTableTable _caseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.visitsTable.caseId, db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager get caseId {
    final $_column = $_itemColumn<String>('case_id')!;

    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ClinicalProgressNotesTableTable,
      List<ClinicalProgressNoteData>> _clinicalProgressNotesTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.clinicalProgressNotesTable,
          aliasName: $_aliasNameGenerator(
              db.visitsTable.id, db.clinicalProgressNotesTable.visitId));

  $$ClinicalProgressNotesTableTableProcessedTableManager
      get clinicalProgressNotesTableRefs {
    final manager = $$ClinicalProgressNotesTableTableTableManager(
            $_db, $_db.clinicalProgressNotesTable)
        .filter((f) => f.visitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_clinicalProgressNotesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DoseAdministrationsTableTable,
      List<DoseAdministrationData>> _doseAdministrationsTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.doseAdministrationsTable,
          aliasName: $_aliasNameGenerator(
              db.visitsTable.id, db.doseAdministrationsTable.visitId));

  $$DoseAdministrationsTableTableProcessedTableManager
      get doseAdministrationsTableRefs {
    final manager = $$DoseAdministrationsTableTableTableManager(
            $_db, $_db.doseAdministrationsTable)
        .filter((f) => f.visitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_doseAdministrationsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MediaUploadQueueTableTable,
      List<MediaUploadQueueData>> _mediaUploadQueueTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.mediaUploadQueueTable,
          aliasName: $_aliasNameGenerator(
              db.visitsTable.id, db.mediaUploadQueueTable.visitId));

  $$MediaUploadQueueTableTableProcessedTableManager
      get mediaUploadQueueTableRefs {
    final manager = $$MediaUploadQueueTableTableTableManager(
            $_db, $_db.mediaUploadQueueTable)
        .filter((f) => f.visitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_mediaUploadQueueTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VisitsTableTableFilterComposer
    extends Composer<_$AppDatabase, $VisitsTableTable> {
  $$VisitsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get visitType => $composableBuilder(
      column: $table.visitType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSigned => $composableBuilder(
      column: $table.isSigned, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get signedAt => $composableBuilder(
      column: $table.signedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get signedBy => $composableBuilder(
      column: $table.signedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get visitDate => $composableBuilder(
      column: $table.visitDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  $$ClinicalCasesTableTableFilterComposer get caseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> clinicalProgressNotesTableRefs(
      Expression<bool> Function(
              $$ClinicalProgressNotesTableTableFilterComposer f)
          f) {
    final $$ClinicalProgressNotesTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.clinicalProgressNotesTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalProgressNotesTableTableFilterComposer(
                  $db: $db,
                  $table: $db.clinicalProgressNotesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> doseAdministrationsTableRefs(
      Expression<bool> Function($$DoseAdministrationsTableTableFilterComposer f)
          f) {
    final $$DoseAdministrationsTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.doseAdministrationsTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DoseAdministrationsTableTableFilterComposer(
                  $db: $db,
                  $table: $db.doseAdministrationsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> mediaUploadQueueTableRefs(
      Expression<bool> Function($$MediaUploadQueueTableTableFilterComposer f)
          f) {
    final $$MediaUploadQueueTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableFilterComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$VisitsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitsTableTable> {
  $$VisitsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get visitType => $composableBuilder(
      column: $table.visitType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSigned => $composableBuilder(
      column: $table.isSigned, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get signedAt => $composableBuilder(
      column: $table.signedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get signedBy => $composableBuilder(
      column: $table.signedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get visitDate => $composableBuilder(
      column: $table.visitDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  $$ClinicalCasesTableTableOrderingComposer get caseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$VisitsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitsTableTable> {
  $$VisitsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId, builder: (column) => column);

  GeneratedColumn<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get visitType =>
      $composableBuilder(column: $table.visitType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isSigned =>
      $composableBuilder(column: $table.isSigned, builder: (column) => column);

  GeneratedColumn<DateTime> get signedAt =>
      $composableBuilder(column: $table.signedAt, builder: (column) => column);

  GeneratedColumn<String> get signedBy =>
      $composableBuilder(column: $table.signedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get visitDate =>
      $composableBuilder(column: $table.visitDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  $$ClinicalCasesTableTableAnnotationComposer get caseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.caseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> clinicalProgressNotesTableRefs<T extends Object>(
      Expression<T> Function(
              $$ClinicalProgressNotesTableTableAnnotationComposer a)
          f) {
    final $$ClinicalProgressNotesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.clinicalProgressNotesTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalProgressNotesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalProgressNotesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> doseAdministrationsTableRefs<T extends Object>(
      Expression<T> Function(
              $$DoseAdministrationsTableTableAnnotationComposer a)
          f) {
    final $$DoseAdministrationsTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.doseAdministrationsTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DoseAdministrationsTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.doseAdministrationsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> mediaUploadQueueTableRefs<T extends Object>(
      Expression<T> Function($$MediaUploadQueueTableTableAnnotationComposer a)
          f) {
    final $$MediaUploadQueueTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.mediaUploadQueueTable,
            getReferencedColumn: (t) => t.visitId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MediaUploadQueueTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.mediaUploadQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$VisitsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VisitsTableTable,
    VisitData,
    $$VisitsTableTableFilterComposer,
    $$VisitsTableTableOrderingComposer,
    $$VisitsTableTableAnnotationComposer,
    $$VisitsTableTableCreateCompanionBuilder,
    $$VisitsTableTableUpdateCompanionBuilder,
    (VisitData, $$VisitsTableTableReferences),
    VisitData,
    PrefetchHooks Function(
        {bool caseId,
        bool clinicalProgressNotesTableRefs,
        bool doseAdministrationsTableRefs,
        bool mediaUploadQueueTableRefs})> {
  $$VisitsTableTableTableManager(_$AppDatabase db, $VisitsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> caseId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> veterinarianId = const Value.absent(),
            Value<String> veterinarianName = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> visitType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> isSigned = const Value.absent(),
            Value<DateTime?> signedAt = const Value.absent(),
            Value<String?> signedBy = const Value.absent(),
            Value<DateTime> visitDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VisitsTableCompanion(
            id: id,
            tenantId: tenantId,
            caseId: caseId,
            patientId: patientId,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            title: title,
            visitType: visitType,
            status: status,
            isSigned: isSigned,
            signedAt: signedAt,
            signedBy: signedBy,
            visitDate: visitDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String caseId,
            required String patientId,
            required String veterinarianId,
            required String veterinarianName,
            required String title,
            Value<String> visitType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> isSigned = const Value.absent(),
            Value<DateTime?> signedAt = const Value.absent(),
            Value<String?> signedBy = const Value.absent(),
            required DateTime visitDate,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VisitsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            caseId: caseId,
            patientId: patientId,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            title: title,
            visitType: visitType,
            status: status,
            isSigned: isSigned,
            signedAt: signedAt,
            signedBy: signedBy,
            visitDate: visitDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$VisitsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {caseId = false,
              clinicalProgressNotesTableRefs = false,
              doseAdministrationsTableRefs = false,
              mediaUploadQueueTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (clinicalProgressNotesTableRefs)
                  db.clinicalProgressNotesTable,
                if (doseAdministrationsTableRefs) db.doseAdministrationsTable,
                if (mediaUploadQueueTableRefs) db.mediaUploadQueueTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (caseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.caseId,
                    referencedTable:
                        $$VisitsTableTableReferences._caseIdTable(db),
                    referencedColumn:
                        $$VisitsTableTableReferences._caseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (clinicalProgressNotesTableRefs)
                    await $_getPrefetchedData<VisitData, $VisitsTableTable,
                            ClinicalProgressNoteData>(
                        currentTable: table,
                        referencedTable: $$VisitsTableTableReferences
                            ._clinicalProgressNotesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VisitsTableTableReferences(db, table, p0)
                                .clinicalProgressNotesTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.visitId == item.id),
                        typedResults: items),
                  if (doseAdministrationsTableRefs)
                    await $_getPrefetchedData<VisitData, $VisitsTableTable,
                            DoseAdministrationData>(
                        currentTable: table,
                        referencedTable: $$VisitsTableTableReferences
                            ._doseAdministrationsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VisitsTableTableReferences(db, table, p0)
                                .doseAdministrationsTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.visitId == item.id),
                        typedResults: items),
                  if (mediaUploadQueueTableRefs)
                    await $_getPrefetchedData<VisitData, $VisitsTableTable,
                            MediaUploadQueueData>(
                        currentTable: table,
                        referencedTable: $$VisitsTableTableReferences
                            ._mediaUploadQueueTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VisitsTableTableReferences(db, table, p0)
                                .mediaUploadQueueTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.visitId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VisitsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VisitsTableTable,
    VisitData,
    $$VisitsTableTableFilterComposer,
    $$VisitsTableTableOrderingComposer,
    $$VisitsTableTableAnnotationComposer,
    $$VisitsTableTableCreateCompanionBuilder,
    $$VisitsTableTableUpdateCompanionBuilder,
    (VisitData, $$VisitsTableTableReferences),
    VisitData,
    PrefetchHooks Function(
        {bool caseId,
        bool clinicalProgressNotesTableRefs,
        bool doseAdministrationsTableRefs,
        bool mediaUploadQueueTableRefs})>;
typedef $$ClinicalProgressNotesTableTableCreateCompanionBuilder
    = ClinicalProgressNotesTableCompanion Function({
  required String id,
  required String caseId,
  Value<String?> visitId,
  required String patientId,
  required String veterinarianId,
  required String veterinarianName,
  Value<String> noteType,
  Value<String?> subjective,
  Value<String?> objective,
  Value<String?> assessment,
  Value<String?> plan,
  Value<double?> temperatureCelsius,
  Value<int?> heartRateBpm,
  Value<int?> respiratoryRateBpm,
  Value<int?> bodyConditionScore,
  Value<int?> painScore,
  Value<String?> mucousMembrane,
  Value<double?> crtSeconds,
  Value<String?> generalAttitude,
  Value<String?> appetite,
  Value<String?> examFindings,
  required DateTime recordedAt,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$ClinicalProgressNotesTableTableUpdateCompanionBuilder
    = ClinicalProgressNotesTableCompanion Function({
  Value<String> id,
  Value<String> caseId,
  Value<String?> visitId,
  Value<String> patientId,
  Value<String> veterinarianId,
  Value<String> veterinarianName,
  Value<String> noteType,
  Value<String?> subjective,
  Value<String?> objective,
  Value<String?> assessment,
  Value<String?> plan,
  Value<double?> temperatureCelsius,
  Value<int?> heartRateBpm,
  Value<int?> respiratoryRateBpm,
  Value<int?> bodyConditionScore,
  Value<int?> painScore,
  Value<String?> mucousMembrane,
  Value<double?> crtSeconds,
  Value<String?> generalAttitude,
  Value<String?> appetite,
  Value<String?> examFindings,
  Value<DateTime> recordedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

final class $$ClinicalProgressNotesTableTableReferences extends BaseReferences<
    _$AppDatabase, $ClinicalProgressNotesTableTable, ClinicalProgressNoteData> {
  $$ClinicalProgressNotesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClinicalCasesTableTable _caseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.clinicalProgressNotesTable.caseId, db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager get caseId {
    final $_column = $_itemColumn<String>('case_id')!;

    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $VisitsTableTable _visitIdTable(_$AppDatabase db) =>
      db.visitsTable.createAlias($_aliasNameGenerator(
          db.clinicalProgressNotesTable.visitId, db.visitsTable.id));

  $$VisitsTableTableProcessedTableManager? get visitId {
    final $_column = $_itemColumn<String>('visit_id');
    if ($_column == null) return null;
    final manager = $$VisitsTableTableTableManager($_db, $_db.visitsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_visitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ClinicalProgressNotesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClinicalProgressNotesTableTable> {
  $$ClinicalProgressNotesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get noteType => $composableBuilder(
      column: $table.noteType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subjective => $composableBuilder(
      column: $table.subjective, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get objective => $composableBuilder(
      column: $table.objective, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assessment => $composableBuilder(
      column: $table.assessment, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get plan => $composableBuilder(
      column: $table.plan, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get temperatureCelsius => $composableBuilder(
      column: $table.temperatureCelsius,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get heartRateBpm => $composableBuilder(
      column: $table.heartRateBpm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get respiratoryRateBpm => $composableBuilder(
      column: $table.respiratoryRateBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bodyConditionScore => $composableBuilder(
      column: $table.bodyConditionScore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get painScore => $composableBuilder(
      column: $table.painScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mucousMembrane => $composableBuilder(
      column: $table.mucousMembrane,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get crtSeconds => $composableBuilder(
      column: $table.crtSeconds, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get generalAttitude => $composableBuilder(
      column: $table.generalAttitude,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get appetite => $composableBuilder(
      column: $table.appetite, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get examFindings => $composableBuilder(
      column: $table.examFindings, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  $$ClinicalCasesTableTableFilterComposer get caseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$VisitsTableTableFilterComposer get visitId {
    final $$VisitsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableFilterComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClinicalProgressNotesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClinicalProgressNotesTableTable> {
  $$ClinicalProgressNotesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get noteType => $composableBuilder(
      column: $table.noteType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subjective => $composableBuilder(
      column: $table.subjective, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get objective => $composableBuilder(
      column: $table.objective, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assessment => $composableBuilder(
      column: $table.assessment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get plan => $composableBuilder(
      column: $table.plan, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get temperatureCelsius => $composableBuilder(
      column: $table.temperatureCelsius,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get heartRateBpm => $composableBuilder(
      column: $table.heartRateBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get respiratoryRateBpm => $composableBuilder(
      column: $table.respiratoryRateBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bodyConditionScore => $composableBuilder(
      column: $table.bodyConditionScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get painScore => $composableBuilder(
      column: $table.painScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mucousMembrane => $composableBuilder(
      column: $table.mucousMembrane,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get crtSeconds => $composableBuilder(
      column: $table.crtSeconds, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get generalAttitude => $composableBuilder(
      column: $table.generalAttitude,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get appetite => $composableBuilder(
      column: $table.appetite, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get examFindings => $composableBuilder(
      column: $table.examFindings,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  $$ClinicalCasesTableTableOrderingComposer get caseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$VisitsTableTableOrderingComposer get visitId {
    final $$VisitsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableOrderingComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClinicalProgressNotesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClinicalProgressNotesTableTable> {
  $$ClinicalProgressNotesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId, builder: (column) => column);

  GeneratedColumn<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName, builder: (column) => column);

  GeneratedColumn<String> get noteType =>
      $composableBuilder(column: $table.noteType, builder: (column) => column);

  GeneratedColumn<String> get subjective => $composableBuilder(
      column: $table.subjective, builder: (column) => column);

  GeneratedColumn<String> get objective =>
      $composableBuilder(column: $table.objective, builder: (column) => column);

  GeneratedColumn<String> get assessment => $composableBuilder(
      column: $table.assessment, builder: (column) => column);

  GeneratedColumn<String> get plan =>
      $composableBuilder(column: $table.plan, builder: (column) => column);

  GeneratedColumn<double> get temperatureCelsius => $composableBuilder(
      column: $table.temperatureCelsius, builder: (column) => column);

  GeneratedColumn<int> get heartRateBpm => $composableBuilder(
      column: $table.heartRateBpm, builder: (column) => column);

  GeneratedColumn<int> get respiratoryRateBpm => $composableBuilder(
      column: $table.respiratoryRateBpm, builder: (column) => column);

  GeneratedColumn<int> get bodyConditionScore => $composableBuilder(
      column: $table.bodyConditionScore, builder: (column) => column);

  GeneratedColumn<int> get painScore =>
      $composableBuilder(column: $table.painScore, builder: (column) => column);

  GeneratedColumn<String> get mucousMembrane => $composableBuilder(
      column: $table.mucousMembrane, builder: (column) => column);

  GeneratedColumn<double> get crtSeconds => $composableBuilder(
      column: $table.crtSeconds, builder: (column) => column);

  GeneratedColumn<String> get generalAttitude => $composableBuilder(
      column: $table.generalAttitude, builder: (column) => column);

  GeneratedColumn<String> get appetite =>
      $composableBuilder(column: $table.appetite, builder: (column) => column);

  GeneratedColumn<String> get examFindings => $composableBuilder(
      column: $table.examFindings, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  $$ClinicalCasesTableTableAnnotationComposer get caseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.caseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$VisitsTableTableAnnotationComposer get visitId {
    final $$VisitsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClinicalProgressNotesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClinicalProgressNotesTableTable,
    ClinicalProgressNoteData,
    $$ClinicalProgressNotesTableTableFilterComposer,
    $$ClinicalProgressNotesTableTableOrderingComposer,
    $$ClinicalProgressNotesTableTableAnnotationComposer,
    $$ClinicalProgressNotesTableTableCreateCompanionBuilder,
    $$ClinicalProgressNotesTableTableUpdateCompanionBuilder,
    (ClinicalProgressNoteData, $$ClinicalProgressNotesTableTableReferences),
    ClinicalProgressNoteData,
    PrefetchHooks Function({bool caseId, bool visitId})> {
  $$ClinicalProgressNotesTableTableTableManager(
      _$AppDatabase db, $ClinicalProgressNotesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClinicalProgressNotesTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ClinicalProgressNotesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClinicalProgressNotesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> caseId = const Value.absent(),
            Value<String?> visitId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> veterinarianId = const Value.absent(),
            Value<String> veterinarianName = const Value.absent(),
            Value<String> noteType = const Value.absent(),
            Value<String?> subjective = const Value.absent(),
            Value<String?> objective = const Value.absent(),
            Value<String?> assessment = const Value.absent(),
            Value<String?> plan = const Value.absent(),
            Value<double?> temperatureCelsius = const Value.absent(),
            Value<int?> heartRateBpm = const Value.absent(),
            Value<int?> respiratoryRateBpm = const Value.absent(),
            Value<int?> bodyConditionScore = const Value.absent(),
            Value<int?> painScore = const Value.absent(),
            Value<String?> mucousMembrane = const Value.absent(),
            Value<double?> crtSeconds = const Value.absent(),
            Value<String?> generalAttitude = const Value.absent(),
            Value<String?> appetite = const Value.absent(),
            Value<String?> examFindings = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClinicalProgressNotesTableCompanion(
            id: id,
            caseId: caseId,
            visitId: visitId,
            patientId: patientId,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            noteType: noteType,
            subjective: subjective,
            objective: objective,
            assessment: assessment,
            plan: plan,
            temperatureCelsius: temperatureCelsius,
            heartRateBpm: heartRateBpm,
            respiratoryRateBpm: respiratoryRateBpm,
            bodyConditionScore: bodyConditionScore,
            painScore: painScore,
            mucousMembrane: mucousMembrane,
            crtSeconds: crtSeconds,
            generalAttitude: generalAttitude,
            appetite: appetite,
            examFindings: examFindings,
            recordedAt: recordedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String caseId,
            Value<String?> visitId = const Value.absent(),
            required String patientId,
            required String veterinarianId,
            required String veterinarianName,
            Value<String> noteType = const Value.absent(),
            Value<String?> subjective = const Value.absent(),
            Value<String?> objective = const Value.absent(),
            Value<String?> assessment = const Value.absent(),
            Value<String?> plan = const Value.absent(),
            Value<double?> temperatureCelsius = const Value.absent(),
            Value<int?> heartRateBpm = const Value.absent(),
            Value<int?> respiratoryRateBpm = const Value.absent(),
            Value<int?> bodyConditionScore = const Value.absent(),
            Value<int?> painScore = const Value.absent(),
            Value<String?> mucousMembrane = const Value.absent(),
            Value<double?> crtSeconds = const Value.absent(),
            Value<String?> generalAttitude = const Value.absent(),
            Value<String?> appetite = const Value.absent(),
            Value<String?> examFindings = const Value.absent(),
            required DateTime recordedAt,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClinicalProgressNotesTableCompanion.insert(
            id: id,
            caseId: caseId,
            visitId: visitId,
            patientId: patientId,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            noteType: noteType,
            subjective: subjective,
            objective: objective,
            assessment: assessment,
            plan: plan,
            temperatureCelsius: temperatureCelsius,
            heartRateBpm: heartRateBpm,
            respiratoryRateBpm: respiratoryRateBpm,
            bodyConditionScore: bodyConditionScore,
            painScore: painScore,
            mucousMembrane: mucousMembrane,
            crtSeconds: crtSeconds,
            generalAttitude: generalAttitude,
            appetite: appetite,
            examFindings: examFindings,
            recordedAt: recordedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClinicalProgressNotesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({caseId = false, visitId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (caseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.caseId,
                    referencedTable: $$ClinicalProgressNotesTableTableReferences
                        ._caseIdTable(db),
                    referencedColumn:
                        $$ClinicalProgressNotesTableTableReferences
                            ._caseIdTable(db)
                            .id,
                  ) as T;
                }
                if (visitId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.visitId,
                    referencedTable: $$ClinicalProgressNotesTableTableReferences
                        ._visitIdTable(db),
                    referencedColumn:
                        $$ClinicalProgressNotesTableTableReferences
                            ._visitIdTable(db)
                            .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ClinicalProgressNotesTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ClinicalProgressNotesTableTable,
        ClinicalProgressNoteData,
        $$ClinicalProgressNotesTableTableFilterComposer,
        $$ClinicalProgressNotesTableTableOrderingComposer,
        $$ClinicalProgressNotesTableTableAnnotationComposer,
        $$ClinicalProgressNotesTableTableCreateCompanionBuilder,
        $$ClinicalProgressNotesTableTableUpdateCompanionBuilder,
        (ClinicalProgressNoteData, $$ClinicalProgressNotesTableTableReferences),
        ClinicalProgressNoteData,
        PrefetchHooks Function({bool caseId, bool visitId})>;
typedef $$DoseAdministrationsTableTableCreateCompanionBuilder
    = DoseAdministrationsTableCompanion Function({
  required String id,
  required String tenantId,
  required String visitId,
  required String caseId,
  required String patientId,
  Value<String?> productId,
  required String medicineName,
  required String doseQuantity,
  required String unit,
  required String route,
  Value<String?> clinicalNotes,
  required String veterinarianId,
  required String veterinarianName,
  required DateTime administeredAt,
  required DateTime createdAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$DoseAdministrationsTableTableUpdateCompanionBuilder
    = DoseAdministrationsTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> visitId,
  Value<String> caseId,
  Value<String> patientId,
  Value<String?> productId,
  Value<String> medicineName,
  Value<String> doseQuantity,
  Value<String> unit,
  Value<String> route,
  Value<String?> clinicalNotes,
  Value<String> veterinarianId,
  Value<String> veterinarianName,
  Value<DateTime> administeredAt,
  Value<DateTime> createdAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

final class $$DoseAdministrationsTableTableReferences extends BaseReferences<
    _$AppDatabase, $DoseAdministrationsTableTable, DoseAdministrationData> {
  $$DoseAdministrationsTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $VisitsTableTable _visitIdTable(_$AppDatabase db) =>
      db.visitsTable.createAlias($_aliasNameGenerator(
          db.doseAdministrationsTable.visitId, db.visitsTable.id));

  $$VisitsTableTableProcessedTableManager get visitId {
    final $_column = $_itemColumn<String>('visit_id')!;

    final manager = $$VisitsTableTableTableManager($_db, $_db.visitsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_visitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ClinicalCasesTableTable _caseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.doseAdministrationsTable.caseId, db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager get caseId {
    final $_column = $_itemColumn<String>('case_id')!;

    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DoseAdministrationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DoseAdministrationsTableTable> {
  $$DoseAdministrationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicineName => $composableBuilder(
      column: $table.medicineName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get route => $composableBuilder(
      column: $table.route, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clinicalNotes => $composableBuilder(
      column: $table.clinicalNotes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get administeredAt => $composableBuilder(
      column: $table.administeredAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  $$VisitsTableTableFilterComposer get visitId {
    final $$VisitsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableFilterComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableFilterComposer get caseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoseAdministrationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseAdministrationsTableTable> {
  $$DoseAdministrationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicineName => $composableBuilder(
      column: $table.medicineName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get route => $composableBuilder(
      column: $table.route, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clinicalNotes => $composableBuilder(
      column: $table.clinicalNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get administeredAt => $composableBuilder(
      column: $table.administeredAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  $$VisitsTableTableOrderingComposer get visitId {
    final $$VisitsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableOrderingComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableOrderingComposer get caseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoseAdministrationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseAdministrationsTableTable> {
  $$DoseAdministrationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get medicineName => $composableBuilder(
      column: $table.medicineName, builder: (column) => column);

  GeneratedColumn<String> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get clinicalNotes => $composableBuilder(
      column: $table.clinicalNotes, builder: (column) => column);

  GeneratedColumn<String> get veterinarianId => $composableBuilder(
      column: $table.veterinarianId, builder: (column) => column);

  GeneratedColumn<String> get veterinarianName => $composableBuilder(
      column: $table.veterinarianName, builder: (column) => column);

  GeneratedColumn<DateTime> get administeredAt => $composableBuilder(
      column: $table.administeredAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  $$VisitsTableTableAnnotationComposer get visitId {
    final $$VisitsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableAnnotationComposer get caseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.caseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DoseAdministrationsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DoseAdministrationsTableTable,
    DoseAdministrationData,
    $$DoseAdministrationsTableTableFilterComposer,
    $$DoseAdministrationsTableTableOrderingComposer,
    $$DoseAdministrationsTableTableAnnotationComposer,
    $$DoseAdministrationsTableTableCreateCompanionBuilder,
    $$DoseAdministrationsTableTableUpdateCompanionBuilder,
    (DoseAdministrationData, $$DoseAdministrationsTableTableReferences),
    DoseAdministrationData,
    PrefetchHooks Function({bool visitId, bool caseId})> {
  $$DoseAdministrationsTableTableTableManager(
      _$AppDatabase db, $DoseAdministrationsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseAdministrationsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseAdministrationsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseAdministrationsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> visitId = const Value.absent(),
            Value<String> caseId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String?> productId = const Value.absent(),
            Value<String> medicineName = const Value.absent(),
            Value<String> doseQuantity = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<String> route = const Value.absent(),
            Value<String?> clinicalNotes = const Value.absent(),
            Value<String> veterinarianId = const Value.absent(),
            Value<String> veterinarianName = const Value.absent(),
            Value<DateTime> administeredAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoseAdministrationsTableCompanion(
            id: id,
            tenantId: tenantId,
            visitId: visitId,
            caseId: caseId,
            patientId: patientId,
            productId: productId,
            medicineName: medicineName,
            doseQuantity: doseQuantity,
            unit: unit,
            route: route,
            clinicalNotes: clinicalNotes,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            administeredAt: administeredAt,
            createdAt: createdAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String visitId,
            required String caseId,
            required String patientId,
            Value<String?> productId = const Value.absent(),
            required String medicineName,
            required String doseQuantity,
            required String unit,
            required String route,
            Value<String?> clinicalNotes = const Value.absent(),
            required String veterinarianId,
            required String veterinarianName,
            required DateTime administeredAt,
            required DateTime createdAt,
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoseAdministrationsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            visitId: visitId,
            caseId: caseId,
            patientId: patientId,
            productId: productId,
            medicineName: medicineName,
            doseQuantity: doseQuantity,
            unit: unit,
            route: route,
            clinicalNotes: clinicalNotes,
            veterinarianId: veterinarianId,
            veterinarianName: veterinarianName,
            administeredAt: administeredAt,
            createdAt: createdAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DoseAdministrationsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({visitId = false, caseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (visitId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.visitId,
                    referencedTable: $$DoseAdministrationsTableTableReferences
                        ._visitIdTable(db),
                    referencedColumn: $$DoseAdministrationsTableTableReferences
                        ._visitIdTable(db)
                        .id,
                  ) as T;
                }
                if (caseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.caseId,
                    referencedTable: $$DoseAdministrationsTableTableReferences
                        ._caseIdTable(db),
                    referencedColumn: $$DoseAdministrationsTableTableReferences
                        ._caseIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DoseAdministrationsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DoseAdministrationsTableTable,
        DoseAdministrationData,
        $$DoseAdministrationsTableTableFilterComposer,
        $$DoseAdministrationsTableTableOrderingComposer,
        $$DoseAdministrationsTableTableAnnotationComposer,
        $$DoseAdministrationsTableTableCreateCompanionBuilder,
        $$DoseAdministrationsTableTableUpdateCompanionBuilder,
        (DoseAdministrationData, $$DoseAdministrationsTableTableReferences),
        DoseAdministrationData,
        PrefetchHooks Function({bool visitId, bool caseId})>;
typedef $$DiagnosesTableTableCreateCompanionBuilder = DiagnosesTableCompanion
    Function({
  required String id,
  required String patientId,
  required String userId,
  Value<String?> caseId,
  required String diagnosis,
  Value<String?> description,
  Value<String> status,
  Value<String?> notes,
  required DateTime diagnosedAt,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$DiagnosesTableTableUpdateCompanionBuilder = DiagnosesTableCompanion
    Function({
  Value<String> id,
  Value<String> patientId,
  Value<String> userId,
  Value<String?> caseId,
  Value<String> diagnosis,
  Value<String?> description,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> diagnosedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

final class $$DiagnosesTableTableReferences
    extends BaseReferences<_$AppDatabase, $DiagnosesTableTable, DiagnosisData> {
  $$DiagnosesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias($_aliasNameGenerator(
          db.diagnosesTable.patientId, db.patientsTable.id));

  $$PatientsTableTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableTableManager($_db, $_db.patientsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ClinicalCasesTableTable _caseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.diagnosesTable.caseId, db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager? get caseId {
    final $_column = $_itemColumn<String>('case_id');
    if ($_column == null) return null;
    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DiagnosesTableTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosesTableTable> {
  $$DiagnosesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get diagnosis => $composableBuilder(
      column: $table.diagnosis, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get diagnosedAt => $composableBuilder(
      column: $table.diagnosedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableFilterComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableFilterComposer get caseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosesTableTable> {
  $$DiagnosesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get diagnosis => $composableBuilder(
      column: $table.diagnosis, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get diagnosedAt => $composableBuilder(
      column: $table.diagnosedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableOrderingComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableOrderingComposer get caseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosesTableTable> {
  $$DiagnosesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get diagnosis =>
      $composableBuilder(column: $table.diagnosis, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get diagnosedAt => $composableBuilder(
      column: $table.diagnosedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClinicalCasesTableTableAnnotationComposer get caseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.caseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DiagnosesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DiagnosesTableTable,
    DiagnosisData,
    $$DiagnosesTableTableFilterComposer,
    $$DiagnosesTableTableOrderingComposer,
    $$DiagnosesTableTableAnnotationComposer,
    $$DiagnosesTableTableCreateCompanionBuilder,
    $$DiagnosesTableTableUpdateCompanionBuilder,
    (DiagnosisData, $$DiagnosesTableTableReferences),
    DiagnosisData,
    PrefetchHooks Function({bool patientId, bool caseId})> {
  $$DiagnosesTableTableTableManager(
      _$AppDatabase db, $DiagnosesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String?> caseId = const Value.absent(),
            Value<String> diagnosis = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> diagnosedAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosesTableCompanion(
            id: id,
            patientId: patientId,
            userId: userId,
            caseId: caseId,
            diagnosis: diagnosis,
            description: description,
            status: status,
            notes: notes,
            diagnosedAt: diagnosedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            required String userId,
            Value<String?> caseId = const Value.absent(),
            required String diagnosis,
            Value<String?> description = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime diagnosedAt,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosesTableCompanion.insert(
            id: id,
            patientId: patientId,
            userId: userId,
            caseId: caseId,
            diagnosis: diagnosis,
            description: description,
            status: status,
            notes: notes,
            diagnosedAt: diagnosedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DiagnosesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({patientId = false, caseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$DiagnosesTableTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$DiagnosesTableTableReferences._patientIdTable(db).id,
                  ) as T;
                }
                if (caseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.caseId,
                    referencedTable:
                        $$DiagnosesTableTableReferences._caseIdTable(db),
                    referencedColumn:
                        $$DiagnosesTableTableReferences._caseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DiagnosesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DiagnosesTableTable,
    DiagnosisData,
    $$DiagnosesTableTableFilterComposer,
    $$DiagnosesTableTableOrderingComposer,
    $$DiagnosesTableTableAnnotationComposer,
    $$DiagnosesTableTableCreateCompanionBuilder,
    $$DiagnosesTableTableUpdateCompanionBuilder,
    (DiagnosisData, $$DiagnosesTableTableReferences),
    DiagnosisData,
    PrefetchHooks Function({bool patientId, bool caseId})>;
typedef $$MediaUploadQueueTableTableCreateCompanionBuilder
    = MediaUploadQueueTableCompanion Function({
  required String id,
  required String tenantId,
  Value<String?> caseId,
  Value<String?> visitId,
  Value<String?> patientId,
  required String localFilePath,
  Value<String?> remoteUrl,
  Value<String> mimeType,
  required int fileSizeBytes,
  required String checksumSha256,
  Value<String?> title,
  Value<String> category,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> errorMessage,
  required DateTime createdAt,
  Value<DateTime?> uploadedAt,
  Value<int> rowid,
});
typedef $$MediaUploadQueueTableTableUpdateCompanionBuilder
    = MediaUploadQueueTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String?> caseId,
  Value<String?> visitId,
  Value<String?> patientId,
  Value<String> localFilePath,
  Value<String?> remoteUrl,
  Value<String> mimeType,
  Value<int> fileSizeBytes,
  Value<String> checksumSha256,
  Value<String?> title,
  Value<String> category,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> errorMessage,
  Value<DateTime> createdAt,
  Value<DateTime?> uploadedAt,
  Value<int> rowid,
});

final class $$MediaUploadQueueTableTableReferences extends BaseReferences<
    _$AppDatabase, $MediaUploadQueueTableTable, MediaUploadQueueData> {
  $$MediaUploadQueueTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClinicalCasesTableTable _caseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.mediaUploadQueueTable.caseId, db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager? get caseId {
    final $_column = $_itemColumn<String>('case_id');
    if ($_column == null) return null;
    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $VisitsTableTable _visitIdTable(_$AppDatabase db) =>
      db.visitsTable.createAlias($_aliasNameGenerator(
          db.mediaUploadQueueTable.visitId, db.visitsTable.id));

  $$VisitsTableTableProcessedTableManager? get visitId {
    final $_column = $_itemColumn<String>('visit_id');
    if ($_column == null) return null;
    final manager = $$VisitsTableTableTableManager($_db, $_db.visitsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_visitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias($_aliasNameGenerator(
          db.mediaUploadQueueTable.patientId, db.patientsTable.id));

  $$PatientsTableTableProcessedTableManager? get patientId {
    final $_column = $_itemColumn<String>('patient_id');
    if ($_column == null) return null;
    final manager = $$PatientsTableTableTableManager($_db, $_db.patientsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MediaUploadQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $MediaUploadQueueTableTable> {
  $$MediaUploadQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get checksumSha256 => $composableBuilder(
      column: $table.checksumSha256,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnFilters(column));

  $$ClinicalCasesTableTableFilterComposer get caseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$VisitsTableTableFilterComposer get visitId {
    final $$VisitsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableFilterComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableFilterComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MediaUploadQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaUploadQueueTableTable> {
  $$MediaUploadQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get checksumSha256 => $composableBuilder(
      column: $table.checksumSha256,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnOrderings(column));

  $$ClinicalCasesTableTableOrderingComposer get caseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.caseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$VisitsTableTableOrderingComposer get visitId {
    final $$VisitsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableOrderingComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableOrderingComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MediaUploadQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaUploadQueueTableTable> {
  $$MediaUploadQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath, builder: (column) => column);

  GeneratedColumn<String> get remoteUrl =>
      $composableBuilder(column: $table.remoteUrl, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes, builder: (column) => column);

  GeneratedColumn<String> get checksumSha256 => $composableBuilder(
      column: $table.checksumSha256, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => column);

  $$ClinicalCasesTableTableAnnotationComposer get caseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.caseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$VisitsTableTableAnnotationComposer get visitId {
    final $$VisitsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.visitId,
        referencedTable: $db.visitsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VisitsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.visitsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MediaUploadQueueTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MediaUploadQueueTableTable,
    MediaUploadQueueData,
    $$MediaUploadQueueTableTableFilterComposer,
    $$MediaUploadQueueTableTableOrderingComposer,
    $$MediaUploadQueueTableTableAnnotationComposer,
    $$MediaUploadQueueTableTableCreateCompanionBuilder,
    $$MediaUploadQueueTableTableUpdateCompanionBuilder,
    (MediaUploadQueueData, $$MediaUploadQueueTableTableReferences),
    MediaUploadQueueData,
    PrefetchHooks Function({bool caseId, bool visitId, bool patientId})> {
  $$MediaUploadQueueTableTableTableManager(
      _$AppDatabase db, $MediaUploadQueueTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaUploadQueueTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaUploadQueueTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaUploadQueueTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String?> caseId = const Value.absent(),
            Value<String?> visitId = const Value.absent(),
            Value<String?> patientId = const Value.absent(),
            Value<String> localFilePath = const Value.absent(),
            Value<String?> remoteUrl = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            Value<int> fileSizeBytes = const Value.absent(),
            Value<String> checksumSha256 = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> uploadedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MediaUploadQueueTableCompanion(
            id: id,
            tenantId: tenantId,
            caseId: caseId,
            visitId: visitId,
            patientId: patientId,
            localFilePath: localFilePath,
            remoteUrl: remoteUrl,
            mimeType: mimeType,
            fileSizeBytes: fileSizeBytes,
            checksumSha256: checksumSha256,
            title: title,
            category: category,
            status: status,
            retryCount: retryCount,
            errorMessage: errorMessage,
            createdAt: createdAt,
            uploadedAt: uploadedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            Value<String?> caseId = const Value.absent(),
            Value<String?> visitId = const Value.absent(),
            Value<String?> patientId = const Value.absent(),
            required String localFilePath,
            Value<String?> remoteUrl = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            required int fileSizeBytes,
            required String checksumSha256,
            Value<String?> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> uploadedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MediaUploadQueueTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            caseId: caseId,
            visitId: visitId,
            patientId: patientId,
            localFilePath: localFilePath,
            remoteUrl: remoteUrl,
            mimeType: mimeType,
            fileSizeBytes: fileSizeBytes,
            checksumSha256: checksumSha256,
            title: title,
            category: category,
            status: status,
            retryCount: retryCount,
            errorMessage: errorMessage,
            createdAt: createdAt,
            uploadedAt: uploadedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MediaUploadQueueTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {caseId = false, visitId = false, patientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (caseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.caseId,
                    referencedTable:
                        $$MediaUploadQueueTableTableReferences._caseIdTable(db),
                    referencedColumn: $$MediaUploadQueueTableTableReferences
                        ._caseIdTable(db)
                        .id,
                  ) as T;
                }
                if (visitId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.visitId,
                    referencedTable: $$MediaUploadQueueTableTableReferences
                        ._visitIdTable(db),
                    referencedColumn: $$MediaUploadQueueTableTableReferences
                        ._visitIdTable(db)
                        .id,
                  ) as T;
                }
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable: $$MediaUploadQueueTableTableReferences
                        ._patientIdTable(db),
                    referencedColumn: $$MediaUploadQueueTableTableReferences
                        ._patientIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$MediaUploadQueueTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $MediaUploadQueueTableTable,
        MediaUploadQueueData,
        $$MediaUploadQueueTableTableFilterComposer,
        $$MediaUploadQueueTableTableOrderingComposer,
        $$MediaUploadQueueTableTableAnnotationComposer,
        $$MediaUploadQueueTableTableCreateCompanionBuilder,
        $$MediaUploadQueueTableTableUpdateCompanionBuilder,
        (MediaUploadQueueData, $$MediaUploadQueueTableTableReferences),
        MediaUploadQueueData,
        PrefetchHooks Function({bool caseId, bool visitId, bool patientId})>;
typedef $$SyncQueueTableTableCreateCompanionBuilder = SyncQueueTableCompanion
    Function({
  required String id,
  required String tenantId,
  required String entityType,
  required String entityId,
  required String action,
  required String payload,
  required DateTime clientTimestamp,
  required String idempotencyKey,
  Value<String> status,
  Value<int> attempts,
  Value<String?> lastError,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$SyncQueueTableTableUpdateCompanionBuilder = SyncQueueTableCompanion
    Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> action,
  Value<String> payload,
  Value<DateTime> clientTimestamp,
  Value<String> idempotencyKey,
  Value<String> status,
  Value<int> attempts,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$SyncQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get clientTimestamp => $composableBuilder(
      column: $table.clientTimestamp,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get clientTimestamp => $composableBuilder(
      column: $table.clientTimestamp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get clientTimestamp => $composableBuilder(
      column: $table.clientTimestamp, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueTableTable,
    SyncQueueData,
    $$SyncQueueTableTableFilterComposer,
    $$SyncQueueTableTableOrderingComposer,
    $$SyncQueueTableTableAnnotationComposer,
    $$SyncQueueTableTableCreateCompanionBuilder,
    $$SyncQueueTableTableUpdateCompanionBuilder,
    (
      SyncQueueData,
      BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueData>
    ),
    SyncQueueData,
    PrefetchHooks Function()> {
  $$SyncQueueTableTableTableManager(
      _$AppDatabase db, $SyncQueueTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<DateTime> clientTimestamp = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQueueTableCompanion(
            id: id,
            tenantId: tenantId,
            entityType: entityType,
            entityId: entityId,
            action: action,
            payload: payload,
            clientTimestamp: clientTimestamp,
            idempotencyKey: idempotencyKey,
            status: status,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String entityType,
            required String entityId,
            required String action,
            required String payload,
            required DateTime clientTimestamp,
            required String idempotencyKey,
            Value<String> status = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQueueTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            entityType: entityType,
            entityId: entityId,
            action: action,
            payload: payload,
            clientTimestamp: clientTimestamp,
            idempotencyKey: idempotencyKey,
            status: status,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueTableTable,
    SyncQueueData,
    $$SyncQueueTableTableFilterComposer,
    $$SyncQueueTableTableOrderingComposer,
    $$SyncQueueTableTableAnnotationComposer,
    $$SyncQueueTableTableCreateCompanionBuilder,
    $$SyncQueueTableTableUpdateCompanionBuilder,
    (
      SyncQueueData,
      BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueData>
    ),
    SyncQueueData,
    PrefetchHooks Function()>;
typedef $$InventoryProductsTableTableCreateCompanionBuilder
    = InventoryProductsTableCompanion Function({
  required String id,
  required String tenantId,
  required String sku,
  required String name,
  Value<String?> description,
  Value<String> baseUnit,
  Value<bool> isControlled,
  Value<String?> controlledSchedule,
  Value<Decimal> minThreshold,
  Value<Decimal> currentStockQty,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$InventoryProductsTableTableUpdateCompanionBuilder
    = InventoryProductsTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> sku,
  Value<String> name,
  Value<String?> description,
  Value<String> baseUnit,
  Value<bool> isControlled,
  Value<String?> controlledSchedule,
  Value<Decimal> minThreshold,
  Value<Decimal> currentStockQty,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$InventoryProductsTableTableReferences extends BaseReferences<
    _$AppDatabase, $InventoryProductsTableTable, InventoryProductData> {
  $$InventoryProductsTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$InventoryBatchesTableTable,
      List<InventoryBatchData>> _inventoryBatchesTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryBatchesTable,
          aliasName: $_aliasNameGenerator(db.inventoryProductsTable.id,
              db.inventoryBatchesTable.productId));

  $$InventoryBatchesTableTableProcessedTableManager
      get inventoryBatchesTableRefs {
    final manager = $$InventoryBatchesTableTableTableManager(
            $_db, $_db.inventoryBatchesTable)
        .filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_inventoryBatchesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InventoryContainersTableTable,
      List<InventoryContainerData>> _inventoryContainersTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryContainersTable,
          aliasName: $_aliasNameGenerator(db.inventoryProductsTable.id,
              db.inventoryContainersTable.productId));

  $$InventoryContainersTableTableProcessedTableManager
      get inventoryContainersTableRefs {
    final manager = $$InventoryContainersTableTableTableManager(
            $_db, $_db.inventoryContainersTable)
        .filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_inventoryContainersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InventoryMovementLedgerTableTable,
      List<InventoryMovementLedgerData>> _inventoryMovementLedgerTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryMovementLedgerTable,
          aliasName: $_aliasNameGenerator(db.inventoryProductsTable.id,
              db.inventoryMovementLedgerTable.productId));

  $$InventoryMovementLedgerTableTableProcessedTableManager
      get inventoryMovementLedgerTableRefs {
    final manager = $$InventoryMovementLedgerTableTableTableManager(
            $_db, $_db.inventoryMovementLedgerTable)
        .filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_inventoryMovementLedgerTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$InventoryProductsTableTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryProductsTableTable> {
  $$InventoryProductsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get baseUnit => $composableBuilder(
      column: $table.baseUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isControlled => $composableBuilder(
      column: $table.isControlled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get controlledSchedule => $composableBuilder(
      column: $table.controlledSchedule,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get minThreshold =>
      $composableBuilder(
          column: $table.minThreshold,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String>
      get currentStockQty => $composableBuilder(
          column: $table.currentStockQty,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> inventoryBatchesTableRefs(
      Expression<bool> Function($$InventoryBatchesTableTableFilterComposer f)
          f) {
    final $$InventoryBatchesTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> inventoryContainersTableRefs(
      Expression<bool> Function($$InventoryContainersTableTableFilterComposer f)
          f) {
    final $$InventoryContainersTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> inventoryMovementLedgerTableRefs(
      Expression<bool> Function(
              $$InventoryMovementLedgerTableTableFilterComposer f)
          f) {
    final $$InventoryMovementLedgerTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryProductsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryProductsTableTable> {
  $$InventoryProductsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get baseUnit => $composableBuilder(
      column: $table.baseUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isControlled => $composableBuilder(
      column: $table.isControlled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get controlledSchedule => $composableBuilder(
      column: $table.controlledSchedule,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get minThreshold => $composableBuilder(
      column: $table.minThreshold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currentStockQty => $composableBuilder(
      column: $table.currentStockQty,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$InventoryProductsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryProductsTableTable> {
  $$InventoryProductsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get sku =>
      $composableBuilder(column: $table.sku, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get baseUnit =>
      $composableBuilder(column: $table.baseUnit, builder: (column) => column);

  GeneratedColumn<bool> get isControlled => $composableBuilder(
      column: $table.isControlled, builder: (column) => column);

  GeneratedColumn<String> get controlledSchedule => $composableBuilder(
      column: $table.controlledSchedule, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get minThreshold =>
      $composableBuilder(
          column: $table.minThreshold, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get currentStockQty =>
      $composableBuilder(
          column: $table.currentStockQty, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  Expression<T> inventoryBatchesTableRefs<T extends Object>(
      Expression<T> Function($$InventoryBatchesTableTableAnnotationComposer a)
          f) {
    final $$InventoryBatchesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inventoryContainersTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryContainersTableTableAnnotationComposer a)
          f) {
    final $$InventoryContainersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inventoryMovementLedgerTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryMovementLedgerTableTableAnnotationComposer a)
          f) {
    final $$InventoryMovementLedgerTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryProductsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InventoryProductsTableTable,
    InventoryProductData,
    $$InventoryProductsTableTableFilterComposer,
    $$InventoryProductsTableTableOrderingComposer,
    $$InventoryProductsTableTableAnnotationComposer,
    $$InventoryProductsTableTableCreateCompanionBuilder,
    $$InventoryProductsTableTableUpdateCompanionBuilder,
    (InventoryProductData, $$InventoryProductsTableTableReferences),
    InventoryProductData,
    PrefetchHooks Function(
        {bool inventoryBatchesTableRefs,
        bool inventoryContainersTableRefs,
        bool inventoryMovementLedgerTableRefs})> {
  $$InventoryProductsTableTableTableManager(
      _$AppDatabase db, $InventoryProductsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryProductsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryProductsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryProductsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> sku = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String> baseUnit = const Value.absent(),
            Value<bool> isControlled = const Value.absent(),
            Value<String?> controlledSchedule = const Value.absent(),
            Value<Decimal> minThreshold = const Value.absent(),
            Value<Decimal> currentStockQty = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryProductsTableCompanion(
            id: id,
            tenantId: tenantId,
            sku: sku,
            name: name,
            description: description,
            baseUnit: baseUnit,
            isControlled: isControlled,
            controlledSchedule: controlledSchedule,
            minThreshold: minThreshold,
            currentStockQty: currentStockQty,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String sku,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<String> baseUnit = const Value.absent(),
            Value<bool> isControlled = const Value.absent(),
            Value<String?> controlledSchedule = const Value.absent(),
            Value<Decimal> minThreshold = const Value.absent(),
            Value<Decimal> currentStockQty = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryProductsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            sku: sku,
            name: name,
            description: description,
            baseUnit: baseUnit,
            isControlled: isControlled,
            controlledSchedule: controlledSchedule,
            minThreshold: minThreshold,
            currentStockQty: currentStockQty,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InventoryProductsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {inventoryBatchesTableRefs = false,
              inventoryContainersTableRefs = false,
              inventoryMovementLedgerTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inventoryBatchesTableRefs) db.inventoryBatchesTable,
                if (inventoryContainersTableRefs) db.inventoryContainersTable,
                if (inventoryMovementLedgerTableRefs)
                  db.inventoryMovementLedgerTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inventoryBatchesTableRefs)
                    await $_getPrefetchedData<InventoryProductData,
                            $InventoryProductsTableTable, InventoryBatchData>(
                        currentTable: table,
                        referencedTable: $$InventoryProductsTableTableReferences
                            ._inventoryBatchesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryProductsTableTableReferences(
                                    db, table, p0)
                                .inventoryBatchesTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productId == item.id),
                        typedResults: items),
                  if (inventoryContainersTableRefs)
                    await $_getPrefetchedData<
                            InventoryProductData,
                            $InventoryProductsTableTable,
                            InventoryContainerData>(
                        currentTable: table,
                        referencedTable: $$InventoryProductsTableTableReferences
                            ._inventoryContainersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryProductsTableTableReferences(
                                    db, table, p0)
                                .inventoryContainersTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productId == item.id),
                        typedResults: items),
                  if (inventoryMovementLedgerTableRefs)
                    await $_getPrefetchedData<
                            InventoryProductData,
                            $InventoryProductsTableTable,
                            InventoryMovementLedgerData>(
                        currentTable: table,
                        referencedTable: $$InventoryProductsTableTableReferences
                            ._inventoryMovementLedgerTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryProductsTableTableReferences(
                                    db, table, p0)
                                .inventoryMovementLedgerTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$InventoryProductsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $InventoryProductsTableTable,
        InventoryProductData,
        $$InventoryProductsTableTableFilterComposer,
        $$InventoryProductsTableTableOrderingComposer,
        $$InventoryProductsTableTableAnnotationComposer,
        $$InventoryProductsTableTableCreateCompanionBuilder,
        $$InventoryProductsTableTableUpdateCompanionBuilder,
        (InventoryProductData, $$InventoryProductsTableTableReferences),
        InventoryProductData,
        PrefetchHooks Function(
            {bool inventoryBatchesTableRefs,
            bool inventoryContainersTableRefs,
            bool inventoryMovementLedgerTableRefs})>;
typedef $$InventoryBatchesTableTableCreateCompanionBuilder
    = InventoryBatchesTableCompanion Function({
  required String id,
  required String tenantId,
  required String productId,
  required String lotNumber,
  required DateTime expiresAt,
  Value<Decimal> unitCost,
  required Decimal initialBaseQty,
  required Decimal remainingBaseQty,
  Value<String> status,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$InventoryBatchesTableTableUpdateCompanionBuilder
    = InventoryBatchesTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> productId,
  Value<String> lotNumber,
  Value<DateTime> expiresAt,
  Value<Decimal> unitCost,
  Value<Decimal> initialBaseQty,
  Value<Decimal> remainingBaseQty,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$InventoryBatchesTableTableReferences extends BaseReferences<
    _$AppDatabase, $InventoryBatchesTableTable, InventoryBatchData> {
  $$InventoryBatchesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $InventoryProductsTableTable _productIdTable(_$AppDatabase db) =>
      db.inventoryProductsTable.createAlias($_aliasNameGenerator(
          db.inventoryBatchesTable.productId, db.inventoryProductsTable.id));

  $$InventoryProductsTableTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$InventoryProductsTableTableTableManager(
            $_db, $_db.inventoryProductsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$InventoryContainersTableTable,
      List<InventoryContainerData>> _inventoryContainersTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryContainersTable,
          aliasName: $_aliasNameGenerator(db.inventoryBatchesTable.id,
              db.inventoryContainersTable.batchId));

  $$InventoryContainersTableTableProcessedTableManager
      get inventoryContainersTableRefs {
    final manager = $$InventoryContainersTableTableTableManager(
            $_db, $_db.inventoryContainersTable)
        .filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_inventoryContainersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InventoryMovementLedgerTableTable,
      List<InventoryMovementLedgerData>> _inventoryMovementLedgerTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryMovementLedgerTable,
          aliasName: $_aliasNameGenerator(db.inventoryBatchesTable.id,
              db.inventoryMovementLedgerTable.batchId));

  $$InventoryMovementLedgerTableTableProcessedTableManager
      get inventoryMovementLedgerTableRefs {
    final manager = $$InventoryMovementLedgerTableTableTableManager(
            $_db, $_db.inventoryMovementLedgerTable)
        .filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_inventoryMovementLedgerTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$InventoryBatchesTableTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryBatchesTableTable> {
  $$InventoryBatchesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lotNumber => $composableBuilder(
      column: $table.lotNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get unitCost =>
      $composableBuilder(
          column: $table.unitCost,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get initialBaseQty =>
      $composableBuilder(
          column: $table.initialBaseQty,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String>
      get remainingBaseQty => $composableBuilder(
          column: $table.remainingBaseQty,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  $$InventoryProductsTableTableFilterComposer get productId {
    final $$InventoryProductsTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> inventoryContainersTableRefs(
      Expression<bool> Function($$InventoryContainersTableTableFilterComposer f)
          f) {
    final $$InventoryContainersTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.batchId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> inventoryMovementLedgerTableRefs(
      Expression<bool> Function(
              $$InventoryMovementLedgerTableTableFilterComposer f)
          f) {
    final $$InventoryMovementLedgerTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.batchId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryBatchesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryBatchesTableTable> {
  $$InventoryBatchesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lotNumber => $composableBuilder(
      column: $table.lotNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unitCost => $composableBuilder(
      column: $table.unitCost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get initialBaseQty => $composableBuilder(
      column: $table.initialBaseQty,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remainingBaseQty => $composableBuilder(
      column: $table.remainingBaseQty,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  $$InventoryProductsTableTableOrderingComposer get productId {
    final $$InventoryProductsTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$InventoryBatchesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryBatchesTableTable> {
  $$InventoryBatchesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get lotNumber =>
      $composableBuilder(column: $table.lotNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get unitCost =>
      $composableBuilder(column: $table.unitCost, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get initialBaseQty =>
      $composableBuilder(
          column: $table.initialBaseQty, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get remainingBaseQty =>
      $composableBuilder(
          column: $table.remainingBaseQty, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  $$InventoryProductsTableTableAnnotationComposer get productId {
    final $$InventoryProductsTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> inventoryContainersTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryContainersTableTableAnnotationComposer a)
          f) {
    final $$InventoryContainersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.batchId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inventoryMovementLedgerTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryMovementLedgerTableTableAnnotationComposer a)
          f) {
    final $$InventoryMovementLedgerTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.batchId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryBatchesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InventoryBatchesTableTable,
    InventoryBatchData,
    $$InventoryBatchesTableTableFilterComposer,
    $$InventoryBatchesTableTableOrderingComposer,
    $$InventoryBatchesTableTableAnnotationComposer,
    $$InventoryBatchesTableTableCreateCompanionBuilder,
    $$InventoryBatchesTableTableUpdateCompanionBuilder,
    (InventoryBatchData, $$InventoryBatchesTableTableReferences),
    InventoryBatchData,
    PrefetchHooks Function(
        {bool productId,
        bool inventoryContainersTableRefs,
        bool inventoryMovementLedgerTableRefs})> {
  $$InventoryBatchesTableTableTableManager(
      _$AppDatabase db, $InventoryBatchesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryBatchesTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryBatchesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryBatchesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> productId = const Value.absent(),
            Value<String> lotNumber = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
            Value<Decimal> unitCost = const Value.absent(),
            Value<Decimal> initialBaseQty = const Value.absent(),
            Value<Decimal> remainingBaseQty = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryBatchesTableCompanion(
            id: id,
            tenantId: tenantId,
            productId: productId,
            lotNumber: lotNumber,
            expiresAt: expiresAt,
            unitCost: unitCost,
            initialBaseQty: initialBaseQty,
            remainingBaseQty: remainingBaseQty,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String productId,
            required String lotNumber,
            required DateTime expiresAt,
            Value<Decimal> unitCost = const Value.absent(),
            required Decimal initialBaseQty,
            required Decimal remainingBaseQty,
            Value<String> status = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryBatchesTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            productId: productId,
            lotNumber: lotNumber,
            expiresAt: expiresAt,
            unitCost: unitCost,
            initialBaseQty: initialBaseQty,
            remainingBaseQty: remainingBaseQty,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InventoryBatchesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {productId = false,
              inventoryContainersTableRefs = false,
              inventoryMovementLedgerTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inventoryContainersTableRefs) db.inventoryContainersTable,
                if (inventoryMovementLedgerTableRefs)
                  db.inventoryMovementLedgerTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productId,
                    referencedTable: $$InventoryBatchesTableTableReferences
                        ._productIdTable(db),
                    referencedColumn: $$InventoryBatchesTableTableReferences
                        ._productIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inventoryContainersTableRefs)
                    await $_getPrefetchedData<
                            InventoryBatchData,
                            $InventoryBatchesTableTable,
                            InventoryContainerData>(
                        currentTable: table,
                        referencedTable: $$InventoryBatchesTableTableReferences
                            ._inventoryContainersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryBatchesTableTableReferences(
                                    db, table, p0)
                                .inventoryContainersTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.batchId == item.id),
                        typedResults: items),
                  if (inventoryMovementLedgerTableRefs)
                    await $_getPrefetchedData<
                            InventoryBatchData,
                            $InventoryBatchesTableTable,
                            InventoryMovementLedgerData>(
                        currentTable: table,
                        referencedTable: $$InventoryBatchesTableTableReferences
                            ._inventoryMovementLedgerTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryBatchesTableTableReferences(
                                    db, table, p0)
                                .inventoryMovementLedgerTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.batchId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$InventoryBatchesTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $InventoryBatchesTableTable,
        InventoryBatchData,
        $$InventoryBatchesTableTableFilterComposer,
        $$InventoryBatchesTableTableOrderingComposer,
        $$InventoryBatchesTableTableAnnotationComposer,
        $$InventoryBatchesTableTableCreateCompanionBuilder,
        $$InventoryBatchesTableTableUpdateCompanionBuilder,
        (InventoryBatchData, $$InventoryBatchesTableTableReferences),
        InventoryBatchData,
        PrefetchHooks Function(
            {bool productId,
            bool inventoryContainersTableRefs,
            bool inventoryMovementLedgerTableRefs})>;
typedef $$InventoryContainersTableTableCreateCompanionBuilder
    = InventoryContainersTableCompanion Function({
  required String id,
  required String tenantId,
  required String batchId,
  required String productId,
  required String barcode,
  required Decimal initialVolume,
  required Decimal remainingBalance,
  Value<String> status,
  Value<DateTime?> openedAt,
  Value<String?> openedByUserId,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$InventoryContainersTableTableUpdateCompanionBuilder
    = InventoryContainersTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> batchId,
  Value<String> productId,
  Value<String> barcode,
  Value<Decimal> initialVolume,
  Value<Decimal> remainingBalance,
  Value<String> status,
  Value<DateTime?> openedAt,
  Value<String?> openedByUserId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$InventoryContainersTableTableReferences extends BaseReferences<
    _$AppDatabase, $InventoryContainersTableTable, InventoryContainerData> {
  $$InventoryContainersTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $InventoryBatchesTableTable _batchIdTable(_$AppDatabase db) =>
      db.inventoryBatchesTable.createAlias($_aliasNameGenerator(
          db.inventoryContainersTable.batchId, db.inventoryBatchesTable.id));

  $$InventoryBatchesTableTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<String>('batch_id')!;

    final manager = $$InventoryBatchesTableTableTableManager(
            $_db, $_db.inventoryBatchesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $InventoryProductsTableTable _productIdTable(_$AppDatabase db) =>
      db.inventoryProductsTable.createAlias($_aliasNameGenerator(
          db.inventoryContainersTable.productId, db.inventoryProductsTable.id));

  $$InventoryProductsTableTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$InventoryProductsTableTableTableManager(
            $_db, $_db.inventoryProductsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$InventoryMovementLedgerTableTable,
      List<InventoryMovementLedgerData>> _inventoryMovementLedgerTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.inventoryMovementLedgerTable,
          aliasName: $_aliasNameGenerator(db.inventoryContainersTable.id,
              db.inventoryMovementLedgerTable.containerId));

  $$InventoryMovementLedgerTableTableProcessedTableManager
      get inventoryMovementLedgerTableRefs {
    final manager = $$InventoryMovementLedgerTableTableTableManager(
            $_db, $_db.inventoryMovementLedgerTable)
        .filter((f) => f.containerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_inventoryMovementLedgerTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$InventoryContainersTableTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryContainersTableTable> {
  $$InventoryContainersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get initialVolume =>
      $composableBuilder(
          column: $table.initialVolume,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String>
      get remainingBalance => $composableBuilder(
          column: $table.remainingBalance,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get openedAt => $composableBuilder(
      column: $table.openedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get openedByUserId => $composableBuilder(
      column: $table.openedByUserId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  $$InventoryBatchesTableTableFilterComposer get batchId {
    final $$InventoryBatchesTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryProductsTableTableFilterComposer get productId {
    final $$InventoryProductsTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> inventoryMovementLedgerTableRefs(
      Expression<bool> Function(
              $$InventoryMovementLedgerTableTableFilterComposer f)
          f) {
    final $$InventoryMovementLedgerTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.containerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryContainersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryContainersTableTable> {
  $$InventoryContainersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get initialVolume => $composableBuilder(
      column: $table.initialVolume,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remainingBalance => $composableBuilder(
      column: $table.remainingBalance,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get openedAt => $composableBuilder(
      column: $table.openedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get openedByUserId => $composableBuilder(
      column: $table.openedByUserId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  $$InventoryBatchesTableTableOrderingComposer get batchId {
    final $$InventoryBatchesTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryProductsTableTableOrderingComposer get productId {
    final $$InventoryProductsTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$InventoryContainersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryContainersTableTable> {
  $$InventoryContainersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get initialVolume =>
      $composableBuilder(
          column: $table.initialVolume, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get remainingBalance =>
      $composableBuilder(
          column: $table.remainingBalance, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get openedAt =>
      $composableBuilder(column: $table.openedAt, builder: (column) => column);

  GeneratedColumn<String> get openedByUserId => $composableBuilder(
      column: $table.openedByUserId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  $$InventoryBatchesTableTableAnnotationComposer get batchId {
    final $$InventoryBatchesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryProductsTableTableAnnotationComposer get productId {
    final $$InventoryProductsTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> inventoryMovementLedgerTableRefs<T extends Object>(
      Expression<T> Function(
              $$InventoryMovementLedgerTableTableAnnotationComposer a)
          f) {
    final $$InventoryMovementLedgerTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.inventoryMovementLedgerTable,
            getReferencedColumn: (t) => t.containerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryMovementLedgerTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InventoryContainersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InventoryContainersTableTable,
    InventoryContainerData,
    $$InventoryContainersTableTableFilterComposer,
    $$InventoryContainersTableTableOrderingComposer,
    $$InventoryContainersTableTableAnnotationComposer,
    $$InventoryContainersTableTableCreateCompanionBuilder,
    $$InventoryContainersTableTableUpdateCompanionBuilder,
    (InventoryContainerData, $$InventoryContainersTableTableReferences),
    InventoryContainerData,
    PrefetchHooks Function(
        {bool batchId,
        bool productId,
        bool inventoryMovementLedgerTableRefs})> {
  $$InventoryContainersTableTableTableManager(
      _$AppDatabase db, $InventoryContainersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryContainersTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryContainersTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryContainersTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> batchId = const Value.absent(),
            Value<String> productId = const Value.absent(),
            Value<String> barcode = const Value.absent(),
            Value<Decimal> initialVolume = const Value.absent(),
            Value<Decimal> remainingBalance = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> openedAt = const Value.absent(),
            Value<String?> openedByUserId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryContainersTableCompanion(
            id: id,
            tenantId: tenantId,
            batchId: batchId,
            productId: productId,
            barcode: barcode,
            initialVolume: initialVolume,
            remainingBalance: remainingBalance,
            status: status,
            openedAt: openedAt,
            openedByUserId: openedByUserId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String batchId,
            required String productId,
            required String barcode,
            required Decimal initialVolume,
            required Decimal remainingBalance,
            Value<String> status = const Value.absent(),
            Value<DateTime?> openedAt = const Value.absent(),
            Value<String?> openedByUserId = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryContainersTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            batchId: batchId,
            productId: productId,
            barcode: barcode,
            initialVolume: initialVolume,
            remainingBalance: remainingBalance,
            status: status,
            openedAt: openedAt,
            openedByUserId: openedByUserId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InventoryContainersTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {batchId = false,
              productId = false,
              inventoryMovementLedgerTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inventoryMovementLedgerTableRefs)
                  db.inventoryMovementLedgerTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (batchId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.batchId,
                    referencedTable: $$InventoryContainersTableTableReferences
                        ._batchIdTable(db),
                    referencedColumn: $$InventoryContainersTableTableReferences
                        ._batchIdTable(db)
                        .id,
                  ) as T;
                }
                if (productId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productId,
                    referencedTable: $$InventoryContainersTableTableReferences
                        ._productIdTable(db),
                    referencedColumn: $$InventoryContainersTableTableReferences
                        ._productIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inventoryMovementLedgerTableRefs)
                    await $_getPrefetchedData<
                            InventoryContainerData,
                            $InventoryContainersTableTable,
                            InventoryMovementLedgerData>(
                        currentTable: table,
                        referencedTable:
                            $$InventoryContainersTableTableReferences
                                ._inventoryMovementLedgerTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InventoryContainersTableTableReferences(
                                    db, table, p0)
                                .inventoryMovementLedgerTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.containerId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$InventoryContainersTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $InventoryContainersTableTable,
        InventoryContainerData,
        $$InventoryContainersTableTableFilterComposer,
        $$InventoryContainersTableTableOrderingComposer,
        $$InventoryContainersTableTableAnnotationComposer,
        $$InventoryContainersTableTableCreateCompanionBuilder,
        $$InventoryContainersTableTableUpdateCompanionBuilder,
        (InventoryContainerData, $$InventoryContainersTableTableReferences),
        InventoryContainerData,
        PrefetchHooks Function(
            {bool batchId,
            bool productId,
            bool inventoryMovementLedgerTableRefs})>;
typedef $$InventoryMovementLedgerTableTableCreateCompanionBuilder
    = InventoryMovementLedgerTableCompanion Function({
  required String id,
  required String tenantId,
  required String productId,
  Value<String?> batchId,
  Value<String?> containerId,
  required String movementType,
  required Decimal quantity,
  required Decimal balanceAfter,
  required String idempotencyKey,
  required String recordedByUserId,
  Value<String?> witnessedByUserId,
  Value<bool> witnessPinVerified,
  Value<String?> clinicalCaseId,
  Value<String?> patientId,
  Value<String?> notes,
  required DateTime createdAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$InventoryMovementLedgerTableTableUpdateCompanionBuilder
    = InventoryMovementLedgerTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> productId,
  Value<String?> batchId,
  Value<String?> containerId,
  Value<String> movementType,
  Value<Decimal> quantity,
  Value<Decimal> balanceAfter,
  Value<String> idempotencyKey,
  Value<String> recordedByUserId,
  Value<String?> witnessedByUserId,
  Value<bool> witnessPinVerified,
  Value<String?> clinicalCaseId,
  Value<String?> patientId,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

final class $$InventoryMovementLedgerTableTableReferences
    extends BaseReferences<_$AppDatabase, $InventoryMovementLedgerTableTable,
        InventoryMovementLedgerData> {
  $$InventoryMovementLedgerTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $InventoryProductsTableTable _productIdTable(_$AppDatabase db) =>
      db.inventoryProductsTable.createAlias($_aliasNameGenerator(
          db.inventoryMovementLedgerTable.productId,
          db.inventoryProductsTable.id));

  $$InventoryProductsTableTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$InventoryProductsTableTableTableManager(
            $_db, $_db.inventoryProductsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $InventoryBatchesTableTable _batchIdTable(_$AppDatabase db) =>
      db.inventoryBatchesTable.createAlias($_aliasNameGenerator(
          db.inventoryMovementLedgerTable.batchId,
          db.inventoryBatchesTable.id));

  $$InventoryBatchesTableTableProcessedTableManager? get batchId {
    final $_column = $_itemColumn<String>('batch_id');
    if ($_column == null) return null;
    final manager = $$InventoryBatchesTableTableTableManager(
            $_db, $_db.inventoryBatchesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $InventoryContainersTableTable _containerIdTable(_$AppDatabase db) =>
      db.inventoryContainersTable.createAlias($_aliasNameGenerator(
          db.inventoryMovementLedgerTable.containerId,
          db.inventoryContainersTable.id));

  $$InventoryContainersTableTableProcessedTableManager? get containerId {
    final $_column = $_itemColumn<String>('container_id');
    if ($_column == null) return null;
    final manager = $$InventoryContainersTableTableTableManager(
            $_db, $_db.inventoryContainersTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_containerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ClinicalCasesTableTable _clinicalCaseIdTable(_$AppDatabase db) =>
      db.clinicalCasesTable.createAlias($_aliasNameGenerator(
          db.inventoryMovementLedgerTable.clinicalCaseId,
          db.clinicalCasesTable.id));

  $$ClinicalCasesTableTableProcessedTableManager? get clinicalCaseId {
    final $_column = $_itemColumn<String>('clinical_case_id');
    if ($_column == null) return null;
    final manager =
        $$ClinicalCasesTableTableTableManager($_db, $_db.clinicalCasesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clinicalCaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias($_aliasNameGenerator(
          db.inventoryMovementLedgerTable.patientId, db.patientsTable.id));

  $$PatientsTableTableProcessedTableManager? get patientId {
    final $_column = $_itemColumn<String>('patient_id');
    if ($_column == null) return null;
    final manager = $$PatientsTableTableTableManager($_db, $_db.patientsTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InventoryMovementLedgerTableTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryMovementLedgerTableTable> {
  $$InventoryMovementLedgerTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get movementType => $composableBuilder(
      column: $table.movementType, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get quantity =>
      $composableBuilder(
          column: $table.quantity,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get balanceAfter =>
      $composableBuilder(
          column: $table.balanceAfter,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recordedByUserId => $composableBuilder(
      column: $table.recordedByUserId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get witnessedByUserId => $composableBuilder(
      column: $table.witnessedByUserId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get witnessPinVerified => $composableBuilder(
      column: $table.witnessPinVerified,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  $$InventoryProductsTableTableFilterComposer get productId {
    final $$InventoryProductsTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryBatchesTableTableFilterComposer get batchId {
    final $$InventoryBatchesTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryContainersTableTableFilterComposer get containerId {
    final $$InventoryContainersTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.containerId,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableFilterComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$ClinicalCasesTableTableFilterComposer get clinicalCaseId {
    final $$ClinicalCasesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clinicalCaseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableFilterComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableFilterComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InventoryMovementLedgerTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryMovementLedgerTableTable> {
  $$InventoryMovementLedgerTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get movementType => $composableBuilder(
      column: $table.movementType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get balanceAfter => $composableBuilder(
      column: $table.balanceAfter,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recordedByUserId => $composableBuilder(
      column: $table.recordedByUserId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get witnessedByUserId => $composableBuilder(
      column: $table.witnessedByUserId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get witnessPinVerified => $composableBuilder(
      column: $table.witnessPinVerified,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  $$InventoryProductsTableTableOrderingComposer get productId {
    final $$InventoryProductsTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryBatchesTableTableOrderingComposer get batchId {
    final $$InventoryBatchesTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryContainersTableTableOrderingComposer get containerId {
    final $$InventoryContainersTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.containerId,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$ClinicalCasesTableTableOrderingComposer get clinicalCaseId {
    final $$ClinicalCasesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clinicalCaseId,
        referencedTable: $db.clinicalCasesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClinicalCasesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clinicalCasesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableOrderingComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InventoryMovementLedgerTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryMovementLedgerTableTable> {
  $$InventoryMovementLedgerTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get movementType => $composableBuilder(
      column: $table.movementType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get balanceAfter =>
      $composableBuilder(
          column: $table.balanceAfter, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get recordedByUserId => $composableBuilder(
      column: $table.recordedByUserId, builder: (column) => column);

  GeneratedColumn<String> get witnessedByUserId => $composableBuilder(
      column: $table.witnessedByUserId, builder: (column) => column);

  GeneratedColumn<bool> get witnessPinVerified => $composableBuilder(
      column: $table.witnessPinVerified, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  $$InventoryProductsTableTableAnnotationComposer get productId {
    final $$InventoryProductsTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productId,
            referencedTable: $db.inventoryProductsTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryProductsTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryProductsTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryBatchesTableTableAnnotationComposer get batchId {
    final $$InventoryBatchesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.batchId,
            referencedTable: $db.inventoryBatchesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryBatchesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryBatchesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$InventoryContainersTableTableAnnotationComposer get containerId {
    final $$InventoryContainersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.containerId,
            referencedTable: $db.inventoryContainersTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InventoryContainersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.inventoryContainersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$ClinicalCasesTableTableAnnotationComposer get clinicalCaseId {
    final $$ClinicalCasesTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.clinicalCaseId,
            referencedTable: $db.clinicalCasesTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClinicalCasesTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.clinicalCasesTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.patientsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.patientsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InventoryMovementLedgerTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InventoryMovementLedgerTableTable,
    InventoryMovementLedgerData,
    $$InventoryMovementLedgerTableTableFilterComposer,
    $$InventoryMovementLedgerTableTableOrderingComposer,
    $$InventoryMovementLedgerTableTableAnnotationComposer,
    $$InventoryMovementLedgerTableTableCreateCompanionBuilder,
    $$InventoryMovementLedgerTableTableUpdateCompanionBuilder,
    (
      InventoryMovementLedgerData,
      $$InventoryMovementLedgerTableTableReferences
    ),
    InventoryMovementLedgerData,
    PrefetchHooks Function(
        {bool productId,
        bool batchId,
        bool containerId,
        bool clinicalCaseId,
        bool patientId})> {
  $$InventoryMovementLedgerTableTableTableManager(
      _$AppDatabase db, $InventoryMovementLedgerTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryMovementLedgerTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryMovementLedgerTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryMovementLedgerTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> productId = const Value.absent(),
            Value<String?> batchId = const Value.absent(),
            Value<String?> containerId = const Value.absent(),
            Value<String> movementType = const Value.absent(),
            Value<Decimal> quantity = const Value.absent(),
            Value<Decimal> balanceAfter = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> recordedByUserId = const Value.absent(),
            Value<String?> witnessedByUserId = const Value.absent(),
            Value<bool> witnessPinVerified = const Value.absent(),
            Value<String?> clinicalCaseId = const Value.absent(),
            Value<String?> patientId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryMovementLedgerTableCompanion(
            id: id,
            tenantId: tenantId,
            productId: productId,
            batchId: batchId,
            containerId: containerId,
            movementType: movementType,
            quantity: quantity,
            balanceAfter: balanceAfter,
            idempotencyKey: idempotencyKey,
            recordedByUserId: recordedByUserId,
            witnessedByUserId: witnessedByUserId,
            witnessPinVerified: witnessPinVerified,
            clinicalCaseId: clinicalCaseId,
            patientId: patientId,
            notes: notes,
            createdAt: createdAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String productId,
            Value<String?> batchId = const Value.absent(),
            Value<String?> containerId = const Value.absent(),
            required String movementType,
            required Decimal quantity,
            required Decimal balanceAfter,
            required String idempotencyKey,
            required String recordedByUserId,
            Value<String?> witnessedByUserId = const Value.absent(),
            Value<bool> witnessPinVerified = const Value.absent(),
            Value<String?> clinicalCaseId = const Value.absent(),
            Value<String?> patientId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InventoryMovementLedgerTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            productId: productId,
            batchId: batchId,
            containerId: containerId,
            movementType: movementType,
            quantity: quantity,
            balanceAfter: balanceAfter,
            idempotencyKey: idempotencyKey,
            recordedByUserId: recordedByUserId,
            witnessedByUserId: witnessedByUserId,
            witnessPinVerified: witnessPinVerified,
            clinicalCaseId: clinicalCaseId,
            patientId: patientId,
            notes: notes,
            createdAt: createdAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InventoryMovementLedgerTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {productId = false,
              batchId = false,
              containerId = false,
              clinicalCaseId = false,
              patientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productId,
                    referencedTable:
                        $$InventoryMovementLedgerTableTableReferences
                            ._productIdTable(db),
                    referencedColumn:
                        $$InventoryMovementLedgerTableTableReferences
                            ._productIdTable(db)
                            .id,
                  ) as T;
                }
                if (batchId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.batchId,
                    referencedTable:
                        $$InventoryMovementLedgerTableTableReferences
                            ._batchIdTable(db),
                    referencedColumn:
                        $$InventoryMovementLedgerTableTableReferences
                            ._batchIdTable(db)
                            .id,
                  ) as T;
                }
                if (containerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.containerId,
                    referencedTable:
                        $$InventoryMovementLedgerTableTableReferences
                            ._containerIdTable(db),
                    referencedColumn:
                        $$InventoryMovementLedgerTableTableReferences
                            ._containerIdTable(db)
                            .id,
                  ) as T;
                }
                if (clinicalCaseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clinicalCaseId,
                    referencedTable:
                        $$InventoryMovementLedgerTableTableReferences
                            ._clinicalCaseIdTable(db),
                    referencedColumn:
                        $$InventoryMovementLedgerTableTableReferences
                            ._clinicalCaseIdTable(db)
                            .id,
                  ) as T;
                }
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$InventoryMovementLedgerTableTableReferences
                            ._patientIdTable(db),
                    referencedColumn:
                        $$InventoryMovementLedgerTableTableReferences
                            ._patientIdTable(db)
                            .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InventoryMovementLedgerTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InventoryMovementLedgerTableTable,
    InventoryMovementLedgerData,
    $$InventoryMovementLedgerTableTableFilterComposer,
    $$InventoryMovementLedgerTableTableOrderingComposer,
    $$InventoryMovementLedgerTableTableAnnotationComposer,
    $$InventoryMovementLedgerTableTableCreateCompanionBuilder,
    $$InventoryMovementLedgerTableTableUpdateCompanionBuilder,
    (
      InventoryMovementLedgerData,
      $$InventoryMovementLedgerTableTableReferences
    ),
    InventoryMovementLedgerData,
    PrefetchHooks Function(
        {bool productId,
        bool batchId,
        bool containerId,
        bool clinicalCaseId,
        bool patientId})>;
typedef $$SpeciesTableTableCreateCompanionBuilder = SpeciesTableCompanion
    Function({
  required String id,
  required String tenantId,
  required String name,
  required String code,
  Value<String?> icon,
  Value<bool> isSystemDefault,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$SpeciesTableTableUpdateCompanionBuilder = SpeciesTableCompanion
    Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> name,
  Value<String> code,
  Value<String?> icon,
  Value<bool> isSystemDefault,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

class $$SpeciesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSystemDefault => $composableBuilder(
      column: $table.isSystemDefault,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));
}

class $$SpeciesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSystemDefault => $composableBuilder(
      column: $table.isSystemDefault,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$SpeciesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<bool> get isSystemDefault => $composableBuilder(
      column: $table.isSystemDefault, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);
}

class $$SpeciesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpeciesTableTable,
    SpeciesData,
    $$SpeciesTableTableFilterComposer,
    $$SpeciesTableTableOrderingComposer,
    $$SpeciesTableTableAnnotationComposer,
    $$SpeciesTableTableCreateCompanionBuilder,
    $$SpeciesTableTableUpdateCompanionBuilder,
    (
      SpeciesData,
      BaseReferences<_$AppDatabase, $SpeciesTableTable, SpeciesData>
    ),
    SpeciesData,
    PrefetchHooks Function()> {
  $$SpeciesTableTableTableManager(_$AppDatabase db, $SpeciesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeciesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeciesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<String?> icon = const Value.absent(),
            Value<bool> isSystemDefault = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpeciesTableCompanion(
            id: id,
            tenantId: tenantId,
            name: name,
            code: code,
            icon: icon,
            isSystemDefault: isSystemDefault,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String name,
            required String code,
            Value<String?> icon = const Value.absent(),
            Value<bool> isSystemDefault = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpeciesTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            name: name,
            code: code,
            icon: icon,
            isSystemDefault: isSystemDefault,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SpeciesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SpeciesTableTable,
    SpeciesData,
    $$SpeciesTableTableFilterComposer,
    $$SpeciesTableTableOrderingComposer,
    $$SpeciesTableTableAnnotationComposer,
    $$SpeciesTableTableCreateCompanionBuilder,
    $$SpeciesTableTableUpdateCompanionBuilder,
    (
      SpeciesData,
      BaseReferences<_$AppDatabase, $SpeciesTableTable, SpeciesData>
    ),
    SpeciesData,
    PrefetchHooks Function()>;
typedef $$SyncQuarantineTableTableCreateCompanionBuilder
    = SyncQuarantineTableCompanion Function({
  required String id,
  required String tenantId,
  required String entityType,
  required String entityId,
  required String reason,
  required bool isRetryable,
  Value<String?> payload,
  Value<int> attempts,
  required DateTime firstSeenAt,
  required DateTime lastSeenAt,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$SyncQuarantineTableTableUpdateCompanionBuilder
    = SyncQuarantineTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> reason,
  Value<bool> isRetryable,
  Value<String?> payload,
  Value<int> attempts,
  Value<DateTime> firstSeenAt,
  Value<DateTime> lastSeenAt,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$SyncQuarantineTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQuarantineTableTable> {
  $$SyncQuarantineTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRetryable => $composableBuilder(
      column: $table.isRetryable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get firstSeenAt => $composableBuilder(
      column: $table.firstSeenAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$SyncQuarantineTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQuarantineTableTable> {
  $$SyncQuarantineTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRetryable => $composableBuilder(
      column: $table.isRetryable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get firstSeenAt => $composableBuilder(
      column: $table.firstSeenAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncQuarantineTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQuarantineTableTable> {
  $$SyncQuarantineTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<bool> get isRetryable => $composableBuilder(
      column: $table.isRetryable, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get firstSeenAt => $composableBuilder(
      column: $table.firstSeenAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQuarantineTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQuarantineTableTable,
    SyncQuarantineData,
    $$SyncQuarantineTableTableFilterComposer,
    $$SyncQuarantineTableTableOrderingComposer,
    $$SyncQuarantineTableTableAnnotationComposer,
    $$SyncQuarantineTableTableCreateCompanionBuilder,
    $$SyncQuarantineTableTableUpdateCompanionBuilder,
    (
      SyncQuarantineData,
      BaseReferences<_$AppDatabase, $SyncQuarantineTableTable,
          SyncQuarantineData>
    ),
    SyncQuarantineData,
    PrefetchHooks Function()> {
  $$SyncQuarantineTableTableTableManager(
      _$AppDatabase db, $SyncQuarantineTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQuarantineTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQuarantineTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQuarantineTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> reason = const Value.absent(),
            Value<bool> isRetryable = const Value.absent(),
            Value<String?> payload = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<DateTime> firstSeenAt = const Value.absent(),
            Value<DateTime> lastSeenAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQuarantineTableCompanion(
            id: id,
            tenantId: tenantId,
            entityType: entityType,
            entityId: entityId,
            reason: reason,
            isRetryable: isRetryable,
            payload: payload,
            attempts: attempts,
            firstSeenAt: firstSeenAt,
            lastSeenAt: lastSeenAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String entityType,
            required String entityId,
            required String reason,
            required bool isRetryable,
            Value<String?> payload = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            required DateTime firstSeenAt,
            required DateTime lastSeenAt,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQuarantineTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            entityType: entityType,
            entityId: entityId,
            reason: reason,
            isRetryable: isRetryable,
            payload: payload,
            attempts: attempts,
            firstSeenAt: firstSeenAt,
            lastSeenAt: lastSeenAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQuarantineTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQuarantineTableTable,
    SyncQuarantineData,
    $$SyncQuarantineTableTableFilterComposer,
    $$SyncQuarantineTableTableOrderingComposer,
    $$SyncQuarantineTableTableAnnotationComposer,
    $$SyncQuarantineTableTableCreateCompanionBuilder,
    $$SyncQuarantineTableTableUpdateCompanionBuilder,
    (
      SyncQuarantineData,
      BaseReferences<_$AppDatabase, $SyncQuarantineTableTable,
          SyncQuarantineData>
    ),
    SyncQuarantineData,
    PrefetchHooks Function()>;
typedef $$NotificationsTableTableCreateCompanionBuilder
    = NotificationsTableCompanion Function({
  required String id,
  required String tenantId,
  required String userId,
  required String type,
  required String title,
  required String body,
  required String entityType,
  required String entityId,
  Value<String> metaJson,
  Value<DateTime?> readAt,
  required DateTime createdAt,
  Value<bool> pendingReadSync,
  Value<int> rowid,
});
typedef $$NotificationsTableTableUpdateCompanionBuilder
    = NotificationsTableCompanion Function({
  Value<String> id,
  Value<String> tenantId,
  Value<String> userId,
  Value<String> type,
  Value<String> title,
  Value<String> body,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> metaJson,
  Value<DateTime?> readAt,
  Value<DateTime> createdAt,
  Value<bool> pendingReadSync,
  Value<int> rowid,
});

class $$NotificationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metaJson => $composableBuilder(
      column: $table.metaJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get readAt => $composableBuilder(
      column: $table.readAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get pendingReadSync => $composableBuilder(
      column: $table.pendingReadSync,
      builder: (column) => ColumnFilters(column));
}

class $$NotificationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tenantId => $composableBuilder(
      column: $table.tenantId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metaJson => $composableBuilder(
      column: $table.metaJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
      column: $table.readAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get pendingReadSync => $composableBuilder(
      column: $table.pendingReadSync,
      builder: (column) => ColumnOrderings(column));
}

class $$NotificationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTableTable> {
  $$NotificationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get metaJson =>
      $composableBuilder(column: $table.metaJson, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get pendingReadSync => $composableBuilder(
      column: $table.pendingReadSync, builder: (column) => column);
}

class $$NotificationsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NotificationsTableTable,
    NotificationData,
    $$NotificationsTableTableFilterComposer,
    $$NotificationsTableTableOrderingComposer,
    $$NotificationsTableTableAnnotationComposer,
    $$NotificationsTableTableCreateCompanionBuilder,
    $$NotificationsTableTableUpdateCompanionBuilder,
    (
      NotificationData,
      BaseReferences<_$AppDatabase, $NotificationsTableTable, NotificationData>
    ),
    NotificationData,
    PrefetchHooks Function()> {
  $$NotificationsTableTableTableManager(
      _$AppDatabase db, $NotificationsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> tenantId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> metaJson = const Value.absent(),
            Value<DateTime?> readAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> pendingReadSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NotificationsTableCompanion(
            id: id,
            tenantId: tenantId,
            userId: userId,
            type: type,
            title: title,
            body: body,
            entityType: entityType,
            entityId: entityId,
            metaJson: metaJson,
            readAt: readAt,
            createdAt: createdAt,
            pendingReadSync: pendingReadSync,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String tenantId,
            required String userId,
            required String type,
            required String title,
            required String body,
            required String entityType,
            required String entityId,
            Value<String> metaJson = const Value.absent(),
            Value<DateTime?> readAt = const Value.absent(),
            required DateTime createdAt,
            Value<bool> pendingReadSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NotificationsTableCompanion.insert(
            id: id,
            tenantId: tenantId,
            userId: userId,
            type: type,
            title: title,
            body: body,
            entityType: entityType,
            entityId: entityId,
            metaJson: metaJson,
            readAt: readAt,
            createdAt: createdAt,
            pendingReadSync: pendingReadSync,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NotificationsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NotificationsTableTable,
    NotificationData,
    $$NotificationsTableTableFilterComposer,
    $$NotificationsTableTableOrderingComposer,
    $$NotificationsTableTableAnnotationComposer,
    $$NotificationsTableTableCreateCompanionBuilder,
    $$NotificationsTableTableUpdateCompanionBuilder,
    (
      NotificationData,
      BaseReferences<_$AppDatabase, $NotificationsTableTable, NotificationData>
    ),
    NotificationData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db, _db.clientsTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db, _db.patientsTable);
  $$ClinicalCasesTableTableTableManager get clinicalCasesTable =>
      $$ClinicalCasesTableTableTableManager(_db, _db.clinicalCasesTable);
  $$VisitsTableTableTableManager get visitsTable =>
      $$VisitsTableTableTableManager(_db, _db.visitsTable);
  $$ClinicalProgressNotesTableTableTableManager
      get clinicalProgressNotesTable =>
          $$ClinicalProgressNotesTableTableTableManager(
              _db, _db.clinicalProgressNotesTable);
  $$DoseAdministrationsTableTableTableManager get doseAdministrationsTable =>
      $$DoseAdministrationsTableTableTableManager(
          _db, _db.doseAdministrationsTable);
  $$DiagnosesTableTableTableManager get diagnosesTable =>
      $$DiagnosesTableTableTableManager(_db, _db.diagnosesTable);
  $$MediaUploadQueueTableTableTableManager get mediaUploadQueueTable =>
      $$MediaUploadQueueTableTableTableManager(_db, _db.mediaUploadQueueTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(_db, _db.syncQueueTable);
  $$InventoryProductsTableTableTableManager get inventoryProductsTable =>
      $$InventoryProductsTableTableTableManager(
          _db, _db.inventoryProductsTable);
  $$InventoryBatchesTableTableTableManager get inventoryBatchesTable =>
      $$InventoryBatchesTableTableTableManager(_db, _db.inventoryBatchesTable);
  $$InventoryContainersTableTableTableManager get inventoryContainersTable =>
      $$InventoryContainersTableTableTableManager(
          _db, _db.inventoryContainersTable);
  $$InventoryMovementLedgerTableTableTableManager
      get inventoryMovementLedgerTable =>
          $$InventoryMovementLedgerTableTableTableManager(
              _db, _db.inventoryMovementLedgerTable);
  $$SpeciesTableTableTableManager get speciesTable =>
      $$SpeciesTableTableTableManager(_db, _db.speciesTable);
  $$SyncQuarantineTableTableTableManager get syncQuarantineTable =>
      $$SyncQuarantineTableTableTableManager(_db, _db.syncQuarantineTable);
  $$NotificationsTableTableTableManager get notificationsTable =>
      $$NotificationsTableTableTableManager(_db, _db.notificationsTable);
}
