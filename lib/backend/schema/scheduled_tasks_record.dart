import 'dart:async';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class ScheduledTasksRecord extends FirestoreRecord {
  ScheduledTasksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "owner" field.
  DocumentReference? _owner;
  DocumentReference? get owner => _owner;
  bool hasOwner() => _owner != null;

  // "dueDate" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "completed" field.
  bool? _completed;
  bool get completed => _completed ?? false;
  bool hasCompleted() => _completed != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "completedAt" field.
  DateTime? _completedAt;
  DateTime? get completedAt => _completedAt;
  bool hasCompletedAt() => _completedAt != null;

  // "ownerNotes" field.
  String? _ownerNotes;
  String get ownerNotes => _ownerNotes ?? '';
  bool hasOwnerNotes() => _ownerNotes != null;

  // "surgeonsNotes" field.
  List<NoteStruct>? _surgeonsNotes;
  List<NoteStruct> get surgeonsNotes => _surgeonsNotes ?? const [];
  bool hasSurgeonsNotes() => _surgeonsNotes != null;

  // "exerciseType" field.
  String? _exerciseType;
  String get exerciseType => _exerciseType ?? '';
  bool hasExerciseType() => _exerciseType != null;

  // "exerciseTargetReps" field.
  int? _exerciseTargetReps;
  int get exerciseTargetReps => _exerciseTargetReps ?? 0;
  bool hasExerciseTargetReps() => _exerciseTargetReps != null;

  // "exerciseTargetJointAngle" field.
  double? _exerciseTargetJointAngle;
  double get exerciseTargetJointAngle => _exerciseTargetJointAngle ?? 0.0;
  bool hasExerciseTargetJointAngle() => _exerciseTargetJointAngle != null;

  // "exerciseCompletedReps" field.
  int? _exerciseCompletedReps;
  int get exerciseCompletedReps => _exerciseCompletedReps ?? 0;
  bool hasExerciseCompletedReps() => _exerciseCompletedReps != null;

  // "exerciseCompletedJointAngles" field.
  List<double>? _exerciseCompletedJointAngles;
  List<double> get exerciseCompletedJointAngles =>
      _exerciseCompletedJointAngles ?? const [];
  bool hasExerciseCompletedJointAngles() =>
      _exerciseCompletedJointAngles != null;

  // "readingDuration" field.
  int? _readingDuration;
  int get readingDuration => _readingDuration ?? 0;
  bool hasReadingDuration() => _readingDuration != null;

  // "wellnessPain" field.
  int? _wellnessPain;
  int get wellnessPain => _wellnessPain ?? 0;
  bool hasWellnessPain() => _wellnessPain != null;

  // "wellnessAnxiety" field.
  int? _wellnessAnxiety;
  int get wellnessAnxiety => _wellnessAnxiety ?? 0;
  bool hasWellnessAnxiety() => _wellnessAnxiety != null;

  // "wellnessHealth" field.
  int? _wellnessHealth;
  int get wellnessHealth => _wellnessHealth ?? 0;
  bool hasWellnessHealth() => _wellnessHealth != null;

  // "woundImageUrls" field.
  List<String>? _woundImageUrls;
  List<String> get woundImageUrls => _woundImageUrls ?? const [];
  bool hasWoundImageUrls() => _woundImageUrls != null;

  // "woundTags" field.
  List<String>? _woundTags;
  List<String> get woundTags => _woundTags ?? const [];
  bool hasWoundTags() => _woundTags != null;

  // "task" field.
  DocumentReference? _task;
  DocumentReference? get task => _task;
  bool hasTask() => _task != null;

  // "side" field.
  String? _side;
  String get side => _side ?? '';
  bool hasSide() => _side != null;

  // "sortOrder" field.
  double? _sortOrder;
  double get sortOrder => _sortOrder ?? 0.0;
  bool hasSortOrder() => _sortOrder != null;

  // "exerciseTargetSets" field.
  int? _exerciseTargetSets;
  int get exerciseTargetSets => _exerciseTargetSets ?? 0;
  bool hasExerciseTargetSets() => _exerciseTargetSets != null;

  // hold" field.
  int? _exerciseHoldTime;
  int get exerciseHoldTime => _exerciseHoldTime ?? 0;
  bool hasExerciseHoldTime() => _exerciseHoldTime != null;

  // "exercise" field.
  DocumentReference? _exercise;
  DocumentReference? get exercise => _exercise;
  bool hasExercise() => _exercise != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "taskType" field.
  String? _taskType;
  String get taskType => _taskType ?? '';
  bool hasTaskType() => _taskType != null;

  // "route" field.
  String? _route;
  String get route => _route ?? '';
  bool hasRoute() => _route != null;

  // "article" field.
  DocumentReference? _article;
  DocumentReference? get article => _article;
  bool hasArticle() => _article != null;

  DocumentReference? _content_ref;
  DocumentReference? get content_ref => _content_ref;
  bool hasContentRef() => _content_ref != null;



  // "wellnessMobility" field.
  int? _wellnessMobility;
  int get wellnessMobility => _wellnessMobility ?? 0;
  bool hasWellnessMobility() => _wellnessMobility != null;

  // "wellnessDepressed" field.
  int? _wellnessDepressed;
  int get wellnessDepressed => _wellnessDepressed ?? 0;
  bool hasWellnessDepressed() => _wellnessDepressed != null;

  // "painScores" field.
  List<double>? _painScores;
  List<double> get painScores => _painScores ?? const [];
  bool hasPainScores() => _painScores != null;

  // "isTimeBound" field.
  bool? _isTimeBound;
  bool get isTimeBound => _isTimeBound ?? false;
  bool hasIsTimeBound() => _isTimeBound != null;

  // "maxKneeFlexion" field.
  double? _maxKneeFlexion;
  double get maxKneeFlexion => _maxKneeFlexion ?? 0.0;
  bool hasMaxKneeFlexion() => _maxKneeFlexion != null;

  // "maxKneeExtension" field.
  double? _maxKneeExtension;
  double get maxKneeExtension => _maxKneeExtension ?? 0.0;
  bool hasMaxKneeExtension() => _maxKneeExtension != null;

  double? _avgFlexion;
  double get avgFlexion => _avgFlexion ?? 0.0;
  bool hasAvgFlexion() => _avgFlexion != null;

  double? _avgExtension;
  double get avgExtension => _avgExtension ?? 0.0;
  bool hasAvgExtension() => _avgExtension != null;


  // "isKneeFlexionOrExtension" field.
  String? _isKneeFlexionOrExtension;
  String get isKneeFlexionOrExtension => _isKneeFlexionOrExtension ?? '';
  bool hasIsKneeFlexionOrExtension() => _isKneeFlexionOrExtension != null;

  double? _goal1Rating;
  double? get goal1Rating => _goal1Rating;
  bool hasGoal1Rating() => _goal1Rating != null;

  double? _goal2Rating;
  double? get goal2Rating => _goal2Rating;
  bool hasGoal2Rating() => _goal2Rating != null;

  double? _goal3Rating;
  double? get goal3Rating => _goal3Rating;
  bool hasGoal3Rating() => _goal3Rating != null;

  void _initializeFields() {
    _owner = snapshotData['owner'] as DocumentReference?;
    _dueDate = snapshotData['dueDate'] as DateTime?;
    _completed = snapshotData['completed'] as bool?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _completedAt = snapshotData['completedAt'] as DateTime?;
    _ownerNotes = snapshotData['ownerNotes'] as String?;
    _surgeonsNotes = getStructList(
      snapshotData['surgeonsNotes'],
      NoteStruct.fromMap,
    );
    _exerciseType = snapshotData['exerciseType'] as String?;
    _exerciseTargetReps = snapshotData['exerciseTargetReps'] as int?;
    _exerciseTargetJointAngle =
        castToType<double>(snapshotData['exerciseTargetJointAngle']);
    _exerciseCompletedReps = snapshotData['exerciseCompletedReps'] as int?;
    _exerciseCompletedJointAngles =
        getDataList(snapshotData['exerciseCompletedJointAngles']);
    _readingDuration = snapshotData['readingDuration'] as int?;
    _wellnessPain = snapshotData['wellnessPain'] as int?;
    _wellnessAnxiety = snapshotData['wellnessAnxiety'] as int?;
    _wellnessHealth = snapshotData['wellnessHealth'] as int?;
    _woundImageUrls = getDataList(snapshotData['woundImageUrls']);
    _woundTags = getDataList(snapshotData['woundTags']);
    _task = snapshotData['task'] as DocumentReference?;
    _side = snapshotData['side'] as String?;
    _sortOrder = castToType<double>(snapshotData['sortOrder']);
    _exerciseTargetSets = snapshotData['exerciseTargetSets'] as int?;
    _exerciseHoldTime = snapshotData['exerciseHoldTime'] as int?;

    _exercise = snapshotData['exercise'] as DocumentReference?;
    _title = snapshotData['title'] as String?;
    _taskType = snapshotData['taskType'] as String?;
    _route = snapshotData['route'] as String?;
    _article = snapshotData['article'] as DocumentReference?;

    _content_ref = snapshotData['content_ref'] as DocumentReference?;


    _wellnessMobility = snapshotData['wellnessMobility'] as int?;
    _wellnessDepressed = snapshotData['wellnessDepressed'] as int?;
    _painScores = getDataList(snapshotData['painScores']);
    _isTimeBound = snapshotData['isTimeBound'] as bool?;
    _maxKneeFlexion = castToType<double>(snapshotData['maxKneeFlexion']);
    _maxKneeExtension = castToType<double>(snapshotData['maxKneeExtension']);
    _avgFlexion = castToType<double>(snapshotData['avgFlexion']);
    _avgExtension = castToType<double>(snapshotData['avgExtension']);

    _isKneeFlexionOrExtension =
        snapshotData['isKneeFlexionOrExtension'] as String?;
    _goal1Rating = snapshotData['goal1Rating'] as double?;
    _goal2Rating = snapshotData['goal2Rating'] as double?;
    _goal3Rating = snapshotData['goal3Rating'] as double?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('scheduled_tasks');

  static Stream<ScheduledTasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ScheduledTasksRecord.fromSnapshot(s));

  static Future<ScheduledTasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ScheduledTasksRecord.fromSnapshot(s));

  static ScheduledTasksRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ScheduledTasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ScheduledTasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ScheduledTasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ScheduledTasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ScheduledTasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createScheduledTasksRecordData({
  DocumentReference? owner,
  DateTime? dueDate,
  bool? completed,
  DateTime? createdAt,
  DateTime? completedAt,
  String? ownerNotes,
  String? exerciseType,
  int? exerciseTargetReps,
  double? exerciseTargetJointAngle,
  int? exerciseCompletedReps,
  List<double>? exerciseCompletedJointAngles,
  int? readingDuration,
  int? wellnessPain,
  int? wellnessAnxiety,
  int? wellnessHealth,
  DocumentReference? task,
  String? side,
  double? sortOrder,
  int? exerciseTargetSets,
  int? exerciseHoldTime,
  double? goal1Rating,
  double? goal2Rating,
  double? goal3Rating,
  DocumentReference? exercise,
  String? title,
  String? taskType,
  String? route,
  DocumentReference? article,
  DocumentReference? content_ref,


  int? wellnessMobility,
  int? wellnessDepressed,
  bool? isTimeBound,
  double? maxKneeFlexion,
  double? maxKneeExtension,
  double? avgFlexion,
  double? avgExtension,

  String? isKneeFlexionOrExtension,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'owner': owner,
      'dueDate': dueDate,
      'completed': completed,
      'createdAt': createdAt,
      'completedAt': completedAt,
      'ownerNotes': ownerNotes,
      'readingDuration': readingDuration,
      'task': task,
      'exercise': exercise,
      'title': title,
      'taskType': taskType,
      'route': route,
      'article': article,
      'content_ref':content_ref,

    }.withoutNulls,
  );

  return firestoreData;
}
