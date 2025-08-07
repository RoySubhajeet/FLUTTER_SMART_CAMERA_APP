// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class NoteStruct extends FFFirebaseStruct {
  NoteStruct({
    DocumentReference? createdBy,
    DateTime? createdAt,
    String? text,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _createdBy = createdBy,
        _createdAt = createdAt,
        _text = text,
        super(firestoreUtilData);

  // "createdBy" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  set createdBy(DocumentReference? val) => _createdBy = val;
  bool hasCreatedBy() => _createdBy != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;
  bool hasCreatedAt() => _createdAt != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  set text(String? val) => _text = val;
  bool hasText() => _text != null;

  static NoteStruct fromMap(Map<String, dynamic> data) => NoteStruct(
        createdBy: data['createdBy'] as DocumentReference?,
        createdAt: data['createdAt'] as DateTime?,
        text: data['text'] as String?,
      );

  static NoteStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? NoteStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'createdBy': _createdBy,
        'createdAt': _createdAt,
        'text': _text,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'createdBy': serializeParam(
          _createdBy,
          ParamType.DocumentReference,
        ),
        'createdAt': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'text': serializeParam(
          _text,
          ParamType.String,
        ),
      }.withoutNulls;

  static NoteStruct fromSerializableMap(Map<String, dynamic> data) =>
      NoteStruct(
        createdBy: deserializeParam(
          data['createdBy'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        createdAt: deserializeParam(
          data['createdAt'],
          ParamType.DateTime,
          false,
        ),
        text: deserializeParam(
          data['text'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NoteStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NoteStruct &&
        createdBy == other.createdBy &&
        createdAt == other.createdAt &&
        text == other.text;
  }

  @override
  int get hashCode => const ListEquality().hash([createdBy, createdAt, text]);
}

NoteStruct createNoteStruct({
  DocumentReference? createdBy,
  DateTime? createdAt,
  String? text,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NoteStruct(
      createdBy: createdBy,
      createdAt: createdAt,
      text: text,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NoteStruct? updateNoteStruct(
  NoteStruct? note, {
  bool clearUnsetFields = true,
}) =>
    note
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addNoteStructData(
  Map<String, dynamic> firestoreData,
  NoteStruct? note,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (note == null) {
    return;
  }
  if (note.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && note.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final noteData = getNoteFirestoreData(note, forFieldValue);
  final nestedData = noteData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = note.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNoteFirestoreData(
  NoteStruct? note, [
  bool forFieldValue = false,
]) {
  if (note == null) {
    return {};
  }
  final firestoreData = mapToFirestore(note.toMap());

  // Add any Firestore field values
  note.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNoteListFirestoreData(
  List<NoteStruct>? notes,
) =>
    notes?.map((e) => getNoteFirestoreData(e, true)).toList() ?? [];
