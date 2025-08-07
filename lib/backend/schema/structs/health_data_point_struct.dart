// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class HealthDataPointStruct extends FFFirebaseStruct {
  HealthDataPointStruct({
    DateTime? dateFrom,
    DateTime? dateTo,
    String? deviceId,
    String? platform,
    String? sourceId,
    String? sourceName,
    String? typeString,
    int? type,
    String? unitString,
    int? unit,
    HealthValueStruct? value,
    String? uuid,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _dateFrom = dateFrom,
        _dateTo = dateTo,
        _deviceId = deviceId,
        _platform = platform,
        _sourceId = sourceId,
        _sourceName = sourceName,
        _typeString = typeString,
        _type = type,
        _unitString = unitString,
        _unit = unit,
        _value = value,
        _uuid = uuid,
        super(firestoreUtilData);

  // "dateFrom" field.
  DateTime? _dateFrom;
  DateTime? get dateFrom => _dateFrom;
  set dateFrom(DateTime? val) => _dateFrom = val;
  bool hasDateFrom() => _dateFrom != null;

  // "dateTo" field.
  DateTime? _dateTo;
  DateTime? get dateTo => _dateTo;
  set dateTo(DateTime? val) => _dateTo = val;
  bool hasDateTo() => _dateTo != null;

  // "deviceId" field.
  String? _deviceId;
  String get deviceId => _deviceId ?? '';
  set deviceId(String? val) => _deviceId = val;
  bool hasDeviceId() => _deviceId != null;

  // "platform" field.
  String? _platform;
  String get platform => _platform ?? '';
  set platform(String? val) => _platform = val;
  bool hasPlatform() => _platform != null;

  // "sourceId" field.
  String? _sourceId;
  String get sourceId => _sourceId ?? '';
  set sourceId(String? val) => _sourceId = val;
  bool hasSourceId() => _sourceId != null;

  // "sourceName" field.
  String? _sourceName;
  String get sourceName => _sourceName ?? '';
  set sourceName(String? val) => _sourceName = val;
  bool hasSourceName() => _sourceName != null;

  // "typeString" field.
  String? _typeString;
  String get typeString => _typeString ?? '';
  set typeString(String? val) => _typeString = val;
  bool hasTypeString() => _typeString != null;

  // "type" field.
  int? _type;
  int get type => _type ?? 0;
  set type(int? val) => _type = val;
  void incrementType(int amount) => _type = type + amount;
  bool hasType() => _type != null;

  // "unitString" field.
  String? _unitString;
  String get unitString => _unitString ?? '';
  set unitString(String? val) => _unitString = val;
  bool hasUnitString() => _unitString != null;

  // "unit" field.
  int? _unit;
  int get unit => _unit ?? 0;
  set unit(int? val) => _unit = val;
  void incrementUnit(int amount) => _unit = unit + amount;
  bool hasUnit() => _unit != null;

  // "value" field.
  HealthValueStruct? _value;
  HealthValueStruct get value => _value ?? HealthValueStruct();
  set value(HealthValueStruct? val) => _value = val;
  void updateValue(Function(HealthValueStruct) updateFn) =>
      updateFn(_value ??= HealthValueStruct());
  bool hasValue() => _value != null;

  // "uuid" field.
  String? _uuid;
  String get uuid => _uuid ?? '';
  set uuid(String? val) => _uuid = val;
  bool hasUuid() => _uuid != null;

  static HealthDataPointStruct fromMap(Map<String, dynamic> data) =>
      HealthDataPointStruct(
        dateFrom: data['dateFrom'] as DateTime?,
        dateTo: data['dateTo'] as DateTime?,
        deviceId: data['deviceId'] as String?,
        platform: data['platform'] as String?,
        sourceId: data['sourceId'] as String?,
        sourceName: data['sourceName'] as String?,
        typeString: data['typeString'] as String?,
        type: data['type'] as int?,
        unitString: data['unitString'] as String?,
        unit: data['unit'] as int?,
        value: HealthValueStruct.maybeFromMap(data['value']),
        uuid: data['uuid'] as String?,
      );

  static HealthDataPointStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? HealthDataPointStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'dateFrom': _dateFrom,
        'dateTo': _dateTo,
        'deviceId': _deviceId,
        'platform': _platform,
        'sourceId': _sourceId,
        'sourceName': _sourceName,
        'typeString': _typeString,
        'type': _type,
        'unitString': _unitString,
        'unit': _unit,
        'value': _value?.toMap(),
        'uuid': _uuid,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'dateFrom': serializeParam(
          _dateFrom,
          ParamType.DateTime,
        ),
        'dateTo': serializeParam(
          _dateTo,
          ParamType.DateTime,
        ),
        'deviceId': serializeParam(
          _deviceId,
          ParamType.String,
        ),
        'platform': serializeParam(
          _platform,
          ParamType.String,
        ),
        'sourceId': serializeParam(
          _sourceId,
          ParamType.String,
        ),
        'sourceName': serializeParam(
          _sourceName,
          ParamType.String,
        ),
        'typeString': serializeParam(
          _typeString,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.int,
        ),
        'unitString': serializeParam(
          _unitString,
          ParamType.String,
        ),
        'unit': serializeParam(
          _unit,
          ParamType.int,
        ),
        'value': serializeParam(
          _value,
          ParamType.DataStruct,
        ),
        'uuid': serializeParam(
          _uuid,
          ParamType.String,
        ),
      }.withoutNulls;

  static HealthDataPointStruct fromSerializableMap(Map<String, dynamic> data) =>
      HealthDataPointStruct(
        dateFrom: deserializeParam(
          data['dateFrom'],
          ParamType.DateTime,
          false,
        ),
        dateTo: deserializeParam(
          data['dateTo'],
          ParamType.DateTime,
          false,
        ),
        deviceId: deserializeParam(
          data['deviceId'],
          ParamType.String,
          false,
        ),
        platform: deserializeParam(
          data['platform'],
          ParamType.String,
          false,
        ),
        sourceId: deserializeParam(
          data['sourceId'],
          ParamType.String,
          false,
        ),
        sourceName: deserializeParam(
          data['sourceName'],
          ParamType.String,
          false,
        ),
        typeString: deserializeParam(
          data['typeString'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.int,
          false,
        ),
        unitString: deserializeParam(
          data['unitString'],
          ParamType.String,
          false,
        ),
        unit: deserializeParam(
          data['unit'],
          ParamType.int,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.DataStruct,
          false,
          structBuilder: HealthValueStruct.fromSerializableMap,
        ),
        uuid: deserializeParam(
          data['uuid'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'HealthDataPointStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HealthDataPointStruct &&
        dateFrom == other.dateFrom &&
        dateTo == other.dateTo &&
        deviceId == other.deviceId &&
        platform == other.platform &&
        sourceId == other.sourceId &&
        sourceName == other.sourceName &&
        typeString == other.typeString &&
        type == other.type &&
        unitString == other.unitString &&
        unit == other.unit &&
        value == other.value &&
        uuid == other.uuid;
  }

  @override
  int get hashCode => const ListEquality().hash([
        dateFrom,
        dateTo,
        deviceId,
        platform,
        sourceId,
        sourceName,
        typeString,
        type,
        unitString,
        unit,
        value,
        uuid
      ]);
}

HealthDataPointStruct createHealthDataPointStruct({
  DateTime? dateFrom,
  DateTime? dateTo,
  String? deviceId,
  String? platform,
  String? sourceId,
  String? sourceName,
  String? typeString,
  int? type,
  String? unitString,
  int? unit,
  HealthValueStruct? value,
  String? uuid,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HealthDataPointStruct(
      dateFrom: dateFrom,
      dateTo: dateTo,
      deviceId: deviceId,
      platform: platform,
      sourceId: sourceId,
      sourceName: sourceName,
      typeString: typeString,
      type: type,
      unitString: unitString,
      unit: unit,
      value: value ?? HealthValueStruct(),
      uuid: uuid,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HealthDataPointStruct? updateHealthDataPointStruct(
  HealthDataPointStruct? healthDataPoint, {
  bool clearUnsetFields = true,
}) =>
    healthDataPoint
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addHealthDataPointStructData(
  Map<String, dynamic> firestoreData,
  HealthDataPointStruct? healthDataPoint,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (healthDataPoint == null) {
    return;
  }
  if (healthDataPoint.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && healthDataPoint.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final healthDataPointData =
      getHealthDataPointFirestoreData(healthDataPoint, forFieldValue);
  final nestedData =
      healthDataPointData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = healthDataPoint.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHealthDataPointFirestoreData(
  HealthDataPointStruct? healthDataPoint, [
  bool forFieldValue = false,
]) {
  if (healthDataPoint == null) {
    return {};
  }
  final firestoreData = mapToFirestore(healthDataPoint.toMap());

  // Handle nested data for "value" field.
  addHealthValueStructData(
      firestoreData, healthDataPoint.value, 'value', forFieldValue);

  // Add any Firestore field values
  healthDataPoint.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHealthDataPointListFirestoreData(
  List<HealthDataPointStruct>? healthDataPoints,
) =>
    healthDataPoints
        ?.map((e) => getHealthDataPointFirestoreData(e, true))
        .toList() ??
    [];
