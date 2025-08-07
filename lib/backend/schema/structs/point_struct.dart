// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class PointStruct extends FFFirebaseStruct {
  PointStruct({
    double? dx,
    double? dy,
    double? dz,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _dx = dx,
        _dy = dy,
        _dz = dz,
        super(firestoreUtilData);

  // "dx" field.
  double? _dx;
  double get dx => _dx ?? 0.0;
  set dx(double? val) => _dx = val;
  void incrementDx(double amount) => _dx = dx + amount;
  bool hasDx() => _dx != null;

  // "dy" field.
  double? _dy;
  double get dy => _dy ?? 0.0;
  set dy(double? val) => _dy = val;
  void incrementDy(double amount) => _dy = dy + amount;
  bool hasDy() => _dy != null;

  // "dz" field.
  double? _dz;
  double get dz => _dz ?? 0.0;
  set dz(double? val) => _dz = val;
  void incrementDz(double amount) => _dz = dz + amount;
  bool hasDz() => _dz != null;

  static PointStruct fromMap(Map<String, dynamic> data) => PointStruct(
        dx: castToType<double>(data['dx']),
        dy: castToType<double>(data['dy']),
        dz: castToType<double>(data['dz']),
      );

  static PointStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? PointStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'dx': _dx,
        'dy': _dy,
        'dz': _dz,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'dx': serializeParam(
          _dx,
          ParamType.double,
        ),
        'dy': serializeParam(
          _dy,
          ParamType.double,
        ),
        'dz': serializeParam(
          _dz,
          ParamType.double,
        ),
      }.withoutNulls;

  static PointStruct fromSerializableMap(Map<String, dynamic> data) =>
      PointStruct(
        dx: deserializeParam(
          data['dx'],
          ParamType.double,
          false,
        ),
        dy: deserializeParam(
          data['dy'],
          ParamType.double,
          false,
        ),
        dz: deserializeParam(
          data['dz'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'PointStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PointStruct &&
        dx == other.dx &&
        dy == other.dy &&
        dz == other.dz;
  }

  @override
  int get hashCode => const ListEquality().hash([dx, dy, dz]);
}

PointStruct createPointStruct({
  double? dx,
  double? dy,
  double? dz,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PointStruct(
      dx: dx,
      dy: dy,
      dz: dz,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PointStruct? updatePointStruct(
  PointStruct? point, {
  bool clearUnsetFields = true,
}) =>
    point
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addPointStructData(
  Map<String, dynamic> firestoreData,
  PointStruct? point,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (point == null) {
    return;
  }
  if (point.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && point.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final pointData = getPointFirestoreData(point, forFieldValue);
  final nestedData = pointData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = point.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPointFirestoreData(
  PointStruct? point, [
  bool forFieldValue = false,
]) {
  if (point == null) {
    return {};
  }
  final firestoreData = mapToFirestore(point.toMap());

  // Add any Firestore field values
  point.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPointListFirestoreData(
  List<PointStruct>? points,
) =>
    points?.map((e) => getPointFirestoreData(e, true)).toList() ?? [];
