// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProfsTable extends Profs with TableInfo<$ProfsTable, Prof> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    role,
    email,
    password,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prof> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prof map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prof(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfsTable createAlias(String alias) {
    return $ProfsTable(attachedDatabase, alias);
  }
}

class Prof extends DataClass implements Insertable<Prof> {
  final int id;
  final String username;
  final String role;
  final String email;
  final String password;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Prof({
    required this.id,
    required this.username,
    required this.role,
    required this.email,
    required this.password,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['username'] = Variable<String>(username);
    map['role'] = Variable<String>(role);
    map['email'] = Variable<String>(email);
    map['password'] = Variable<String>(password);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProfsCompanion toCompanion(bool nullToAbsent) {
    return ProfsCompanion(
      id: Value(id),
      username: Value(username),
      role: Value(role),
      email: Value(email),
      password: Value(password),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Prof.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prof(
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      role: serializer.fromJson<String>(json['role']),
      email: serializer.fromJson<String>(json['email']),
      password: serializer.fromJson<String>(json['password']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String>(username),
      'role': serializer.toJson<String>(role),
      'email': serializer.toJson<String>(email),
      'password': serializer.toJson<String>(password),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Prof copyWith({
    int? id,
    String? username,
    String? role,
    String? email,
    String? password,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Prof(
    id: id ?? this.id,
    username: username ?? this.username,
    role: role ?? this.role,
    email: email ?? this.email,
    password: password ?? this.password,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Prof copyWithCompanion(ProfsCompanion data) {
    return Prof(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      role: data.role.present ? data.role.value : this.role,
      email: data.email.present ? data.email.value : this.email,
      password: data.password.present ? data.password.value : this.password,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prof(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('role: $role, ')
          ..write('email: $email, ')
          ..write('password: $password, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, username, role, email, password, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prof &&
          other.id == this.id &&
          other.username == this.username &&
          other.role == this.role &&
          other.email == this.email &&
          other.password == this.password &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfsCompanion extends UpdateCompanion<Prof> {
  final Value<int> id;
  final Value<String> username;
  final Value<String> role;
  final Value<String> email;
  final Value<String> password;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProfsCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.role = const Value.absent(),
    this.email = const Value.absent(),
    this.password = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProfsCompanion.insert({
    this.id = const Value.absent(),
    required String username,
    required String role,
    required String email,
    required String password,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : username = Value(username),
       role = Value(role),
       email = Value(email),
       password = Value(password);
  static Insertable<Prof> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? role,
    Expression<String>? email,
    Expression<String>? password,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (role != null) 'role': role,
      if (email != null) 'email': email,
      if (password != null) 'password': password,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProfsCompanion copyWith({
    Value<int>? id,
    Value<String>? username,
    Value<String>? role,
    Value<String>? email,
    Value<String>? password,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProfsCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      role: role ?? this.role,
      email: email ?? this.email,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfsCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('role: $role, ')
          ..write('email: $email, ')
          ..write('password: $password, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $EtablissementsTable extends Etablissements
    with TableInfo<$EtablissementsTable, Etablissement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EtablissementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
    'nom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nom, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'etablissements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Etablissement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
        _nomMeta,
        nom.isAcceptableOrUnknown(data['nom']!, _nomMeta),
      );
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Etablissement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Etablissement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EtablissementsTable createAlias(String alias) {
    return $EtablissementsTable(attachedDatabase, alias);
  }
}

class Etablissement extends DataClass implements Insertable<Etablissement> {
  final int id;
  final String nom;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Etablissement({
    required this.id,
    required this.nom,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EtablissementsCompanion toCompanion(bool nullToAbsent) {
    return EtablissementsCompanion(
      id: Value(id),
      nom: Value(nom),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Etablissement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Etablissement(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Etablissement copyWith({
    int? id,
    String? nom,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Etablissement(
    id: id ?? this.id,
    nom: nom ?? this.nom,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Etablissement copyWithCompanion(EtablissementsCompanion data) {
    return Etablissement(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Etablissement(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nom, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Etablissement &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EtablissementsCompanion extends UpdateCompanion<Etablissement> {
  final Value<int> id;
  final Value<String> nom;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const EtablissementsCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  EtablissementsCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : nom = Value(nom);
  static Insertable<Etablissement> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  EtablissementsCompanion copyWith({
    Value<int>? id,
    Value<String>? nom,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return EtablissementsCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EtablissementsCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MatieresTable extends Matieres with TableInfo<$MatieresTable, Matiere> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MatieresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
    'nom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tarifMeta = const VerificationMeta('tarif');
  @override
  late final GeneratedColumn<double> tarif = GeneratedColumn<double>(
    'tarif',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nom, tarif, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'matieres';
  @override
  VerificationContext validateIntegrity(
    Insertable<Matiere> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
        _nomMeta,
        nom.isAcceptableOrUnknown(data['nom']!, _nomMeta),
      );
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('tarif')) {
      context.handle(
        _tarifMeta,
        tarif.isAcceptableOrUnknown(data['tarif']!, _tarifMeta),
      );
    } else if (isInserting) {
      context.missing(_tarifMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Matiere map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Matiere(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom'],
      )!,
      tarif: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tarif'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MatieresTable createAlias(String alias) {
    return $MatieresTable(attachedDatabase, alias);
  }
}

class Matiere extends DataClass implements Insertable<Matiere> {
  final int id;
  final String nom;
  final double tarif;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Matiere({
    required this.id,
    required this.nom,
    required this.tarif,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['tarif'] = Variable<double>(tarif);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MatieresCompanion toCompanion(bool nullToAbsent) {
    return MatieresCompanion(
      id: Value(id),
      nom: Value(nom),
      tarif: Value(tarif),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Matiere.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Matiere(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      tarif: serializer.fromJson<double>(json['tarif']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'tarif': serializer.toJson<double>(tarif),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Matiere copyWith({
    int? id,
    String? nom,
    double? tarif,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Matiere(
    id: id ?? this.id,
    nom: nom ?? this.nom,
    tarif: tarif ?? this.tarif,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Matiere copyWithCompanion(MatieresCompanion data) {
    return Matiere(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      tarif: data.tarif.present ? data.tarif.value : this.tarif,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Matiere(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('tarif: $tarif, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nom, tarif, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Matiere &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.tarif == this.tarif &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MatieresCompanion extends UpdateCompanion<Matiere> {
  final Value<int> id;
  final Value<String> nom;
  final Value<double> tarif;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MatieresCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.tarif = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MatieresCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    required double tarif,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : nom = Value(nom),
       tarif = Value(tarif);
  static Insertable<Matiere> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<double>? tarif,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (tarif != null) 'tarif': tarif,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MatieresCompanion copyWith({
    Value<int>? id,
    Value<String>? nom,
    Value<double>? tarif,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MatieresCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      tarif: tarif ?? this.tarif,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (tarif.present) {
      map['tarif'] = Variable<double>(tarif.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MatieresCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('tarif: $tarif, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ContratsTable extends Contrats with TableInfo<$ContratsTable, Contrat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContratsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _moisAnneeMeta = const VerificationMeta(
    'moisAnnee',
  );
  @override
  late final GeneratedColumn<String> moisAnnee = GeneratedColumn<String>(
    'mois_annee',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profIdMeta = const VerificationMeta('profId');
  @override
  late final GeneratedColumn<int> profId = GeneratedColumn<int>(
    'prof_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profs (id)',
    ),
  );
  static const VerificationMeta _etablissementIdMeta = const VerificationMeta(
    'etablissementId',
  );
  @override
  late final GeneratedColumn<int> etablissementId = GeneratedColumn<int>(
    'etablissement_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES etablissements (id)',
    ),
  );
  static const VerificationMeta _matiereIdMeta = const VerificationMeta(
    'matiereId',
  );
  @override
  late final GeneratedColumn<int> matiereId = GeneratedColumn<int>(
    'matiere_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES matieres (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moisAnnee,
    profId,
    etablissementId,
    matiereId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contrats';
  @override
  VerificationContext validateIntegrity(
    Insertable<Contrat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mois_annee')) {
      context.handle(
        _moisAnneeMeta,
        moisAnnee.isAcceptableOrUnknown(data['mois_annee']!, _moisAnneeMeta),
      );
    } else if (isInserting) {
      context.missing(_moisAnneeMeta);
    }
    if (data.containsKey('prof_id')) {
      context.handle(
        _profIdMeta,
        profId.isAcceptableOrUnknown(data['prof_id']!, _profIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profIdMeta);
    }
    if (data.containsKey('etablissement_id')) {
      context.handle(
        _etablissementIdMeta,
        etablissementId.isAcceptableOrUnknown(
          data['etablissement_id']!,
          _etablissementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_etablissementIdMeta);
    }
    if (data.containsKey('matiere_id')) {
      context.handle(
        _matiereIdMeta,
        matiereId.isAcceptableOrUnknown(data['matiere_id']!, _matiereIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matiereIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contrat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contrat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      moisAnnee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mois_annee'],
      )!,
      profId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prof_id'],
      )!,
      etablissementId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}etablissement_id'],
      )!,
      matiereId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}matiere_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ContratsTable createAlias(String alias) {
    return $ContratsTable(attachedDatabase, alias);
  }
}

class Contrat extends DataClass implements Insertable<Contrat> {
  final int id;
  final String moisAnnee;
  final int profId;
  final int etablissementId;
  final int matiereId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Contrat({
    required this.id,
    required this.moisAnnee,
    required this.profId,
    required this.etablissementId,
    required this.matiereId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mois_annee'] = Variable<String>(moisAnnee);
    map['prof_id'] = Variable<int>(profId);
    map['etablissement_id'] = Variable<int>(etablissementId);
    map['matiere_id'] = Variable<int>(matiereId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ContratsCompanion toCompanion(bool nullToAbsent) {
    return ContratsCompanion(
      id: Value(id),
      moisAnnee: Value(moisAnnee),
      profId: Value(profId),
      etablissementId: Value(etablissementId),
      matiereId: Value(matiereId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Contrat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contrat(
      id: serializer.fromJson<int>(json['id']),
      moisAnnee: serializer.fromJson<String>(json['moisAnnee']),
      profId: serializer.fromJson<int>(json['profId']),
      etablissementId: serializer.fromJson<int>(json['etablissementId']),
      matiereId: serializer.fromJson<int>(json['matiereId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'moisAnnee': serializer.toJson<String>(moisAnnee),
      'profId': serializer.toJson<int>(profId),
      'etablissementId': serializer.toJson<int>(etablissementId),
      'matiereId': serializer.toJson<int>(matiereId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Contrat copyWith({
    int? id,
    String? moisAnnee,
    int? profId,
    int? etablissementId,
    int? matiereId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Contrat(
    id: id ?? this.id,
    moisAnnee: moisAnnee ?? this.moisAnnee,
    profId: profId ?? this.profId,
    etablissementId: etablissementId ?? this.etablissementId,
    matiereId: matiereId ?? this.matiereId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Contrat copyWithCompanion(ContratsCompanion data) {
    return Contrat(
      id: data.id.present ? data.id.value : this.id,
      moisAnnee: data.moisAnnee.present ? data.moisAnnee.value : this.moisAnnee,
      profId: data.profId.present ? data.profId.value : this.profId,
      etablissementId: data.etablissementId.present
          ? data.etablissementId.value
          : this.etablissementId,
      matiereId: data.matiereId.present ? data.matiereId.value : this.matiereId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contrat(')
          ..write('id: $id, ')
          ..write('moisAnnee: $moisAnnee, ')
          ..write('profId: $profId, ')
          ..write('etablissementId: $etablissementId, ')
          ..write('matiereId: $matiereId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moisAnnee,
    profId,
    etablissementId,
    matiereId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contrat &&
          other.id == this.id &&
          other.moisAnnee == this.moisAnnee &&
          other.profId == this.profId &&
          other.etablissementId == this.etablissementId &&
          other.matiereId == this.matiereId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ContratsCompanion extends UpdateCompanion<Contrat> {
  final Value<int> id;
  final Value<String> moisAnnee;
  final Value<int> profId;
  final Value<int> etablissementId;
  final Value<int> matiereId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ContratsCompanion({
    this.id = const Value.absent(),
    this.moisAnnee = const Value.absent(),
    this.profId = const Value.absent(),
    this.etablissementId = const Value.absent(),
    this.matiereId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ContratsCompanion.insert({
    this.id = const Value.absent(),
    required String moisAnnee,
    required int profId,
    required int etablissementId,
    required int matiereId,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : moisAnnee = Value(moisAnnee),
       profId = Value(profId),
       etablissementId = Value(etablissementId),
       matiereId = Value(matiereId);
  static Insertable<Contrat> custom({
    Expression<int>? id,
    Expression<String>? moisAnnee,
    Expression<int>? profId,
    Expression<int>? etablissementId,
    Expression<int>? matiereId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moisAnnee != null) 'mois_annee': moisAnnee,
      if (profId != null) 'prof_id': profId,
      if (etablissementId != null) 'etablissement_id': etablissementId,
      if (matiereId != null) 'matiere_id': matiereId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ContratsCompanion copyWith({
    Value<int>? id,
    Value<String>? moisAnnee,
    Value<int>? profId,
    Value<int>? etablissementId,
    Value<int>? matiereId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ContratsCompanion(
      id: id ?? this.id,
      moisAnnee: moisAnnee ?? this.moisAnnee,
      profId: profId ?? this.profId,
      etablissementId: etablissementId ?? this.etablissementId,
      matiereId: matiereId ?? this.matiereId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (moisAnnee.present) {
      map['mois_annee'] = Variable<String>(moisAnnee.value);
    }
    if (profId.present) {
      map['prof_id'] = Variable<int>(profId.value);
    }
    if (etablissementId.present) {
      map['etablissement_id'] = Variable<int>(etablissementId.value);
    }
    if (matiereId.present) {
      map['matiere_id'] = Variable<int>(matiereId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContratsCompanion(')
          ..write('id: $id, ')
          ..write('moisAnnee: $moisAnnee, ')
          ..write('profId: $profId, ')
          ..write('etablissementId: $etablissementId, ')
          ..write('matiereId: $matiereId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SeancesTable extends Seances with TableInfo<$SeancesTable, Seance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contratIdMeta = const VerificationMeta(
    'contratId',
  );
  @override
  late final GeneratedColumn<int> contratId = GeneratedColumn<int>(
    'contrat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contrats (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nbrHeuresMeta = const VerificationMeta(
    'nbrHeures',
  );
  @override
  late final GeneratedColumn<double> nbrHeures = GeneratedColumn<double>(
    'nbr_heures',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contratId,
    date,
    nbrHeures,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seances';
  @override
  VerificationContext validateIntegrity(
    Insertable<Seance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contrat_id')) {
      context.handle(
        _contratIdMeta,
        contratId.isAcceptableOrUnknown(data['contrat_id']!, _contratIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contratIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('nbr_heures')) {
      context.handle(
        _nbrHeuresMeta,
        nbrHeures.isAcceptableOrUnknown(data['nbr_heures']!, _nbrHeuresMeta),
      );
    } else if (isInserting) {
      context.missing(_nbrHeuresMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Seance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Seance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contratId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contrat_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      nbrHeures: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nbr_heures'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SeancesTable createAlias(String alias) {
    return $SeancesTable(attachedDatabase, alias);
  }
}

class Seance extends DataClass implements Insertable<Seance> {
  final int id;
  final int contratId;
  final DateTime date;
  final double nbrHeures;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Seance({
    required this.id,
    required this.contratId,
    required this.date,
    required this.nbrHeures,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contrat_id'] = Variable<int>(contratId);
    map['date'] = Variable<DateTime>(date);
    map['nbr_heures'] = Variable<double>(nbrHeures);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SeancesCompanion toCompanion(bool nullToAbsent) {
    return SeancesCompanion(
      id: Value(id),
      contratId: Value(contratId),
      date: Value(date),
      nbrHeures: Value(nbrHeures),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Seance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Seance(
      id: serializer.fromJson<int>(json['id']),
      contratId: serializer.fromJson<int>(json['contratId']),
      date: serializer.fromJson<DateTime>(json['date']),
      nbrHeures: serializer.fromJson<double>(json['nbrHeures']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contratId': serializer.toJson<int>(contratId),
      'date': serializer.toJson<DateTime>(date),
      'nbrHeures': serializer.toJson<double>(nbrHeures),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Seance copyWith({
    int? id,
    int? contratId,
    DateTime? date,
    double? nbrHeures,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Seance(
    id: id ?? this.id,
    contratId: contratId ?? this.contratId,
    date: date ?? this.date,
    nbrHeures: nbrHeures ?? this.nbrHeures,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Seance copyWithCompanion(SeancesCompanion data) {
    return Seance(
      id: data.id.present ? data.id.value : this.id,
      contratId: data.contratId.present ? data.contratId.value : this.contratId,
      date: data.date.present ? data.date.value : this.date,
      nbrHeures: data.nbrHeures.present ? data.nbrHeures.value : this.nbrHeures,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Seance(')
          ..write('id: $id, ')
          ..write('contratId: $contratId, ')
          ..write('date: $date, ')
          ..write('nbrHeures: $nbrHeures, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, contratId, date, nbrHeures, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Seance &&
          other.id == this.id &&
          other.contratId == this.contratId &&
          other.date == this.date &&
          other.nbrHeures == this.nbrHeures &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SeancesCompanion extends UpdateCompanion<Seance> {
  final Value<int> id;
  final Value<int> contratId;
  final Value<DateTime> date;
  final Value<double> nbrHeures;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SeancesCompanion({
    this.id = const Value.absent(),
    this.contratId = const Value.absent(),
    this.date = const Value.absent(),
    this.nbrHeures = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SeancesCompanion.insert({
    this.id = const Value.absent(),
    required int contratId,
    required DateTime date,
    required double nbrHeures,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : contratId = Value(contratId),
       date = Value(date),
       nbrHeures = Value(nbrHeures);
  static Insertable<Seance> custom({
    Expression<int>? id,
    Expression<int>? contratId,
    Expression<DateTime>? date,
    Expression<double>? nbrHeures,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contratId != null) 'contrat_id': contratId,
      if (date != null) 'date': date,
      if (nbrHeures != null) 'nbr_heures': nbrHeures,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SeancesCompanion copyWith({
    Value<int>? id,
    Value<int>? contratId,
    Value<DateTime>? date,
    Value<double>? nbrHeures,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SeancesCompanion(
      id: id ?? this.id,
      contratId: contratId ?? this.contratId,
      date: date ?? this.date,
      nbrHeures: nbrHeures ?? this.nbrHeures,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contratId.present) {
      map['contrat_id'] = Variable<int>(contratId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (nbrHeures.present) {
      map['nbr_heures'] = Variable<double>(nbrHeures.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeancesCompanion(')
          ..write('id: $id, ')
          ..write('contratId: $contratId, ')
          ..write('date: $date, ')
          ..write('nbrHeures: $nbrHeures, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StudentsTable extends Students with TableInfo<$StudentsTable, Student> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pointsMeta = const VerificationMeta('points');
  @override
  late final GeneratedColumn<int> points = GeneratedColumn<int>(
    'points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _profIdMeta = const VerificationMeta('profId');
  @override
  late final GeneratedColumn<int> profId = GeneratedColumn<int>(
    'prof_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profs (id)',
    ),
  );
  static const VerificationMeta _etablissementIdMeta = const VerificationMeta(
    'etablissementId',
  );
  @override
  late final GeneratedColumn<int> etablissementId = GeneratedColumn<int>(
    'etablissement_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES etablissements (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    points,
    profId,
    etablissementId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<Student> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('points')) {
      context.handle(
        _pointsMeta,
        points.isAcceptableOrUnknown(data['points']!, _pointsMeta),
      );
    }
    if (data.containsKey('prof_id')) {
      context.handle(
        _profIdMeta,
        profId.isAcceptableOrUnknown(data['prof_id']!, _profIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profIdMeta);
    }
    if (data.containsKey('etablissement_id')) {
      context.handle(
        _etablissementIdMeta,
        etablissementId.isAcceptableOrUnknown(
          data['etablissement_id']!,
          _etablissementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_etablissementIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Student map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Student(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      points: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}points'],
      )!,
      profId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prof_id'],
      )!,
      etablissementId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}etablissement_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }
}

class Student extends DataClass implements Insertable<Student> {
  final int id;
  final String name;
  final int points;
  final int profId;
  final int etablissementId;
  final DateTime createdAt;
  const Student({
    required this.id,
    required this.name,
    required this.points,
    required this.profId,
    required this.etablissementId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['points'] = Variable<int>(points);
    map['prof_id'] = Variable<int>(profId);
    map['etablissement_id'] = Variable<int>(etablissementId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      name: Value(name),
      points: Value(points),
      profId: Value(profId),
      etablissementId: Value(etablissementId),
      createdAt: Value(createdAt),
    );
  }

  factory Student.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Student(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      points: serializer.fromJson<int>(json['points']),
      profId: serializer.fromJson<int>(json['profId']),
      etablissementId: serializer.fromJson<int>(json['etablissementId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'points': serializer.toJson<int>(points),
      'profId': serializer.toJson<int>(profId),
      'etablissementId': serializer.toJson<int>(etablissementId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Student copyWith({
    int? id,
    String? name,
    int? points,
    int? profId,
    int? etablissementId,
    DateTime? createdAt,
  }) => Student(
    id: id ?? this.id,
    name: name ?? this.name,
    points: points ?? this.points,
    profId: profId ?? this.profId,
    etablissementId: etablissementId ?? this.etablissementId,
    createdAt: createdAt ?? this.createdAt,
  );
  Student copyWithCompanion(StudentsCompanion data) {
    return Student(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      points: data.points.present ? data.points.value : this.points,
      profId: data.profId.present ? data.profId.value : this.profId,
      etablissementId: data.etablissementId.present
          ? data.etablissementId.value
          : this.etablissementId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Student(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('points: $points, ')
          ..write('profId: $profId, ')
          ..write('etablissementId: $etablissementId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, points, profId, etablissementId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Student &&
          other.id == this.id &&
          other.name == this.name &&
          other.points == this.points &&
          other.profId == this.profId &&
          other.etablissementId == this.etablissementId &&
          other.createdAt == this.createdAt);
}

class StudentsCompanion extends UpdateCompanion<Student> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> points;
  final Value<int> profId;
  final Value<int> etablissementId;
  final Value<DateTime> createdAt;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.points = const Value.absent(),
    this.profId = const Value.absent(),
    this.etablissementId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.points = const Value.absent(),
    required int profId,
    required int etablissementId,
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       profId = Value(profId),
       etablissementId = Value(etablissementId);
  static Insertable<Student> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? points,
    Expression<int>? profId,
    Expression<int>? etablissementId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (points != null) 'points': points,
      if (profId != null) 'prof_id': profId,
      if (etablissementId != null) 'etablissement_id': etablissementId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StudentsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? points,
    Value<int>? profId,
    Value<int>? etablissementId,
    Value<DateTime>? createdAt,
  }) {
    return StudentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      points: points ?? this.points,
      profId: profId ?? this.profId,
      etablissementId: etablissementId ?? this.etablissementId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (points.present) {
      map['points'] = Variable<int>(points.value);
    }
    if (profId.present) {
      map['prof_id'] = Variable<int>(profId.value);
    }
    if (etablissementId.present) {
      map['etablissement_id'] = Variable<int>(etablissementId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('points: $points, ')
          ..write('profId: $profId, ')
          ..write('etablissementId: $etablissementId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfsTable profs = $ProfsTable(this);
  late final $EtablissementsTable etablissements = $EtablissementsTable(this);
  late final $MatieresTable matieres = $MatieresTable(this);
  late final $ContratsTable contrats = $ContratsTable(this);
  late final $SeancesTable seances = $SeancesTable(this);
  late final $StudentsTable students = $StudentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profs,
    etablissements,
    matieres,
    contrats,
    seances,
    students,
  ];
}

typedef $$ProfsTableCreateCompanionBuilder =
    ProfsCompanion Function({
      Value<int> id,
      required String username,
      required String role,
      required String email,
      required String password,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ProfsTableUpdateCompanionBuilder =
    ProfsCompanion Function({
      Value<int> id,
      Value<String> username,
      Value<String> role,
      Value<String> email,
      Value<String> password,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ProfsTableReferences
    extends BaseReferences<_$AppDatabase, $ProfsTable, Prof> {
  $$ProfsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ContratsTable, List<Contrat>> _contratsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.contrats,
    aliasName: $_aliasNameGenerator(db.profs.id, db.contrats.profId),
  );

  $$ContratsTableProcessedTableManager get contratsRefs {
    final manager = $$ContratsTableTableManager(
      $_db,
      $_db.contrats,
    ).filter((f) => f.profId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_contratsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentsTable, List<Student>> _studentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.students,
    aliasName: $_aliasNameGenerator(db.profs.id, db.students.profId),
  );

  $$StudentsTableProcessedTableManager get studentsRefs {
    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.profId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProfsTableFilterComposer extends Composer<_$AppDatabase, $ProfsTable> {
  $$ProfsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> contratsRefs(
    Expression<bool> Function($$ContratsTableFilterComposer f) f,
  ) {
    final $$ContratsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.profId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableFilterComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentsRefs(
    Expression<bool> Function($$StudentsTableFilterComposer f) f,
  ) {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.profId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfsTable> {
  $$ProfsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfsTable> {
  $$ProfsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> contratsRefs<T extends Object>(
    Expression<T> Function($$ContratsTableAnnotationComposer a) f,
  ) {
    final $$ContratsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.profId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableAnnotationComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentsRefs<T extends Object>(
    Expression<T> Function($$StudentsTableAnnotationComposer a) f,
  ) {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.profId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfsTable,
          Prof,
          $$ProfsTableFilterComposer,
          $$ProfsTableOrderingComposer,
          $$ProfsTableAnnotationComposer,
          $$ProfsTableCreateCompanionBuilder,
          $$ProfsTableUpdateCompanionBuilder,
          (Prof, $$ProfsTableReferences),
          Prof,
          PrefetchHooks Function({bool contratsRefs, bool studentsRefs})
        > {
  $$ProfsTableTableManager(_$AppDatabase db, $ProfsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProfsCompanion(
                id: id,
                username: username,
                role: role,
                email: email,
                password: password,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String username,
                required String role,
                required String email,
                required String password,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProfsCompanion.insert(
                id: id,
                username: username,
                role: role,
                email: email,
                password: password,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ProfsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({contratsRefs = false, studentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (contratsRefs) db.contrats,
                    if (studentsRefs) db.students,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (contratsRefs)
                        await $_getPrefetchedData<Prof, $ProfsTable, Contrat>(
                          currentTable: table,
                          referencedTable: $$ProfsTableReferences
                              ._contratsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfsTableReferences(
                                db,
                                table,
                                p0,
                              ).contratsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentsRefs)
                        await $_getPrefetchedData<Prof, $ProfsTable, Student>(
                          currentTable: table,
                          referencedTable: $$ProfsTableReferences
                              ._studentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.profId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProfsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfsTable,
      Prof,
      $$ProfsTableFilterComposer,
      $$ProfsTableOrderingComposer,
      $$ProfsTableAnnotationComposer,
      $$ProfsTableCreateCompanionBuilder,
      $$ProfsTableUpdateCompanionBuilder,
      (Prof, $$ProfsTableReferences),
      Prof,
      PrefetchHooks Function({bool contratsRefs, bool studentsRefs})
    >;
typedef $$EtablissementsTableCreateCompanionBuilder =
    EtablissementsCompanion Function({
      Value<int> id,
      required String nom,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$EtablissementsTableUpdateCompanionBuilder =
    EtablissementsCompanion Function({
      Value<int> id,
      Value<String> nom,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$EtablissementsTableReferences
    extends BaseReferences<_$AppDatabase, $EtablissementsTable, Etablissement> {
  $$EtablissementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ContratsTable, List<Contrat>> _contratsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.contrats,
    aliasName: $_aliasNameGenerator(
      db.etablissements.id,
      db.contrats.etablissementId,
    ),
  );

  $$ContratsTableProcessedTableManager get contratsRefs {
    final manager = $$ContratsTableTableManager(
      $_db,
      $_db.contrats,
    ).filter((f) => f.etablissementId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_contratsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentsTable, List<Student>> _studentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.students,
    aliasName: $_aliasNameGenerator(
      db.etablissements.id,
      db.students.etablissementId,
    ),
  );

  $$StudentsTableProcessedTableManager get studentsRefs {
    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.etablissementId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EtablissementsTableFilterComposer
    extends Composer<_$AppDatabase, $EtablissementsTable> {
  $$EtablissementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> contratsRefs(
    Expression<bool> Function($$ContratsTableFilterComposer f) f,
  ) {
    final $$ContratsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.etablissementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableFilterComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentsRefs(
    Expression<bool> Function($$StudentsTableFilterComposer f) f,
  ) {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.etablissementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EtablissementsTableOrderingComposer
    extends Composer<_$AppDatabase, $EtablissementsTable> {
  $$EtablissementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EtablissementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EtablissementsTable> {
  $$EtablissementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> contratsRefs<T extends Object>(
    Expression<T> Function($$ContratsTableAnnotationComposer a) f,
  ) {
    final $$ContratsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.etablissementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableAnnotationComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentsRefs<T extends Object>(
    Expression<T> Function($$StudentsTableAnnotationComposer a) f,
  ) {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.etablissementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EtablissementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EtablissementsTable,
          Etablissement,
          $$EtablissementsTableFilterComposer,
          $$EtablissementsTableOrderingComposer,
          $$EtablissementsTableAnnotationComposer,
          $$EtablissementsTableCreateCompanionBuilder,
          $$EtablissementsTableUpdateCompanionBuilder,
          (Etablissement, $$EtablissementsTableReferences),
          Etablissement,
          PrefetchHooks Function({bool contratsRefs, bool studentsRefs})
        > {
  $$EtablissementsTableTableManager(
    _$AppDatabase db,
    $EtablissementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EtablissementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EtablissementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EtablissementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nom = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => EtablissementsCompanion(
                id: id,
                nom: nom,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nom,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => EtablissementsCompanion.insert(
                id: id,
                nom: nom,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EtablissementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({contratsRefs = false, studentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (contratsRefs) db.contrats,
                    if (studentsRefs) db.students,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (contratsRefs)
                        await $_getPrefetchedData<
                          Etablissement,
                          $EtablissementsTable,
                          Contrat
                        >(
                          currentTable: table,
                          referencedTable: $$EtablissementsTableReferences
                              ._contratsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EtablissementsTableReferences(
                                db,
                                table,
                                p0,
                              ).contratsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.etablissementId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentsRefs)
                        await $_getPrefetchedData<
                          Etablissement,
                          $EtablissementsTable,
                          Student
                        >(
                          currentTable: table,
                          referencedTable: $$EtablissementsTableReferences
                              ._studentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EtablissementsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.etablissementId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EtablissementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EtablissementsTable,
      Etablissement,
      $$EtablissementsTableFilterComposer,
      $$EtablissementsTableOrderingComposer,
      $$EtablissementsTableAnnotationComposer,
      $$EtablissementsTableCreateCompanionBuilder,
      $$EtablissementsTableUpdateCompanionBuilder,
      (Etablissement, $$EtablissementsTableReferences),
      Etablissement,
      PrefetchHooks Function({bool contratsRefs, bool studentsRefs})
    >;
typedef $$MatieresTableCreateCompanionBuilder =
    MatieresCompanion Function({
      Value<int> id,
      required String nom,
      required double tarif,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$MatieresTableUpdateCompanionBuilder =
    MatieresCompanion Function({
      Value<int> id,
      Value<String> nom,
      Value<double> tarif,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$MatieresTableReferences
    extends BaseReferences<_$AppDatabase, $MatieresTable, Matiere> {
  $$MatieresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ContratsTable, List<Contrat>> _contratsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.contrats,
    aliasName: $_aliasNameGenerator(db.matieres.id, db.contrats.matiereId),
  );

  $$ContratsTableProcessedTableManager get contratsRefs {
    final manager = $$ContratsTableTableManager(
      $_db,
      $_db.contrats,
    ).filter((f) => f.matiereId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_contratsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MatieresTableFilterComposer
    extends Composer<_$AppDatabase, $MatieresTable> {
  $$MatieresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tarif => $composableBuilder(
    column: $table.tarif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> contratsRefs(
    Expression<bool> Function($$ContratsTableFilterComposer f) f,
  ) {
    final $$ContratsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.matiereId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableFilterComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MatieresTableOrderingComposer
    extends Composer<_$AppDatabase, $MatieresTable> {
  $$MatieresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tarif => $composableBuilder(
    column: $table.tarif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MatieresTableAnnotationComposer
    extends Composer<_$AppDatabase, $MatieresTable> {
  $$MatieresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<double> get tarif =>
      $composableBuilder(column: $table.tarif, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> contratsRefs<T extends Object>(
    Expression<T> Function($$ContratsTableAnnotationComposer a) f,
  ) {
    final $$ContratsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.matiereId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableAnnotationComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MatieresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MatieresTable,
          Matiere,
          $$MatieresTableFilterComposer,
          $$MatieresTableOrderingComposer,
          $$MatieresTableAnnotationComposer,
          $$MatieresTableCreateCompanionBuilder,
          $$MatieresTableUpdateCompanionBuilder,
          (Matiere, $$MatieresTableReferences),
          Matiere,
          PrefetchHooks Function({bool contratsRefs})
        > {
  $$MatieresTableTableManager(_$AppDatabase db, $MatieresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MatieresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MatieresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MatieresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nom = const Value.absent(),
                Value<double> tarif = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MatieresCompanion(
                id: id,
                nom: nom,
                tarif: tarif,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nom,
                required double tarif,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MatieresCompanion.insert(
                id: id,
                nom: nom,
                tarif: tarif,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MatieresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({contratsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (contratsRefs) db.contrats],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (contratsRefs)
                    await $_getPrefetchedData<Matiere, $MatieresTable, Contrat>(
                      currentTable: table,
                      referencedTable: $$MatieresTableReferences
                          ._contratsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MatieresTableReferences(db, table, p0).contratsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.matiereId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MatieresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MatieresTable,
      Matiere,
      $$MatieresTableFilterComposer,
      $$MatieresTableOrderingComposer,
      $$MatieresTableAnnotationComposer,
      $$MatieresTableCreateCompanionBuilder,
      $$MatieresTableUpdateCompanionBuilder,
      (Matiere, $$MatieresTableReferences),
      Matiere,
      PrefetchHooks Function({bool contratsRefs})
    >;
typedef $$ContratsTableCreateCompanionBuilder =
    ContratsCompanion Function({
      Value<int> id,
      required String moisAnnee,
      required int profId,
      required int etablissementId,
      required int matiereId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ContratsTableUpdateCompanionBuilder =
    ContratsCompanion Function({
      Value<int> id,
      Value<String> moisAnnee,
      Value<int> profId,
      Value<int> etablissementId,
      Value<int> matiereId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ContratsTableReferences
    extends BaseReferences<_$AppDatabase, $ContratsTable, Contrat> {
  $$ContratsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfsTable _profIdTable(_$AppDatabase db) => db.profs.createAlias(
    $_aliasNameGenerator(db.contrats.profId, db.profs.id),
  );

  $$ProfsTableProcessedTableManager get profId {
    final $_column = $_itemColumn<int>('prof_id')!;

    final manager = $$ProfsTableTableManager(
      $_db,
      $_db.profs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EtablissementsTable _etablissementIdTable(_$AppDatabase db) =>
      db.etablissements.createAlias(
        $_aliasNameGenerator(db.contrats.etablissementId, db.etablissements.id),
      );

  $$EtablissementsTableProcessedTableManager get etablissementId {
    final $_column = $_itemColumn<int>('etablissement_id')!;

    final manager = $$EtablissementsTableTableManager(
      $_db,
      $_db.etablissements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_etablissementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MatieresTable _matiereIdTable(_$AppDatabase db) => db.matieres
      .createAlias($_aliasNameGenerator(db.contrats.matiereId, db.matieres.id));

  $$MatieresTableProcessedTableManager get matiereId {
    final $_column = $_itemColumn<int>('matiere_id')!;

    final manager = $$MatieresTableTableManager(
      $_db,
      $_db.matieres,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matiereIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SeancesTable, List<Seance>> _seancesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.seances,
    aliasName: $_aliasNameGenerator(db.contrats.id, db.seances.contratId),
  );

  $$SeancesTableProcessedTableManager get seancesRefs {
    final manager = $$SeancesTableTableManager(
      $_db,
      $_db.seances,
    ).filter((f) => f.contratId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_seancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContratsTableFilterComposer
    extends Composer<_$AppDatabase, $ContratsTable> {
  $$ContratsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moisAnnee => $composableBuilder(
    column: $table.moisAnnee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfsTableFilterComposer get profId {
    final $$ProfsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableFilterComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableFilterComposer get etablissementId {
    final $$EtablissementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableFilterComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MatieresTableFilterComposer get matiereId {
    final $$MatieresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matiereId,
      referencedTable: $db.matieres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatieresTableFilterComposer(
            $db: $db,
            $table: $db.matieres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> seancesRefs(
    Expression<bool> Function($$SeancesTableFilterComposer f) f,
  ) {
    final $$SeancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seances,
      getReferencedColumn: (t) => t.contratId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeancesTableFilterComposer(
            $db: $db,
            $table: $db.seances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContratsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContratsTable> {
  $$ContratsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moisAnnee => $composableBuilder(
    column: $table.moisAnnee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfsTableOrderingComposer get profId {
    final $$ProfsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableOrderingComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableOrderingComposer get etablissementId {
    final $$EtablissementsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableOrderingComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MatieresTableOrderingComposer get matiereId {
    final $$MatieresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matiereId,
      referencedTable: $db.matieres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatieresTableOrderingComposer(
            $db: $db,
            $table: $db.matieres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContratsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContratsTable> {
  $$ContratsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moisAnnee =>
      $composableBuilder(column: $table.moisAnnee, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfsTableAnnotationComposer get profId {
    final $$ProfsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableAnnotationComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableAnnotationComposer get etablissementId {
    final $$EtablissementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableAnnotationComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MatieresTableAnnotationComposer get matiereId {
    final $$MatieresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matiereId,
      referencedTable: $db.matieres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatieresTableAnnotationComposer(
            $db: $db,
            $table: $db.matieres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> seancesRefs<T extends Object>(
    Expression<T> Function($$SeancesTableAnnotationComposer a) f,
  ) {
    final $$SeancesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seances,
      getReferencedColumn: (t) => t.contratId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeancesTableAnnotationComposer(
            $db: $db,
            $table: $db.seances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContratsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContratsTable,
          Contrat,
          $$ContratsTableFilterComposer,
          $$ContratsTableOrderingComposer,
          $$ContratsTableAnnotationComposer,
          $$ContratsTableCreateCompanionBuilder,
          $$ContratsTableUpdateCompanionBuilder,
          (Contrat, $$ContratsTableReferences),
          Contrat,
          PrefetchHooks Function({
            bool profId,
            bool etablissementId,
            bool matiereId,
            bool seancesRefs,
          })
        > {
  $$ContratsTableTableManager(_$AppDatabase db, $ContratsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContratsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContratsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContratsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> moisAnnee = const Value.absent(),
                Value<int> profId = const Value.absent(),
                Value<int> etablissementId = const Value.absent(),
                Value<int> matiereId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ContratsCompanion(
                id: id,
                moisAnnee: moisAnnee,
                profId: profId,
                etablissementId: etablissementId,
                matiereId: matiereId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String moisAnnee,
                required int profId,
                required int etablissementId,
                required int matiereId,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ContratsCompanion.insert(
                id: id,
                moisAnnee: moisAnnee,
                profId: profId,
                etablissementId: etablissementId,
                matiereId: matiereId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ContratsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profId = false,
                etablissementId = false,
                matiereId = false,
                seancesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (seancesRefs) db.seances],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (profId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.profId,
                                    referencedTable: $$ContratsTableReferences
                                        ._profIdTable(db),
                                    referencedColumn: $$ContratsTableReferences
                                        ._profIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (etablissementId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.etablissementId,
                                    referencedTable: $$ContratsTableReferences
                                        ._etablissementIdTable(db),
                                    referencedColumn: $$ContratsTableReferences
                                        ._etablissementIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (matiereId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.matiereId,
                                    referencedTable: $$ContratsTableReferences
                                        ._matiereIdTable(db),
                                    referencedColumn: $$ContratsTableReferences
                                        ._matiereIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (seancesRefs)
                        await $_getPrefetchedData<
                          Contrat,
                          $ContratsTable,
                          Seance
                        >(
                          currentTable: table,
                          referencedTable: $$ContratsTableReferences
                              ._seancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ContratsTableReferences(
                                db,
                                table,
                                p0,
                              ).seancesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.contratId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ContratsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContratsTable,
      Contrat,
      $$ContratsTableFilterComposer,
      $$ContratsTableOrderingComposer,
      $$ContratsTableAnnotationComposer,
      $$ContratsTableCreateCompanionBuilder,
      $$ContratsTableUpdateCompanionBuilder,
      (Contrat, $$ContratsTableReferences),
      Contrat,
      PrefetchHooks Function({
        bool profId,
        bool etablissementId,
        bool matiereId,
        bool seancesRefs,
      })
    >;
typedef $$SeancesTableCreateCompanionBuilder =
    SeancesCompanion Function({
      Value<int> id,
      required int contratId,
      required DateTime date,
      required double nbrHeures,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$SeancesTableUpdateCompanionBuilder =
    SeancesCompanion Function({
      Value<int> id,
      Value<int> contratId,
      Value<DateTime> date,
      Value<double> nbrHeures,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SeancesTableReferences
    extends BaseReferences<_$AppDatabase, $SeancesTable, Seance> {
  $$SeancesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ContratsTable _contratIdTable(_$AppDatabase db) => db.contrats
      .createAlias($_aliasNameGenerator(db.seances.contratId, db.contrats.id));

  $$ContratsTableProcessedTableManager get contratId {
    final $_column = $_itemColumn<int>('contrat_id')!;

    final manager = $$ContratsTableTableManager(
      $_db,
      $_db.contrats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_contratIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SeancesTableFilterComposer
    extends Composer<_$AppDatabase, $SeancesTable> {
  $$SeancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nbrHeures => $composableBuilder(
    column: $table.nbrHeures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ContratsTableFilterComposer get contratId {
    final $$ContratsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contratId,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableFilterComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeancesTableOrderingComposer
    extends Composer<_$AppDatabase, $SeancesTable> {
  $$SeancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nbrHeures => $composableBuilder(
    column: $table.nbrHeures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ContratsTableOrderingComposer get contratId {
    final $$ContratsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contratId,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableOrderingComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SeancesTable> {
  $$SeancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get nbrHeures =>
      $composableBuilder(column: $table.nbrHeures, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ContratsTableAnnotationComposer get contratId {
    final $$ContratsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contratId,
      referencedTable: $db.contrats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContratsTableAnnotationComposer(
            $db: $db,
            $table: $db.contrats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SeancesTable,
          Seance,
          $$SeancesTableFilterComposer,
          $$SeancesTableOrderingComposer,
          $$SeancesTableAnnotationComposer,
          $$SeancesTableCreateCompanionBuilder,
          $$SeancesTableUpdateCompanionBuilder,
          (Seance, $$SeancesTableReferences),
          Seance,
          PrefetchHooks Function({bool contratId})
        > {
  $$SeancesTableTableManager(_$AppDatabase db, $SeancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> contratId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<double> nbrHeures = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SeancesCompanion(
                id: id,
                contratId: contratId,
                date: date,
                nbrHeures: nbrHeures,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int contratId,
                required DateTime date,
                required double nbrHeures,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SeancesCompanion.insert(
                id: id,
                contratId: contratId,
                date: date,
                nbrHeures: nbrHeures,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SeancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({contratId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (contratId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.contratId,
                                referencedTable: $$SeancesTableReferences
                                    ._contratIdTable(db),
                                referencedColumn: $$SeancesTableReferences
                                    ._contratIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SeancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SeancesTable,
      Seance,
      $$SeancesTableFilterComposer,
      $$SeancesTableOrderingComposer,
      $$SeancesTableAnnotationComposer,
      $$SeancesTableCreateCompanionBuilder,
      $$SeancesTableUpdateCompanionBuilder,
      (Seance, $$SeancesTableReferences),
      Seance,
      PrefetchHooks Function({bool contratId})
    >;
typedef $$StudentsTableCreateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      required String name,
      Value<int> points,
      required int profId,
      required int etablissementId,
      Value<DateTime> createdAt,
    });
typedef $$StudentsTableUpdateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> points,
      Value<int> profId,
      Value<int> etablissementId,
      Value<DateTime> createdAt,
    });

final class $$StudentsTableReferences
    extends BaseReferences<_$AppDatabase, $StudentsTable, Student> {
  $$StudentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfsTable _profIdTable(_$AppDatabase db) => db.profs.createAlias(
    $_aliasNameGenerator(db.students.profId, db.profs.id),
  );

  $$ProfsTableProcessedTableManager get profId {
    final $_column = $_itemColumn<int>('prof_id')!;

    final manager = $$ProfsTableTableManager(
      $_db,
      $_db.profs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EtablissementsTable _etablissementIdTable(_$AppDatabase db) =>
      db.etablissements.createAlias(
        $_aliasNameGenerator(db.students.etablissementId, db.etablissements.id),
      );

  $$EtablissementsTableProcessedTableManager get etablissementId {
    final $_column = $_itemColumn<int>('etablissement_id')!;

    final manager = $$EtablissementsTableTableManager(
      $_db,
      $_db.etablissements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_etablissementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfsTableFilterComposer get profId {
    final $$ProfsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableFilterComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableFilterComposer get etablissementId {
    final $$EtablissementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableFilterComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfsTableOrderingComposer get profId {
    final $$ProfsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableOrderingComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableOrderingComposer get etablissementId {
    final $$EtablissementsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableOrderingComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get points =>
      $composableBuilder(column: $table.points, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProfsTableAnnotationComposer get profId {
    final $$ProfsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profId,
      referencedTable: $db.profs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfsTableAnnotationComposer(
            $db: $db,
            $table: $db.profs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EtablissementsTableAnnotationComposer get etablissementId {
    final $$EtablissementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.etablissementId,
      referencedTable: $db.etablissements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EtablissementsTableAnnotationComposer(
            $db: $db,
            $table: $db.etablissements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTable,
          Student,
          $$StudentsTableFilterComposer,
          $$StudentsTableOrderingComposer,
          $$StudentsTableAnnotationComposer,
          $$StudentsTableCreateCompanionBuilder,
          $$StudentsTableUpdateCompanionBuilder,
          (Student, $$StudentsTableReferences),
          Student,
          PrefetchHooks Function({bool profId, bool etablissementId})
        > {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> points = const Value.absent(),
                Value<int> profId = const Value.absent(),
                Value<int> etablissementId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentsCompanion(
                id: id,
                name: name,
                points: points,
                profId: profId,
                etablissementId: etablissementId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int> points = const Value.absent(),
                required int profId,
                required int etablissementId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentsCompanion.insert(
                id: id,
                name: name,
                points: points,
                profId: profId,
                etablissementId: etablissementId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profId = false, etablissementId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (profId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.profId,
                                referencedTable: $$StudentsTableReferences
                                    ._profIdTable(db),
                                referencedColumn: $$StudentsTableReferences
                                    ._profIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (etablissementId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.etablissementId,
                                referencedTable: $$StudentsTableReferences
                                    ._etablissementIdTable(db),
                                referencedColumn: $$StudentsTableReferences
                                    ._etablissementIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTable,
      Student,
      $$StudentsTableFilterComposer,
      $$StudentsTableOrderingComposer,
      $$StudentsTableAnnotationComposer,
      $$StudentsTableCreateCompanionBuilder,
      $$StudentsTableUpdateCompanionBuilder,
      (Student, $$StudentsTableReferences),
      Student,
      PrefetchHooks Function({bool profId, bool etablissementId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfsTableTableManager get profs =>
      $$ProfsTableTableManager(_db, _db.profs);
  $$EtablissementsTableTableManager get etablissements =>
      $$EtablissementsTableTableManager(_db, _db.etablissements);
  $$MatieresTableTableManager get matieres =>
      $$MatieresTableTableManager(_db, _db.matieres);
  $$ContratsTableTableManager get contrats =>
      $$ContratsTableTableManager(_db, _db.contrats);
  $$SeancesTableTableManager get seances =>
      $$SeancesTableTableManager(_db, _db.seances);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
}
