// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetEventEntityCollection on Isar {
  IsarCollection<EventEntity> get eventEntitys => this.collection();
}

const EventEntitySchema = CollectionSchema(
  name: r'EventEntity',
  id: -1764225715171335918,
  properties: {
    r'amountMl': PropertySchema(
      id: 0,
      name: r'amountMl',
      type: IsarType.long,
    ),
    r'bloodLossMethod': PropertySchema(
      id: 1,
      name: r'bloodLossMethod',
      type: IsarType.byte,
      enumMap: _EventEntitybloodLossMethodEnumValueMap,
    ),
    r'caseId': PropertySchema(
      id: 2,
      name: r'caseId',
      type: IsarType.long,
    ),
    r'drainId': PropertySchema(
      id: 3,
      name: r'drainId',
      type: IsarType.string,
    ),
    r'intakeCategory': PropertySchema(
      id: 4,
      name: r'intakeCategory',
      type: IsarType.byte,
      enumMap: _EventEntityintakeCategoryEnumValueMap,
    ),
    r'note': PropertySchema(
      id: 5,
      name: r'note',
      type: IsarType.string,
    ),
    r'outputCategory': PropertySchema(
      id: 6,
      name: r'outputCategory',
      type: IsarType.byte,
      enumMap: _EventEntityoutputCategoryEnumValueMap,
    ),
    r'timestamp': PropertySchema(
      id: 7,
      name: r'timestamp',
      type: IsarType.dateTime,
    ),
    r'type': PropertySchema(
      id: 8,
      name: r'type',
      type: IsarType.byte,
      enumMap: _EventEntitytypeEnumValueMap,
    )
  },
  estimateSize: _eventEntityEstimateSize,
  serialize: _eventEntitySerialize,
  deserialize: _eventEntityDeserialize,
  deserializeProp: _eventEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'caseId': IndexSchema(
      id: 7316275356094004476,
      name: r'caseId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'caseId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _eventEntityGetId,
  getLinks: _eventEntityGetLinks,
  attach: _eventEntityAttach,
  version: '3.1.0+1',
);

int _eventEntityEstimateSize(
  EventEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.drainId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.note;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _eventEntitySerialize(
  EventEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amountMl);
  writer.writeByte(offsets[1], object.bloodLossMethod.index);
  writer.writeLong(offsets[2], object.caseId);
  writer.writeString(offsets[3], object.drainId);
  writer.writeByte(offsets[4], object.intakeCategory.index);
  writer.writeString(offsets[5], object.note);
  writer.writeByte(offsets[6], object.outputCategory.index);
  writer.writeDateTime(offsets[7], object.timestamp);
  writer.writeByte(offsets[8], object.type.index);
}

EventEntity _eventEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = EventEntity();
  object.amountMl = reader.readLong(offsets[0]);
  object.bloodLossMethod = _EventEntitybloodLossMethodValueEnumMap[
          reader.readByteOrNull(offsets[1])] ??
      BloodLossMethod.unspecified;
  object.caseId = reader.readLong(offsets[2]);
  object.drainId = reader.readStringOrNull(offsets[3]);
  object.id = id;
  object.intakeCategory = _EventEntityintakeCategoryValueEnumMap[
          reader.readByteOrNull(offsets[4])] ??
      IntakeCategory.unspecified;
  object.note = reader.readStringOrNull(offsets[5]);
  object.outputCategory = _EventEntityoutputCategoryValueEnumMap[
          reader.readByteOrNull(offsets[6])] ??
      OutputCategory.unspecified;
  object.timestamp = reader.readDateTime(offsets[7]);
  object.type =
      _EventEntitytypeValueEnumMap[reader.readByteOrNull(offsets[8])] ??
          EventType.intake;
  return object;
}

P _eventEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (_EventEntitybloodLossMethodValueEnumMap[
              reader.readByteOrNull(offset)] ??
          BloodLossMethod.unspecified) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (_EventEntityintakeCategoryValueEnumMap[
              reader.readByteOrNull(offset)] ??
          IntakeCategory.unspecified) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (_EventEntityoutputCategoryValueEnumMap[
              reader.readByteOrNull(offset)] ??
          OutputCategory.unspecified) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (_EventEntitytypeValueEnumMap[reader.readByteOrNull(offset)] ??
          EventType.intake) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _EventEntitybloodLossMethodEnumValueMap = {
  'unspecified': 0,
  'measured': 1,
  'estimated': 2,
};
const _EventEntitybloodLossMethodValueEnumMap = {
  0: BloodLossMethod.unspecified,
  1: BloodLossMethod.measured,
  2: BloodLossMethod.estimated,
};
const _EventEntityintakeCategoryEnumValueMap = {
  'unspecified': 0,
  'crystalloid': 1,
  'colloid': 2,
  'bloodProduct': 3,
  'medication': 4,
  'other': 5,
};
const _EventEntityintakeCategoryValueEnumMap = {
  0: IntakeCategory.unspecified,
  1: IntakeCategory.crystalloid,
  2: IntakeCategory.colloid,
  3: IntakeCategory.bloodProduct,
  4: IntakeCategory.medication,
  5: IntakeCategory.other,
};
const _EventEntityoutputCategoryEnumValueMap = {
  'unspecified': 0,
  'urine': 1,
  'drain': 2,
  'gastric': 3,
  'other': 4,
};
const _EventEntityoutputCategoryValueEnumMap = {
  0: OutputCategory.unspecified,
  1: OutputCategory.urine,
  2: OutputCategory.drain,
  3: OutputCategory.gastric,
  4: OutputCategory.other,
};
const _EventEntitytypeEnumValueMap = {
  'intake': 0,
  'output': 1,
  'bloodLoss': 2,
  'note': 3,
};
const _EventEntitytypeValueEnumMap = {
  0: EventType.intake,
  1: EventType.output,
  2: EventType.bloodLoss,
  3: EventType.note,
};

Id _eventEntityGetId(EventEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _eventEntityGetLinks(EventEntity object) {
  return [];
}

void _eventEntityAttach(
    IsarCollection<dynamic> col, Id id, EventEntity object) {
  object.id = id;
}

extension EventEntityQueryWhereSort
    on QueryBuilder<EventEntity, EventEntity, QWhere> {
  QueryBuilder<EventEntity, EventEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhere> anyCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'caseId'),
      );
    });
  }
}

extension EventEntityQueryWhere
    on QueryBuilder<EventEntity, EventEntity, QWhereClause> {
  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> idBetween(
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

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> caseIdEqualTo(
      int caseId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'caseId',
        value: [caseId],
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> caseIdNotEqualTo(
      int caseId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [],
              upper: [caseId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [caseId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [caseId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseId',
              lower: [],
              upper: [caseId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> caseIdGreaterThan(
    int caseId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'caseId',
        lower: [caseId],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> caseIdLessThan(
    int caseId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'caseId',
        lower: [],
        upper: [caseId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterWhereClause> caseIdBetween(
    int lowerCaseId,
    int upperCaseId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'caseId',
        lower: [lowerCaseId],
        includeLower: includeLower,
        upper: [upperCaseId],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension EventEntityQueryFilter
    on QueryBuilder<EventEntity, EventEntity, QFilterCondition> {
  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> amountMlEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'amountMl',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      amountMlGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'amountMl',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      amountMlLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'amountMl',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> amountMlBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'amountMl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      bloodLossMethodEqualTo(BloodLossMethod value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bloodLossMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      bloodLossMethodGreaterThan(
    BloodLossMethod value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bloodLossMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      bloodLossMethodLessThan(
    BloodLossMethod value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bloodLossMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      bloodLossMethodBetween(
    BloodLossMethod lower,
    BloodLossMethod upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bloodLossMethod',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> caseIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'caseId',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      caseIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'caseId',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> caseIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'caseId',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> caseIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'caseId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'drainId',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'drainId',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'drainId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'drainId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> drainIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'drainId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'drainId',
        value: '',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      drainIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'drainId',
        value: '',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> idBetween(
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

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      intakeCategoryEqualTo(IntakeCategory value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'intakeCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      intakeCategoryGreaterThan(
    IntakeCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'intakeCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      intakeCategoryLessThan(
    IntakeCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'intakeCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      intakeCategoryBetween(
    IntakeCategory lower,
    IntakeCategory upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'intakeCategory',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'note',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      noteIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'note',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'note',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'note',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> noteIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'note',
        value: '',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      noteIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'note',
        value: '',
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      outputCategoryEqualTo(OutputCategory value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'outputCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      outputCategoryGreaterThan(
    OutputCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'outputCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      outputCategoryLessThan(
    OutputCategory value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'outputCategory',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      outputCategoryBetween(
    OutputCategory lower,
    OutputCategory upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'outputCategory',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition>
      timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> typeEqualTo(
      EventType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> typeGreaterThan(
    EventType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> typeLessThan(
    EventType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterFilterCondition> typeBetween(
    EventType lower,
    EventType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension EventEntityQueryObject
    on QueryBuilder<EventEntity, EventEntity, QFilterCondition> {}

extension EventEntityQueryLinks
    on QueryBuilder<EventEntity, EventEntity, QFilterCondition> {}

extension EventEntityQuerySortBy
    on QueryBuilder<EventEntity, EventEntity, QSortBy> {
  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByAmountMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountMl', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByAmountMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountMl', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByBloodLossMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bloodLossMethod', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      sortByBloodLossMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bloodLossMethod', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByCaseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByDrainId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'drainId', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByDrainIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'drainId', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByIntakeCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intakeCategory', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      sortByIntakeCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intakeCategory', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByNote() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'note', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByNoteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'note', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByOutputCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outputCategory', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      sortByOutputCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outputCategory', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }
}

extension EventEntityQuerySortThenBy
    on QueryBuilder<EventEntity, EventEntity, QSortThenBy> {
  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByAmountMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountMl', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByAmountMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountMl', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByBloodLossMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bloodLossMethod', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      thenByBloodLossMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bloodLossMethod', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByCaseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseId', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByDrainId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'drainId', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByDrainIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'drainId', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByIntakeCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intakeCategory', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      thenByIntakeCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intakeCategory', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByNote() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'note', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByNoteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'note', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByOutputCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outputCategory', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy>
      thenByOutputCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outputCategory', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QAfterSortBy> thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }
}

extension EventEntityQueryWhereDistinct
    on QueryBuilder<EventEntity, EventEntity, QDistinct> {
  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByAmountMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amountMl');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct>
      distinctByBloodLossMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bloodLossMethod');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByCaseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'caseId');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByDrainId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'drainId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByIntakeCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'intakeCategory');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByNote(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'note', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByOutputCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'outputCategory');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }

  QueryBuilder<EventEntity, EventEntity, QDistinct> distinctByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type');
    });
  }
}

extension EventEntityQueryProperty
    on QueryBuilder<EventEntity, EventEntity, QQueryProperty> {
  QueryBuilder<EventEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<EventEntity, int, QQueryOperations> amountMlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amountMl');
    });
  }

  QueryBuilder<EventEntity, BloodLossMethod, QQueryOperations>
      bloodLossMethodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bloodLossMethod');
    });
  }

  QueryBuilder<EventEntity, int, QQueryOperations> caseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'caseId');
    });
  }

  QueryBuilder<EventEntity, String?, QQueryOperations> drainIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'drainId');
    });
  }

  QueryBuilder<EventEntity, IntakeCategory, QQueryOperations>
      intakeCategoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'intakeCategory');
    });
  }

  QueryBuilder<EventEntity, String?, QQueryOperations> noteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'note');
    });
  }

  QueryBuilder<EventEntity, OutputCategory, QQueryOperations>
      outputCategoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'outputCategory');
    });
  }

  QueryBuilder<EventEntity, DateTime, QQueryOperations> timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }

  QueryBuilder<EventEntity, EventType, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }
}
