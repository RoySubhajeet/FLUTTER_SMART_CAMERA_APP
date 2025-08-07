// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class HealthValueStruct extends FFFirebaseStruct {
  HealthValueStruct({
    int? totalDistance,
    int? totalEnergyBurned,
    String? totalEnergyBurnedUnit,
    String? totalDistanceUnit,
    String? workoutActivityType,
    double? numericValue,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _totalDistance = totalDistance,
        _totalEnergyBurned = totalEnergyBurned,
        _totalEnergyBurnedUnit = totalEnergyBurnedUnit,
        _totalDistanceUnit = totalDistanceUnit,
        _workoutActivityType = workoutActivityType,
        _numericValue = numericValue,
        super(firestoreUtilData);

  // "totalDistance" field.
  int? _totalDistance;
  int get totalDistance => _totalDistance ?? 0;
  set totalDistance(int? val) => _totalDistance = val;
  void incrementTotalDistance(int amount) =>
      _totalDistance = totalDistance + amount;
  bool hasTotalDistance() => _totalDistance != null;

  // "totalEnergyBurned" field.
  int? _totalEnergyBurned;
  int get totalEnergyBurned => _totalEnergyBurned ?? 0;
  set totalEnergyBurned(int? val) => _totalEnergyBurned = val;
  void incrementTotalEnergyBurned(int amount) =>
      _totalEnergyBurned = totalEnergyBurned + amount;
  bool hasTotalEnergyBurned() => _totalEnergyBurned != null;

  // "totalEnergyBurnedUnit" field.
  String? _totalEnergyBurnedUnit;
  String get totalEnergyBurnedUnit => _totalEnergyBurnedUnit ?? '';
  set totalEnergyBurnedUnit(String? val) => _totalEnergyBurnedUnit = val;
  bool hasTotalEnergyBurnedUnit() => _totalEnergyBurnedUnit != null;

  // "totalDistanceUnit" field.
  String? _totalDistanceUnit;
  String get totalDistanceUnit => _totalDistanceUnit ?? '';
  set totalDistanceUnit(String? val) => _totalDistanceUnit = val;
  bool hasTotalDistanceUnit() => _totalDistanceUnit != null;

  // "workoutActivityType" field.
  String? _workoutActivityType;
  String get workoutActivityType => _workoutActivityType ?? '';
  set workoutActivityType(String? val) => _workoutActivityType = val;
  bool hasWorkoutActivityType() => _workoutActivityType != null;

  // "numericValue" field.
  double? _numericValue;
  double get numericValue => _numericValue ?? 0.0;
  set numericValue(double? val) => _numericValue = val;
  void incrementNumericValue(double amount) =>
      _numericValue = numericValue + amount;
  bool hasNumericValue() => _numericValue != null;

  static HealthValueStruct fromMap(Map<String, dynamic> data) =>
      HealthValueStruct(
        totalDistance: data['totalDistance'] as int?,
        totalEnergyBurned: data['totalEnergyBurned'] as int?,
        totalEnergyBurnedUnit: data['totalEnergyBurnedUnit'] as String?,
        totalDistanceUnit: data['totalDistanceUnit'] as String?,
        workoutActivityType: data['workoutActivityType'] as String?,
        numericValue: castToType<double>(data['numericValue']),
      );

  static HealthValueStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? HealthValueStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'totalDistance': _totalDistance,
        'totalEnergyBurned': _totalEnergyBurned,
        'totalEnergyBurnedUnit': _totalEnergyBurnedUnit,
        'totalDistanceUnit': _totalDistanceUnit,
        'workoutActivityType': _workoutActivityType,
        'numericValue': _numericValue,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'totalDistance': serializeParam(
          _totalDistance,
          ParamType.int,
        ),
        'totalEnergyBurned': serializeParam(
          _totalEnergyBurned,
          ParamType.int,
        ),
        'totalEnergyBurnedUnit': serializeParam(
          _totalEnergyBurnedUnit,
          ParamType.String,
        ),
        'totalDistanceUnit': serializeParam(
          _totalDistanceUnit,
          ParamType.String,
        ),
        'workoutActivityType': serializeParam(
          _workoutActivityType,
          ParamType.String,
        ),
        'numericValue': serializeParam(
          _numericValue,
          ParamType.double,
        ),
      }.withoutNulls;

  static HealthValueStruct fromSerializableMap(Map<String, dynamic> data) =>
      HealthValueStruct(
        totalDistance: deserializeParam(
          data['totalDistance'],
          ParamType.int,
          false,
        ),
        totalEnergyBurned: deserializeParam(
          data['totalEnergyBurned'],
          ParamType.int,
          false,
        ),
        totalEnergyBurnedUnit: deserializeParam(
          data['totalEnergyBurnedUnit'],
          ParamType.String,
          false,
        ),
        totalDistanceUnit: deserializeParam(
          data['totalDistanceUnit'],
          ParamType.String,
          false,
        ),
        workoutActivityType: deserializeParam(
          data['workoutActivityType'],
          ParamType.String,
          false,
        ),
        numericValue: deserializeParam(
          data['numericValue'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'HealthValueStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HealthValueStruct &&
        totalDistance == other.totalDistance &&
        totalEnergyBurned == other.totalEnergyBurned &&
        totalEnergyBurnedUnit == other.totalEnergyBurnedUnit &&
        totalDistanceUnit == other.totalDistanceUnit &&
        workoutActivityType == other.workoutActivityType &&
        numericValue == other.numericValue;
  }

  @override
  int get hashCode => const ListEquality().hash([
        totalDistance,
        totalEnergyBurned,
        totalEnergyBurnedUnit,
        totalDistanceUnit,
        workoutActivityType,
        numericValue
      ]);
}

HealthValueStruct createHealthValueStruct({
  int? totalDistance,
  int? totalEnergyBurned,
  String? totalEnergyBurnedUnit,
  String? totalDistanceUnit,
  String? workoutActivityType,
  double? numericValue,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HealthValueStruct(
      totalDistance: totalDistance,
      totalEnergyBurned: totalEnergyBurned,
      totalEnergyBurnedUnit: totalEnergyBurnedUnit,
      totalDistanceUnit: totalDistanceUnit,
      workoutActivityType: workoutActivityType,
      numericValue: numericValue,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HealthValueStruct? updateHealthValueStruct(
  HealthValueStruct? healthValue, {
  bool clearUnsetFields = true,
}) =>
    healthValue
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addHealthValueStructData(
  Map<String, dynamic> firestoreData,
  HealthValueStruct? healthValue,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (healthValue == null) {
    return;
  }
  if (healthValue.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && healthValue.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final healthValueData =
      getHealthValueFirestoreData(healthValue, forFieldValue);
  final nestedData =
      healthValueData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = healthValue.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHealthValueFirestoreData(
  HealthValueStruct? healthValue, [
  bool forFieldValue = false,
]) {
  if (healthValue == null) {
    return {};
  }
  final firestoreData = mapToFirestore(healthValue.toMap());

  // Add any Firestore field values
  healthValue.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHealthValueListFirestoreData(
  List<HealthValueStruct>? healthValues,
) =>
    healthValues?.map((e) => getHealthValueFirestoreData(e, true)).toList() ??
    [];
