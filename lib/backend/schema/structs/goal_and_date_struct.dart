// ignore_for_file: unnecessary_getters_setters
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../../core/nav/serialization_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class GoalAndDateStruct extends FFFirebaseStruct {
  GoalAndDateStruct({
    String? goal,
    DateTime? date,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _goal = goal,
        _date = date,
        super(firestoreUtilData);

  // "goal" field.
  String? _goal;
  String get goal => _goal ?? '';
  set goal(String? val) => _goal = val;
  bool hasGoal() => _goal != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;
  bool hasDate() => _date != null;

  static GoalAndDateStruct fromMap(Map<String, dynamic> data) =>
      GoalAndDateStruct(
        goal: data['goal'] as String?,
        date: data['date'] as DateTime?,
      );

  static GoalAndDateStruct? maybeFromMap(dynamic data) =>
      data is Map<String, dynamic> ? GoalAndDateStruct.fromMap(data) : null;

  Map<String, dynamic> toMap() => {
        'goal': _goal,
        'date': _date,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'goal': serializeParam(
          _goal,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static GoalAndDateStruct fromSerializableMap(Map<String, dynamic> data) =>
      GoalAndDateStruct(
        goal: deserializeParam(
          data['goal'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'GoalAndDateStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GoalAndDateStruct &&
        goal == other.goal &&
        date == other.date;
  }

  @override
  int get hashCode => const ListEquality().hash([goal, date]);
}

GoalAndDateStruct createGoalAndDateStruct({
  String? goal,
  DateTime? date,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GoalAndDateStruct(
      goal: goal,
      date: date,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GoalAndDateStruct? updateGoalAndDateStruct(
  GoalAndDateStruct? goalAndDate, {
  bool clearUnsetFields = true,
}) =>
    goalAndDate
      ?..firestoreUtilData =
          FirestoreUtilData(clearUnsetFields: clearUnsetFields);

void addGoalAndDateStructData(
  Map<String, dynamic> firestoreData,
  GoalAndDateStruct? goalAndDate,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (goalAndDate == null) {
    return;
  }
  if (goalAndDate.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  if (!forFieldValue && goalAndDate.firestoreUtilData.clearUnsetFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final goalAndDateData =
      getGoalAndDateFirestoreData(goalAndDate, forFieldValue);
  final nestedData =
      goalAndDateData.map((k, v) => MapEntry('$fieldName.$k', v));

  final create = goalAndDate.firestoreUtilData.create;
  firestoreData.addAll(create ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGoalAndDateFirestoreData(
  GoalAndDateStruct? goalAndDate, [
  bool forFieldValue = false,
]) {
  if (goalAndDate == null) {
    return {};
  }
  final firestoreData = mapToFirestore(goalAndDate.toMap());

  // Add any Firestore field values
  goalAndDate.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGoalAndDateListFirestoreData(
  List<GoalAndDateStruct>? goalAndDates,
) =>
    goalAndDates?.map((e) => getGoalAndDateFirestoreData(e, true)).toList() ??
    [];
