// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCaseEntityCollection on Isar {
  IsarCollection<CaseEntity> get caseEntitys => this.collection();
}

const CaseEntitySchema = CollectionSchema(
  name: r'CaseEntity',
  id: -7440283297860005688,
  properties: {
    r'baseline': PropertySchema(
      id: 0,
      name: r'baseline',
      type: IsarType.object,
      target: r'BaselineEmbedded',
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'manualStartOffsetSeconds': PropertySchema(
      id: 2,
      name: r'manualStartOffsetSeconds',
      type: IsarType.long,
    ),
    r'patient': PropertySchema(
      id: 3,
      name: r'patient',
      type: IsarType.object,
      target: r'PatientEmbedded',
    ),
    r'settings': PropertySchema(
      id: 4,
      name: r'settings',
      type: IsarType.object,
      target: r'SettingsEmbedded',
    ),
    r'startTime': PropertySchema(
      id: 5,
      name: r'startTime',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _caseEntityEstimateSize,
  serialize: _caseEntitySerialize,
  deserialize: _caseEntityDeserialize,
  deserializeProp: _caseEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'PatientEmbedded': PatientEmbeddedSchema,
    r'SettingsEmbedded': SettingsEmbeddedSchema,
    r'BaselineEmbedded': BaselineEmbeddedSchema
  },
  getId: _caseEntityGetId,
  getLinks: _caseEntityGetLinks,
  attach: _caseEntityAttach,
  version: '3.1.0+1',
);

int _caseEntityEstimateSize(
  CaseEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 +
      BaselineEmbeddedSchema.estimateSize(
          object.baseline, allOffsets[BaselineEmbedded]!, allOffsets);
  bytesCount += 3 +
      PatientEmbeddedSchema.estimateSize(
          object.patient, allOffsets[PatientEmbedded]!, allOffsets);
  bytesCount += 3 +
      SettingsEmbeddedSchema.estimateSize(
          object.settings, allOffsets[SettingsEmbedded]!, allOffsets);
  return bytesCount;
}

void _caseEntitySerialize(
  CaseEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObject<BaselineEmbedded>(
    offsets[0],
    allOffsets,
    BaselineEmbeddedSchema.serialize,
    object.baseline,
  );
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeLong(offsets[2], object.manualStartOffsetSeconds);
  writer.writeObject<PatientEmbedded>(
    offsets[3],
    allOffsets,
    PatientEmbeddedSchema.serialize,
    object.patient,
  );
  writer.writeObject<SettingsEmbedded>(
    offsets[4],
    allOffsets,
    SettingsEmbeddedSchema.serialize,
    object.settings,
  );
  writer.writeDateTime(offsets[5], object.startTime);
}

CaseEntity _caseEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CaseEntity();
  object.baseline = reader.readObjectOrNull<BaselineEmbedded>(
        offsets[0],
        BaselineEmbeddedSchema.deserialize,
        allOffsets,
      ) ??
      BaselineEmbedded();
  object.createdAt = reader.readDateTime(offsets[1]);
  object.id = id;
  object.manualStartOffsetSeconds = reader.readLong(offsets[2]);
  object.patient = reader.readObjectOrNull<PatientEmbedded>(
        offsets[3],
        PatientEmbeddedSchema.deserialize,
        allOffsets,
      ) ??
      PatientEmbedded();
  object.settings = reader.readObjectOrNull<SettingsEmbedded>(
        offsets[4],
        SettingsEmbeddedSchema.deserialize,
        allOffsets,
      ) ??
      SettingsEmbedded();
  object.startTime = reader.readDateTime(offsets[5]);
  return object;
}

P _caseEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectOrNull<BaselineEmbedded>(
            offset,
            BaselineEmbeddedSchema.deserialize,
            allOffsets,
          ) ??
          BaselineEmbedded()) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readObjectOrNull<PatientEmbedded>(
            offset,
            PatientEmbeddedSchema.deserialize,
            allOffsets,
          ) ??
          PatientEmbedded()) as P;
    case 4:
      return (reader.readObjectOrNull<SettingsEmbedded>(
            offset,
            SettingsEmbeddedSchema.deserialize,
            allOffsets,
          ) ??
          SettingsEmbedded()) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _caseEntityGetId(CaseEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _caseEntityGetLinks(CaseEntity object) {
  return [];
}

void _caseEntityAttach(IsarCollection<dynamic> col, Id id, CaseEntity object) {
  object.id = id;
}

extension CaseEntityQueryWhereSort
    on QueryBuilder<CaseEntity, CaseEntity, QWhere> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CaseEntityQueryWhere
    on QueryBuilder<CaseEntity, CaseEntity, QWhereClause> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CaseEntityQueryFilter
    on QueryBuilder<CaseEntity, CaseEntity, QFilterCondition> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      manualStartOffsetSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'manualStartOffsetSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      manualStartOffsetSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'manualStartOffsetSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      manualStartOffsetSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'manualStartOffsetSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      manualStartOffsetSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'manualStartOffsetSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> startTimeEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition>
      startTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> startTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> startTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CaseEntityQueryObject
    on QueryBuilder<CaseEntity, CaseEntity, QFilterCondition> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> baseline(
      FilterQuery<BaselineEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'baseline');
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> patient(
      FilterQuery<PatientEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'patient');
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterFilterCondition> settings(
      FilterQuery<SettingsEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'settings');
    });
  }
}

extension CaseEntityQueryLinks
    on QueryBuilder<CaseEntity, CaseEntity, QFilterCondition> {}

extension CaseEntityQuerySortBy
    on QueryBuilder<CaseEntity, CaseEntity, QSortBy> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy>
      sortByManualStartOffsetSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'manualStartOffsetSeconds', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy>
      sortByManualStartOffsetSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'manualStartOffsetSeconds', Sort.desc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> sortByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> sortByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }
}

extension CaseEntityQuerySortThenBy
    on QueryBuilder<CaseEntity, CaseEntity, QSortThenBy> {
  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy>
      thenByManualStartOffsetSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'manualStartOffsetSeconds', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy>
      thenByManualStartOffsetSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'manualStartOffsetSeconds', Sort.desc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QAfterSortBy> thenByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }
}

extension CaseEntityQueryWhereDistinct
    on QueryBuilder<CaseEntity, CaseEntity, QDistinct> {
  QueryBuilder<CaseEntity, CaseEntity, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QDistinct>
      distinctByManualStartOffsetSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'manualStartOffsetSeconds');
    });
  }

  QueryBuilder<CaseEntity, CaseEntity, QDistinct> distinctByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startTime');
    });
  }
}

extension CaseEntityQueryProperty
    on QueryBuilder<CaseEntity, CaseEntity, QQueryProperty> {
  QueryBuilder<CaseEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CaseEntity, BaselineEmbedded, QQueryOperations>
      baselineProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'baseline');
    });
  }

  QueryBuilder<CaseEntity, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<CaseEntity, int, QQueryOperations>
      manualStartOffsetSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'manualStartOffsetSeconds');
    });
  }

  QueryBuilder<CaseEntity, PatientEmbedded, QQueryOperations>
      patientProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'patient');
    });
  }

  QueryBuilder<CaseEntity, SettingsEmbedded, QQueryOperations>
      settingsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'settings');
    });
  }

  QueryBuilder<CaseEntity, DateTime, QQueryOperations> startTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startTime');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const PatientEmbeddedSchema = Schema(
  name: r'PatientEmbedded',
  id: -4349967486474987417,
  properties: {
    r'calcWeightMode': PropertySchema(
      id: 0,
      name: r'calcWeightMode',
      type: IsarType.byte,
      enumMap: _PatientEmbeddedcalcWeightModeEnumValueMap,
    ),
    r'heightCm': PropertySchema(
      id: 1,
      name: r'heightCm',
      type: IsarType.double,
    ),
    r'sex': PropertySchema(
      id: 2,
      name: r'sex',
      type: IsarType.byte,
      enumMap: _PatientEmbeddedsexEnumValueMap,
    ),
    r'weightKg': PropertySchema(
      id: 3,
      name: r'weightKg',
      type: IsarType.double,
    )
  },
  estimateSize: _patientEmbeddedEstimateSize,
  serialize: _patientEmbeddedSerialize,
  deserialize: _patientEmbeddedDeserialize,
  deserializeProp: _patientEmbeddedDeserializeProp,
);

int _patientEmbeddedEstimateSize(
  PatientEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _patientEmbeddedSerialize(
  PatientEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeByte(offsets[0], object.calcWeightMode.index);
  writer.writeDouble(offsets[1], object.heightCm);
  writer.writeByte(offsets[2], object.sex.index);
  writer.writeDouble(offsets[3], object.weightKg);
}

PatientEmbedded _patientEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PatientEmbedded();
  object.calcWeightMode = _PatientEmbeddedcalcWeightModeValueEnumMap[
          reader.readByteOrNull(offsets[0])] ??
      CalcWeightMode.actual;
  object.heightCm = reader.readDouble(offsets[1]);
  object.sex =
      _PatientEmbeddedsexValueEnumMap[reader.readByteOrNull(offsets[2])] ??
          Sex.female;
  object.weightKg = reader.readDouble(offsets[3]);
  return object;
}

P _patientEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (_PatientEmbeddedcalcWeightModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          CalcWeightMode.actual) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (_PatientEmbeddedsexValueEnumMap[reader.readByteOrNull(offset)] ??
          Sex.female) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _PatientEmbeddedcalcWeightModeEnumValueMap = {
  'actual': 0,
  'ideal': 1,
  'adjusted': 2,
};
const _PatientEmbeddedcalcWeightModeValueEnumMap = {
  0: CalcWeightMode.actual,
  1: CalcWeightMode.ideal,
  2: CalcWeightMode.adjusted,
};
const _PatientEmbeddedsexEnumValueMap = {
  'female': 0,
  'male': 1,
};
const _PatientEmbeddedsexValueEnumMap = {
  0: Sex.female,
  1: Sex.male,
};

extension PatientEmbeddedQueryFilter
    on QueryBuilder<PatientEmbedded, PatientEmbedded, QFilterCondition> {
  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      calcWeightModeEqualTo(CalcWeightMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calcWeightMode',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      calcWeightModeGreaterThan(
    CalcWeightMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calcWeightMode',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      calcWeightModeLessThan(
    CalcWeightMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calcWeightMode',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      calcWeightModeBetween(
    CalcWeightMode lower,
    CalcWeightMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calcWeightMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      heightCmEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'heightCm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      heightCmGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'heightCm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      heightCmLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'heightCm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      heightCmBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'heightCm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      sexEqualTo(Sex value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sex',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      sexGreaterThan(
    Sex value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sex',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      sexLessThan(
    Sex value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sex',
        value: value,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      sexBetween(
    Sex lower,
    Sex upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      weightKgEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      weightKgGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      weightKgLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PatientEmbedded, PatientEmbedded, QAfterFilterCondition>
      weightKgBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightKg',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension PatientEmbeddedQueryObject
    on QueryBuilder<PatientEmbedded, PatientEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const SettingsEmbeddedSchema = Schema(
  name: r'SettingsEmbedded',
  id: 5220245769543051427,
  properties: {
    r'bloodReplacementCustomX': PropertySchema(
      id: 0,
      name: r'bloodReplacementCustomX',
      type: IsarType.double,
    ),
    r'bloodReplacementCustomY': PropertySchema(
      id: 1,
      name: r'bloodReplacementCustomY',
      type: IsarType.double,
    ),
    r'bloodReplacementMode': PropertySchema(
      id: 2,
      name: r'bloodReplacementMode',
      type: IsarType.byte,
      enumMap: _SettingsEmbeddedbloodReplacementModeEnumValueMap,
    ),
    r'bloodReplacementPreset': PropertySchema(
      id: 3,
      name: r'bloodReplacementPreset',
      type: IsarType.byte,
      enumMap: _SettingsEmbeddedbloodReplacementPresetEnumValueMap,
    ),
    r'customMaintenanceMlPerH': PropertySchema(
      id: 4,
      name: r'customMaintenanceMlPerH',
      type: IsarType.double,
    ),
    r'diuresisCustomX': PropertySchema(
      id: 5,
      name: r'diuresisCustomX',
      type: IsarType.double,
    ),
    r'diuresisCustomY': PropertySchema(
      id: 6,
      name: r'diuresisCustomY',
      type: IsarType.double,
    ),
    r'diuresisMode': PropertySchema(
      id: 7,
      name: r'diuresisMode',
      type: IsarType.byte,
      enumMap: _SettingsEmbeddeddiuresisModeEnumValueMap,
    ),
    r'diuresisPresetX': PropertySchema(
      id: 8,
      name: r'diuresisPresetX',
      type: IsarType.double,
    ),
    r'diuresisPresetY': PropertySchema(
      id: 9,
      name: r'diuresisPresetY',
      type: IsarType.double,
    ),
    r'enableCharts': PropertySchema(
      id: 10,
      name: r'enableCharts',
      type: IsarType.bool,
    ),
    r'enableRunningInfusions': PropertySchema(
      id: 11,
      name: r'enableRunningInfusions',
      type: IsarType.bool,
    ),
    r'maintenanceMode': PropertySchema(
      id: 12,
      name: r'maintenanceMode',
      type: IsarType.byte,
      enumMap: _SettingsEmbeddedmaintenanceModeEnumValueMap,
    ),
    r'surgicalNeedCustomMlKgH': PropertySchema(
      id: 13,
      name: r'surgicalNeedCustomMlKgH',
      type: IsarType.double,
    ),
    r'surgicalNeedMode': PropertySchema(
      id: 14,
      name: r'surgicalNeedMode',
      type: IsarType.byte,
      enumMap: _SettingsEmbeddedsurgicalNeedModeEnumValueMap,
    ),
    r'surgicalNeedSliderMlKgH': PropertySchema(
      id: 15,
      name: r'surgicalNeedSliderMlKgH',
      type: IsarType.double,
    )
  },
  estimateSize: _settingsEmbeddedEstimateSize,
  serialize: _settingsEmbeddedSerialize,
  deserialize: _settingsEmbeddedDeserialize,
  deserializeProp: _settingsEmbeddedDeserializeProp,
);

int _settingsEmbeddedEstimateSize(
  SettingsEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _settingsEmbeddedSerialize(
  SettingsEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.bloodReplacementCustomX);
  writer.writeDouble(offsets[1], object.bloodReplacementCustomY);
  writer.writeByte(offsets[2], object.bloodReplacementMode.index);
  writer.writeByte(offsets[3], object.bloodReplacementPreset.index);
  writer.writeDouble(offsets[4], object.customMaintenanceMlPerH);
  writer.writeDouble(offsets[5], object.diuresisCustomX);
  writer.writeDouble(offsets[6], object.diuresisCustomY);
  writer.writeByte(offsets[7], object.diuresisMode.index);
  writer.writeDouble(offsets[8], object.diuresisPresetX);
  writer.writeDouble(offsets[9], object.diuresisPresetY);
  writer.writeBool(offsets[10], object.enableCharts);
  writer.writeBool(offsets[11], object.enableRunningInfusions);
  writer.writeByte(offsets[12], object.maintenanceMode.index);
  writer.writeDouble(offsets[13], object.surgicalNeedCustomMlKgH);
  writer.writeByte(offsets[14], object.surgicalNeedMode.index);
  writer.writeDouble(offsets[15], object.surgicalNeedSliderMlKgH);
}

SettingsEmbedded _settingsEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SettingsEmbedded();
  object.bloodReplacementCustomX = reader.readDouble(offsets[0]);
  object.bloodReplacementCustomY = reader.readDouble(offsets[1]);
  object.bloodReplacementMode =
      _SettingsEmbeddedbloodReplacementModeValueEnumMap[
              reader.readByteOrNull(offsets[2])] ??
          RatioMode.preset;
  object.bloodReplacementPreset =
      _SettingsEmbeddedbloodReplacementPresetValueEnumMap[
              reader.readByteOrNull(offsets[3])] ??
          ReplacementPreset.oneToOne;
  object.customMaintenanceMlPerH = reader.readDouble(offsets[4]);
  object.diuresisCustomX = reader.readDouble(offsets[5]);
  object.diuresisCustomY = reader.readDouble(offsets[6]);
  object.diuresisMode = _SettingsEmbeddeddiuresisModeValueEnumMap[
          reader.readByteOrNull(offsets[7])] ??
      DiuresisMode.none;
  object.diuresisPresetX = reader.readDouble(offsets[8]);
  object.diuresisPresetY = reader.readDouble(offsets[9]);
  object.enableCharts = reader.readBool(offsets[10]);
  object.enableRunningInfusions = reader.readBool(offsets[11]);
  object.maintenanceMode = _SettingsEmbeddedmaintenanceModeValueEnumMap[
          reader.readByteOrNull(offsets[12])] ??
      MaintenanceMode.fourTwoOne;
  object.surgicalNeedCustomMlKgH = reader.readDouble(offsets[13]);
  object.surgicalNeedMode = _SettingsEmbeddedsurgicalNeedModeValueEnumMap[
          reader.readByteOrNull(offsets[14])] ??
      RateMode.slider;
  object.surgicalNeedSliderMlKgH = reader.readDouble(offsets[15]);
  return object;
}

P _settingsEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (_SettingsEmbeddedbloodReplacementModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          RatioMode.preset) as P;
    case 3:
      return (_SettingsEmbeddedbloodReplacementPresetValueEnumMap[
              reader.readByteOrNull(offset)] ??
          ReplacementPreset.oneToOne) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    case 7:
      return (_SettingsEmbeddeddiuresisModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          DiuresisMode.none) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readDouble(offset)) as P;
    case 10:
      return (reader.readBool(offset)) as P;
    case 11:
      return (reader.readBool(offset)) as P;
    case 12:
      return (_SettingsEmbeddedmaintenanceModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          MaintenanceMode.fourTwoOne) as P;
    case 13:
      return (reader.readDouble(offset)) as P;
    case 14:
      return (_SettingsEmbeddedsurgicalNeedModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          RateMode.slider) as P;
    case 15:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _SettingsEmbeddedbloodReplacementModeEnumValueMap = {
  'preset': 0,
  'custom': 1,
};
const _SettingsEmbeddedbloodReplacementModeValueEnumMap = {
  0: RatioMode.preset,
  1: RatioMode.custom,
};
const _SettingsEmbeddedbloodReplacementPresetEnumValueMap = {
  'oneToOne': 0,
  'twoToOne': 1,
  'threeToOne': 2,
};
const _SettingsEmbeddedbloodReplacementPresetValueEnumMap = {
  0: ReplacementPreset.oneToOne,
  1: ReplacementPreset.twoToOne,
  2: ReplacementPreset.threeToOne,
};
const _SettingsEmbeddeddiuresisModeEnumValueMap = {
  'none': 0,
  'preset': 1,
  'custom': 2,
};
const _SettingsEmbeddeddiuresisModeValueEnumMap = {
  0: DiuresisMode.none,
  1: DiuresisMode.preset,
  2: DiuresisMode.custom,
};
const _SettingsEmbeddedmaintenanceModeEnumValueMap = {
  'fourTwoOne': 0,
  'custom': 1,
};
const _SettingsEmbeddedmaintenanceModeValueEnumMap = {
  0: MaintenanceMode.fourTwoOne,
  1: MaintenanceMode.custom,
};
const _SettingsEmbeddedsurgicalNeedModeEnumValueMap = {
  'slider': 0,
  'custom': 1,
};
const _SettingsEmbeddedsurgicalNeedModeValueEnumMap = {
  0: RateMode.slider,
  1: RateMode.custom,
};

extension SettingsEmbeddedQueryFilter
    on QueryBuilder<SettingsEmbedded, SettingsEmbedded, QFilterCondition> {
  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomXEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodReplacementCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomXGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodReplacementCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomXLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodReplacementCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomXBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodReplacementCustomX',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomYEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodReplacementCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomYGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodReplacementCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomYLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodReplacementCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementCustomYBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodReplacementCustomY',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementModeEqualTo(RatioMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodReplacementMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementModeGreaterThan(
    RatioMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodReplacementMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementModeLessThan(
    RatioMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodReplacementMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementModeBetween(
    RatioMode lower,
    RatioMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodReplacementMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementPresetEqualTo(ReplacementPreset value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodReplacementPreset',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementPresetGreaterThan(
    ReplacementPreset value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodReplacementPreset',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementPresetLessThan(
    ReplacementPreset value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodReplacementPreset',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      bloodReplacementPresetBetween(
    ReplacementPreset lower,
    ReplacementPreset upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodReplacementPreset',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      customMaintenanceMlPerHEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'customMaintenanceMlPerH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      customMaintenanceMlPerHGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'customMaintenanceMlPerH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      customMaintenanceMlPerHLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'customMaintenanceMlPerH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      customMaintenanceMlPerHBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'customMaintenanceMlPerH',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomXEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diuresisCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomXGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diuresisCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomXLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diuresisCustomX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomXBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diuresisCustomX',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomYEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diuresisCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomYGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diuresisCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomYLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diuresisCustomY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisCustomYBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diuresisCustomY',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisModeEqualTo(DiuresisMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diuresisMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisModeGreaterThan(
    DiuresisMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diuresisMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisModeLessThan(
    DiuresisMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diuresisMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisModeBetween(
    DiuresisMode lower,
    DiuresisMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diuresisMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetXEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diuresisPresetX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetXGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diuresisPresetX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetXLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diuresisPresetX',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetXBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diuresisPresetX',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetYEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diuresisPresetY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetYGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diuresisPresetY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetYLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diuresisPresetY',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      diuresisPresetYBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diuresisPresetY',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      enableChartsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'enableCharts',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      enableRunningInfusionsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'enableRunningInfusions',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      maintenanceModeEqualTo(MaintenanceMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maintenanceMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      maintenanceModeGreaterThan(
    MaintenanceMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maintenanceMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      maintenanceModeLessThan(
    MaintenanceMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maintenanceMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      maintenanceModeBetween(
    MaintenanceMode lower,
    MaintenanceMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maintenanceMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedCustomMlKgHEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surgicalNeedCustomMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedCustomMlKgHGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surgicalNeedCustomMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedCustomMlKgHLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surgicalNeedCustomMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedCustomMlKgHBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surgicalNeedCustomMlKgH',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedModeEqualTo(RateMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surgicalNeedMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedModeGreaterThan(
    RateMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surgicalNeedMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedModeLessThan(
    RateMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surgicalNeedMode',
        value: value,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedModeBetween(
    RateMode lower,
    RateMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surgicalNeedMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedSliderMlKgHEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surgicalNeedSliderMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedSliderMlKgHGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surgicalNeedSliderMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedSliderMlKgHLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surgicalNeedSliderMlKgH',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SettingsEmbedded, SettingsEmbedded, QAfterFilterCondition>
      surgicalNeedSliderMlKgHBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surgicalNeedSliderMlKgH',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension SettingsEmbeddedQueryObject
    on QueryBuilder<SettingsEmbedded, SettingsEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const BaselineEmbeddedSchema = Schema(
  name: r'BaselineEmbedded',
  id: 2873472820417952665,
  properties: {
    r'bloodLossStartMl': PropertySchema(
      id: 0,
      name: r'bloodLossStartMl',
      type: IsarType.long,
    ),
    r'drainsStartPacked': PropertySchema(
      id: 1,
      name: r'drainsStartPacked',
      type: IsarType.string,
    ),
    r'urineStartMl': PropertySchema(
      id: 2,
      name: r'urineStartMl',
      type: IsarType.long,
    )
  },
  estimateSize: _baselineEmbeddedEstimateSize,
  serialize: _baselineEmbeddedSerialize,
  deserialize: _baselineEmbeddedDeserialize,
  deserializeProp: _baselineEmbeddedDeserializeProp,
);

int _baselineEmbeddedEstimateSize(
  BaselineEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.drainsStartPacked.length * 3;
  return bytesCount;
}

void _baselineEmbeddedSerialize(
  BaselineEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.bloodLossStartMl);
  writer.writeString(offsets[1], object.drainsStartPacked);
  writer.writeLong(offsets[2], object.urineStartMl);
}

BaselineEmbedded _baselineEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BaselineEmbedded();
  object.bloodLossStartMl = reader.readLong(offsets[0]);
  object.drainsStartPacked = reader.readString(offsets[1]);
  object.urineStartMl = reader.readLong(offsets[2]);
  return object;
}

P _baselineEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension BaselineEmbeddedQueryFilter
    on QueryBuilder<BaselineEmbedded, BaselineEmbedded, QFilterCondition> {
  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      bloodLossStartMlEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodLossStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      bloodLossStartMlGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodLossStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      bloodLossStartMlLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodLossStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      bloodLossStartMlBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodLossStartMl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'drainsStartPacked',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'drainsStartPacked',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'drainsStartPacked',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'drainsStartPacked',
        value: '',
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      drainsStartPackedIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'drainsStartPacked',
        value: '',
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      urineStartMlEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'urineStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      urineStartMlGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'urineStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      urineStartMlLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'urineStartMl',
        value: value,
      ));
    });
  }

  QueryBuilder<BaselineEmbedded, BaselineEmbedded, QAfterFilterCondition>
      urineStartMlBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'urineStartMl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension BaselineEmbeddedQueryObject
    on QueryBuilder<BaselineEmbedded, BaselineEmbedded, QFilterCondition> {}
