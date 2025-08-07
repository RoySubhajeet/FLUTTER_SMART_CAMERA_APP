// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class NameValuePairStruct extends FFFirebaseStruct {
  NameValuePairStruct({
    String? name,
    String? value,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _value = value,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;
  bool hasName() => _name != null;

  // "value" field.
  String? _value;
  String get value => _value ?? '';
  set value(String? val) => _value = val;
  bool hasValue() => _value != null;

  static NameValuePairStruct fromMap(Map<String, dynamic> data) =>
      NameValuePairStruct(
        name: data['name'] as String?,
        value: data['value'] as String?,
      );

  static NameValuePairStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? NameValuePairStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'value': _value,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'value': serializeParam(
          _value,
          ParamType.String,
        ),
      }.withoutNulls;

  static NameValuePairStruct fromSerializableMap(Map<String, dynamic> data) =>
      NameValuePairStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NameValuePairStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NameValuePairStruct &&
        name == other.name &&
        value == other.value;
  }

  @override
  int get hashCode => const ListEquality().hash([name, value]);
}

NameValuePairStruct createNameValuePairStruct({
  String? name,
  String? value,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NameValuePairStruct(
      name: name,
      value: value,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NameValuePairStruct? updateNameValuePairStruct(
  NameValuePairStruct? nameValuePair, {
  bool clearUnsetFields = true,
}) =>
    nameValuePair
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addNameValuePairStructData(
  Map<String, dynamic> firestoreData,
  NameValuePairStruct? nameValuePair,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (nameValuePair == null) {
    return;
  }
  if (nameValuePair.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && nameValuePair.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final nameValuePairData =
      getNameValuePairFirestoreData(nameValuePair, forFieldValue);
  final nestedData =
      nameValuePairData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = nameValuePair.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNameValuePairFirestoreData(
  NameValuePairStruct? nameValuePair, [
  bool forFieldValue = false,
]) {
  if (nameValuePair == null) {
    return {};
  }
  final firestoreData = mapToFirestore(nameValuePair.toMap());

  // Add any Firestore field values
  nameValuePair.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNameValuePairListFirestoreData(
  List<NameValuePairStruct>? nameValuePairs,
) =>
    nameValuePairs
        ?.map((e) => getNameValuePairFirestoreData(e, true))
        .toList() ??
    [];
