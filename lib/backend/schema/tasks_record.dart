import 'dart:async';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class TasksRecord extends FirestoreRecord {
  TasksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "program" field.
  DocumentReference? _program;
  DocumentReference? get program => _program;
  bool hasProgram() => _program != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "subtitle" field.
  String? _subtitle;
  String get subtitle => _subtitle ?? '';
  bool hasSubtitle() => _subtitle != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "sortOrder" field.
  double? _sortOrder;
  double get sortOrder => _sortOrder ?? 0.0;
  bool hasSortOrder() => _sortOrder != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "explanationArticle" field.
  DocumentReference? _explanationArticle;
  DocumentReference? get explanationArticle => _explanationArticle;
  bool hasExplanationArticle() => _explanationArticle != null;

  // "taskType" field.
  String? _taskType;
  String get taskType => _taskType ?? '';
  bool hasTaskType() => _taskType != null;

  // "targetReps" field.
  int? _targetReps;
  int get targetReps => _targetReps ?? 0;
  bool hasTargetReps() => _targetReps != null;

  // "targetAngle" field.
  double? _targetAngle;
  double get targetAngle => _targetAngle ?? 0.0;
  bool hasTargetAngle() => _targetAngle != null;

  // "route" field.
  String? _route;
  String get route => _route ?? '';
  bool hasRoute() => _route != null;

  // "startEvent" field.
  String? _startEvent;
  String get startEvent => _startEvent ?? '';
  bool hasStartEvent() => _startEvent != null;

  // "endEvent" field.
  String? _endEvent;
  String get endEvent => _endEvent ?? '';
  bool hasEndEvent() => _endEvent != null;

  // "nDaysAfterStartEventToBegin" field.
  int? _nDaysAfterStartEventToBegin;
  int get nDaysAfterStartEventToBegin => _nDaysAfterStartEventToBegin ?? 0;
  bool hasNDaysAfterStartEventToBegin() => _nDaysAfterStartEventToBegin != null;

  // "notionId" field.
  String? _notionId;
  String get notionId => _notionId ?? '';
  bool hasNotionId() => _notionId != null;

  // "targetSets" field.
  int? _targetSets;
  int get targetSets => _targetSets ?? 0;
  bool hasTargetSets() => _targetSets != null;


  int? _holdTime;
  int get holdTime => _holdTime ?? 0;
  bool hasHoldTime() => _holdTime != null;

  // "frequency" field.
  String? _frequency;
  String get frequency => _frequency ?? '';
  bool hasFrequency() => _frequency != null;

  int? _nDaysAfterEndEventToFinish;
  int get nDaysAfterEndEventToFinish => _nDaysAfterEndEventToFinish ?? 0;
  bool hasNDaysAfterEndEventToFinish() => _nDaysAfterEndEventToFinish != null;

  // "readingArticle" field.
  DocumentReference? _readingArticle;
  DocumentReference? get readingArticle => _readingArticle;
  bool hasReadingArticle() => _readingArticle != null;

  // "article" field.
  DocumentReference? _article;
  DocumentReference? get article => _article;
  bool hasArticle() => _article != null;

  // "exercise" field.
  DocumentReference? _exercise;
  DocumentReference? get exercise => _exercise;
  bool hasExercise() => _exercise != null;


  DocumentReference? _content_ref;
  DocumentReference? get content_ref => _content_ref;
  bool hasContent() => _content_ref != null;



  void _initializeFields() {
    _program = snapshotData['program_ref'] as DocumentReference?;
    _title = snapshotData['title'] as String?;
    _subtitle = snapshotData['subtitle'] as String?;
    _description = snapshotData['description'] as String?;
    _sortOrder = castToType<double>(snapshotData['sortOrder']);
    _imageUrl = snapshotData['imageUrl'] as String?;
    _explanationArticle =
        snapshotData['explanationArticle'] as DocumentReference?;
    _taskType = snapshotData['taskType'] as String?;
    _targetReps = snapshotData['targetReps'] as int?;
    _targetAngle = castToType<double>(snapshotData['targetAngle']);
    _route = snapshotData['route'] as String?;
    _startEvent = snapshotData['startEvent'] as String?;
    _endEvent = snapshotData['endEvent'] as String?;
    _nDaysAfterStartEventToBegin =
        snapshotData['nDaysFromProgramStartDate'] as int?;
    _notionId = snapshotData['notionId'] as String?;
    _targetSets = snapshotData['targetSets'] as int?;
    _holdTime=snapshotData['Hold'] as int?;
    _frequency = snapshotData['frequency'] as String?;

    _nDaysAfterEndEventToFinish =
        snapshotData['nDaysTillProgramStartDate'] as int?;
    _readingArticle = snapshotData['readingArticle'] as DocumentReference?;
    _article = snapshotData['article'] as DocumentReference?;
    _exercise = snapshotData['exercise'] as DocumentReference?;
    _content_ref = snapshotData['content_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('course');

  static Stream<TasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TasksRecord.fromSnapshot(s));

  static Future<TasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TasksRecord.fromSnapshot(s));

  static TasksRecord fromSnapshot(DocumentSnapshot snapshot) => TasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTasksRecordData({
  DocumentReference? program,
  String? title,
  String? subtitle,
  String? description,
  double? sortOrder,
  String? imageUrl,
  DocumentReference? explanationArticle,
  String? taskType,
  int? targetReps,
  double? targetAngle,
  String? route,
  String? startEvent,
  String? endEvent,
  int? nDaysAfterStartEventToBegin,
  String? notionId,
  int? targetSets,
  String? frequency,

  int? nDaysAfterEndEventToFinish,
  DocumentReference? readingArticle,
  DocumentReference? article,
  DocumentReference? exercise,
  bool? isTimeBound,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'program_ref': program,
      'title': title,
      'subtitle': subtitle,
      'description': description,
      'sortOrder': sortOrder,
      'imageUrl': imageUrl,
      'explanationArticle': explanationArticle,
      'taskType': taskType,
      'targetReps': targetReps,
      'targetAngle': targetAngle,
      'route': route,
      'startEvent': startEvent,
      'endEvent': endEvent,
      'nDaysAfterStartEventToBegin': nDaysAfterStartEventToBegin,
      'notionId': notionId,
      'targetSets': targetSets,
      'frequency': frequency,

      'nDaysAfterEndEventToFinish': nDaysAfterEndEventToFinish,
      'readingArticle': readingArticle,
      'article': article,
      'exercise': exercise,
    }.withoutNulls,
  );

  return firestoreData;
}
