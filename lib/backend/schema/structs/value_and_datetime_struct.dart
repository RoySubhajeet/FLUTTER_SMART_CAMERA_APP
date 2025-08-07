// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class ValueAndDatetimeStruct extends FFFirebaseStruct {
  ValueAndDatetimeStruct({
    int? value,
    DateTime? datetime,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _value = value,
        _datetime = datetime,
        super(firestoreUtilData);

  // "value" field.
  int? _value;
  int get value => _value ?? 0;
  set value(int? val) => _value = val;
  void incrementValue(int amount) => _value = value + amount;
  bool hasValue() => _value != null;

  // "datetime" field.
  DateTime? _datetime;
  DateTime? get datetime => _datetime;
  set datetime(DateTime? val) => _datetime = val;
  bool hasDatetime() => _datetime != null;

  static ValueAndDatetimeStruct fromMap(Map<String, dynamic> data) =>
      ValueAndDatetimeStruct(
        value: data['value'] as int?,
        datetime: data['datetime'] as DateTime?,
      );

  static ValueAndDatetimeStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic>
          ? ValueAndDatetimeStruct.fromMap(data)
          : null;

  Map<String, dynamic> toMap() => {
        'value': _value,
        'datetime': _datetime,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'value': serializeParam(
          _value,
          ParamType.int,
        ),
        'datetime': serializeParam(
          _datetime,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ValueAndDatetimeStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ValueAndDatetimeStruct(
        value: deserializeParam(
          data['value'],
          ParamType.int,
          false,
        ),
        datetime: deserializeParam(
          data['datetime'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ValueAndDatetimeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ValueAndDatetimeStruct &&
        value == other.value &&
        datetime == other.datetime;
  }

  @override
  int get hashCode => const ListEquality().hash([value, datetime]);
}

ValueAndDatetimeStruct createValueAndDatetimeStruct({
  int? value,
  DateTime? datetime,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ValueAndDatetimeStruct(
      value: value,
      datetime: datetime,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ValueAndDatetimeStruct? updateValueAndDatetimeStruct(
  ValueAndDatetimeStruct? valueAndDatetime, {
  bool clearUnsetFields = true,
}) =>
    valueAndDatetime
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addValueAndDatetimeStructData(
  Map<String, dynamic> firestoreData,
  ValueAndDatetimeStruct? valueAndDatetime,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (valueAndDatetime == null) {
    return;
  }
  if (valueAndDatetime.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && valueAndDatetime.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final valueAndDatetimeData =
      getValueAndDatetimeFirestoreData(valueAndDatetime, forFieldValue);
  final nestedData =
      valueAndDatetimeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = valueAndDatetime.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getValueAndDatetimeFirestoreData(
  ValueAndDatetimeStruct? valueAndDatetime, [
  bool forFieldValue = false,
]) {
  if (valueAndDatetime == null) {
    return {};
  }
  final firestoreData = mapToFirestore(valueAndDatetime.toMap());

  // Add any Firestore field values
  valueAndDatetime.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getValueAndDatetimeListFirestoreData(
  List<ValueAndDatetimeStruct>? valueAndDatetimes,
) =>
    valueAndDatetimes
        ?.map((e) => getValueAndDatetimeFirestoreData(e, true))
        .toList() ??
    [];
