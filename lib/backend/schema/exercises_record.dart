import 'dart:async';

import 'package:from_css_color/from_css_color.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class ExercisesRecord extends FirestoreRecord {
  ExercisesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasName() => _title != null;


  String? _equipmentName;
  String get equipmentName => _equipmentName ?? '';
  bool hasEquipmentName() => _equipmentName != null;



  // "video" field.
  String? _video;
  String get video => _video ?? '';
  bool hasVideo() => _video != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "description" field.
  String? _description;
  String? _pageAsHtml;
  String get pageAsHtml => _pageAsHtml ?? '';

  bool hasPageAsHtml() => _pageAsHtml != null;

  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "article" field.
  DocumentReference? _article;
  DocumentReference? get article => _article;
  bool hasArticle() => _article != null;


  DocumentReference? _altExercise;
  DocumentReference? get altExercise => _altExercise;
  bool hasAltExercise() => _altExercise != null;

  // "published" field.
  bool? _published;
  bool get published => _published ?? false;
  bool hasPublished() => _published != null;

  String? _offerBothSide;
  String get offerBothSide => _offerBothSide ?? '';
  bool hasofferBothSide() => _offerBothSide != null;

  String? _usersPositionToCamera;
  String get usersPositionToCamera => _usersPositionToCamera ?? '';
  bool hasusersPositionToCamera() => _usersPositionToCamera != null;

  String? _startingPosition;
  String get startingPosition => _startingPosition ?? '';
  bool hasstartingPosition() => _startingPosition != null;

  String? _startingPositionAction;
  String get startingPositionAction => _startingPositionAction?? '';
  bool hasstartingPositionAction() => _startingPositionAction != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _equipmentName=snapshotData['equipmentNeeded'] as String?;

    _video = snapshotData['video'] as String?;
    _image = snapshotData['image'] as String?;
    _description = snapshotData['description'] as String?;

    _article = snapshotData['article'] as DocumentReference?;
    _altExercise = snapshotData['altExercise'] as DocumentReference?;

    if(_altExercise==null)
      {
         _altExercise = FirebaseFirestore.instance.doc("/exercises/unknown");
      }

    _published = snapshotData['published'] as bool?;

    _pageAsHtml = snapshotData['html'] as String?;
    _offerBothSide = snapshotData['offerBothSides'] as String?;
    _usersPositionToCamera =snapshotData['UsersPositionToCamera'] as String?;
    _startingPosition=snapshotData['startingPosition'] as String?;
    _startingPositionAction=snapshotData['startingPositionAction'] as String?;


  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('exercises');

  static Stream<ExercisesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ExercisesRecord.fromSnapshot(s));

  static Future<ExercisesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ExercisesRecord.fromSnapshot(s));

  static ExercisesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ExercisesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ExercisesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ExercisesRecord._(reference, mapFromFirestore(data));


  @override
  String toString() =>
      'ExercisesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ExercisesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createExercisesRecordData({
  String? title,
  String? video,
  String? image,
  String? description,
  DocumentReference? article,
  bool? published,

  String? pageAsHtml,

}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'video': video,
      'image': image,
      'description': description,
      'article': article,
      'published': published,

      'pageAsHtml': pageAsHtml,

    }.withoutNulls,
  );

  return firestoreData;
}
