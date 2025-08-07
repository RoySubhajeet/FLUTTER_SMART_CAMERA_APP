import 'dart:async';

import 'package:from_css_color/from_css_color.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class ArticlesRecord extends FirestoreRecord {
  ArticlesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;



  // "image_url" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "video_url" field.
  String? _videoUrl;
  String get videoUrl => _videoUrl ?? '';
  bool hasVideoUrl() => _videoUrl != null;

  // "author" field.
  String? _author;
  String get author => _author ?? '';
  bool hasAuthor() => _author != null;

  String? _program;
  String get  program=> _program ?? '';
  bool hasprogram() => _program != null;
  // "pageAsHtml" field.
  String? _pageAsHtml;
  String get pageAsHtml => _pageAsHtml ?? '';
  bool hasPageAsHtml() => _pageAsHtml != null;

  void _initializeFields() {
    //_createdAt = snapshotData['created_at'] as DateTime?;
    _title = snapshotData['title'] as String?;

    _imageUrl = snapshotData['image'] as String?;
    _videoUrl = snapshotData['video'] as String?;
    _author = snapshotData['author'] as String?;
    _program=snapshotData['program_id'] as String?;


    _pageAsHtml = snapshotData['html'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('articles');

  static Stream<ArticlesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ArticlesRecord.fromSnapshot(s));

  static Future<ArticlesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ArticlesRecord.fromSnapshot(s));

  static ArticlesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ArticlesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ArticlesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ArticlesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ArticlesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ArticlesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createArticlesRecordData({
  DateTime? createdAt,
  DateTime? createTime,
  String? title,
  String? body,
  String? imageUrl,
  String? videoUrl,
  String? author,
  String? pageAsMarkdown,
  String? name,
  String? pageAsHtml,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'created_at': createdAt,
      'title': title,
      'body': body,
      'image_url': imageUrl,
      'video_url': videoUrl,
      'author': author,
      'pageAsMarkdown': pageAsMarkdown,
      'name': name,
      'pageAsHtml': pageAsHtml,
    }.withoutNulls,
  );

  return firestoreData;
}
