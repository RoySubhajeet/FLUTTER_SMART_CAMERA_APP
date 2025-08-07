// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class PausesMapStruct extends FFFirebaseStruct {
  PausesMapStruct({
    int? painLevel,
    int? pauseTime,
    String? reason,
    int? repetitionNumber,
    int? setNumber,
    DateTime? timestamp,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _painLevel = painLevel,
        _pauseTime = pauseTime,
        _reason = reason,
        _repetitionNumber = repetitionNumber,
        _setNumber = setNumber,
        _timestamp = timestamp,
        super(firestoreUtilData);

  // "painLevel" field.
  int? _painLevel;
  int get painLevel => _painLevel ?? 0;
  set painLevel(int? val) => _painLevel = val;
  void incrementPainLevel(int amount) => _painLevel = painLevel + amount;
  bool hasPainLevel() => _painLevel != null;

  // "pauseTime" field.
  int? _pauseTime;
  int get pauseTime => _pauseTime ?? 0;
  set pauseTime(int? val) => _pauseTime = val;
  void incrementPauseTime(int amount) => _pauseTime = pauseTime + amount;
  bool hasPauseTime() => _pauseTime != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  set reason(String? val) => _reason = val;
  bool hasReason() => _reason != null;

  // "repetitionNumber" field.
  int? _repetitionNumber;
  int get repetitionNumber => _repetitionNumber ?? 0;
  set repetitionNumber(int? val) => _repetitionNumber = val;
  void incrementRepetitionNumber(int amount) =>
      _repetitionNumber = repetitionNumber + amount;
  bool hasRepetitionNumber() => _repetitionNumber != null;

  // "setNumber" field.
  int? _setNumber;
  int get setNumber => _setNumber ?? 0;
  set setNumber(int? val) => _setNumber = val;
  void incrementSetNumber(int amount) => _setNumber = setNumber + amount;
  bool hasSetNumber() => _setNumber != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  set timestamp(DateTime? val) => _timestamp = val;
  bool hasTimestamp() => _timestamp != null;

  static PausesMapStruct fromMap(Map<String, dynamic> data) => PausesMapStruct(
        painLevel: data['painLevel'] as int?,
        pauseTime: data['pauseTime'] as int?,
        reason: data['reason'] as String?,
        repetitionNumber: data['repetitionNumber'] as int?,
        setNumber: data['setNumber'] as int?,
        timestamp: data['timestamp'] as DateTime?,
      );

  static PausesMapStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? PausesMapStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'painLevel': _painLevel,
        'pauseTime': _pauseTime,
        'reason': _reason,
        'repetitionNumber': _repetitionNumber,
        'setNumber': _setNumber,
        'timestamp': _timestamp,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'painLevel': serializeParam(
          _painLevel,
          ParamType.int,
        ),
        'pauseTime': serializeParam(
          _pauseTime,
          ParamType.int,
        ),
        'reason': serializeParam(
          _reason,
          ParamType.String,
        ),
        'repetitionNumber': serializeParam(
          _repetitionNumber,
          ParamType.int,
        ),
        'setNumber': serializeParam(
          _setNumber,
          ParamType.int,
        ),
        'timestamp': serializeParam(
          _timestamp,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static PausesMapStruct fromSerializableMap(Map<String, dynamic> data) =>
      PausesMapStruct(
        painLevel: deserializeParam(
          data['painLevel'],
          ParamType.int,
          false,
        ),
        pauseTime: deserializeParam(
          data['pauseTime'],
          ParamType.int,
          false,
        ),
        reason: deserializeParam(
          data['reason'],
          ParamType.String,
          false,
        ),
        repetitionNumber: deserializeParam(
          data['repetitionNumber'],
          ParamType.int,
          false,
        ),
        setNumber: deserializeParam(
          data['setNumber'],
          ParamType.int,
          false,
        ),
        timestamp: deserializeParam(
          data['timestamp'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'PausesMapStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PausesMapStruct &&
        painLevel == other.painLevel &&
        pauseTime == other.pauseTime &&
        reason == other.reason &&
        repetitionNumber == other.repetitionNumber &&
        setNumber == other.setNumber &&
        timestamp == other.timestamp;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [painLevel, pauseTime, reason, repetitionNumber, setNumber, timestamp]);
}

PausesMapStruct createPausesMapStruct({
  int? painLevel,
  int? pauseTime,
  String? reason,
  int? repetitionNumber,
  int? setNumber,
  DateTime? timestamp,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PausesMapStruct(
      painLevel: painLevel,
      pauseTime: pauseTime,
      reason: reason,
      repetitionNumber: repetitionNumber,
      setNumber: setNumber,
      timestamp: timestamp,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PausesMapStruct? updatePausesMapStruct(
  PausesMapStruct? pausesMap, {
  bool clearUnsetFields = true,
}) =>
    pausesMap
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addPausesMapStructData(
  Map<String, dynamic> firestoreData,
  PausesMapStruct? pausesMap,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (pausesMap == null) {
    return;
  }
  if (pausesMap.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && pausesMap.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final pausesMapData = getPausesMapFirestoreData(pausesMap, forFieldValue);
  final nestedData = pausesMapData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = pausesMap.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPausesMapFirestoreData(
  PausesMapStruct? pausesMap, [
  bool forFieldValue = false,
]) {
  if (pausesMap == null) {
    return {};
  }
  final firestoreData = mapToFirestore(pausesMap.toMap());

  // Add any Firestore field values
  pausesMap.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPausesMapListFirestoreData(
  List<PausesMapStruct>? pausesMaps,
) =>
    pausesMaps?.map((e) => getPausesMapFirestoreData(e, true)).toList() ?? [];
