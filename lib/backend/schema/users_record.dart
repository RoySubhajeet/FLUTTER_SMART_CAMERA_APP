import 'dart:async';

import 'package:from_css_color/from_css_color.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';


class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;
  String? _education;
  String get education => _education ?? '';
  bool hasEducation() => _education != null;




  String? _department;
  String get department => _department ?? '';

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "password" field.
  String? _password;
  String get password => _password ?? '';
  bool hasPassword() => _password != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "date_of_birth" field.
  DateTime? _dateOfBirth;
  DateTime? get dateOfBirth => _dateOfBirth;
  bool hasDateOfBirth() => _dateOfBirth != null;

  // "liked_articles" field.
  List<DocumentReference>? _likedArticles;
  List<DocumentReference> get likedArticles => _likedArticles ?? const [];
  bool hasLikedArticles() => _likedArticles != null;

  // "stage" field.
  String? _stage;
  String get stage => _stage ?? '';
  bool hasStage() => _stage != null;

  // "is_post_operative" field.
  bool? _isPostOperative;
  bool get isPostOperative => _isPostOperative ?? false;
  bool hasIsPostOperative() => _isPostOperative != null;


  List<DocumentReference>? _patients;
  List<DocumentReference> get patients => _patients ?? const [];
  bool hasPatients() => _patients != null;


  // "roles" field.
  List<String>? _roles;
  List<String> get roles => _roles ?? const [];
  bool hasRoles() => _roles != null;

  // "date_of_surgery" field.
  DateTime? _dateOfSurgery;
  DateTime? get dateOfSurgery => _dateOfSurgery;
  bool hasDateOfSurgery() => _dateOfSurgery != null;

  // "care_team" field.
  List<DocumentReference>? _careTeam;
  List<DocumentReference> get careTeam => _careTeam ?? const [];
  bool hasCareTeam() => _careTeam != null;

  // "program" field.
  DocumentReference? _program;
  DocumentReference? get program => _program;
  bool hasProgram() => _program != null;

  // "side" field.
  String? _side;
  String get side => _side ?? '';
  bool hasSide() => _side != null;

  // "insurer" field.
  String? _insurer;
  String get insurer => _insurer ?? '';
  bool hasInsurer() => _insurer != null;

  // "program_start_date" field.
  DateTime? _programStartDate;
  DateTime? get programStartDate => _programStartDate;
  bool hasProgramStartDate() => _programStartDate != null;

  // "program_end_date" field.
  DateTime? _programEndDate;
  DateTime? get programEndDate => _programEndDate;
  bool hasProgramEndDate() => _programEndDate != null;

  // "discharge_date" field.
  DateTime? _dischargeDate;
  DateTime? get dischargeDate => _dischargeDate;
  bool hasDischargeDate() => _dischargeDate != null;

  // "isHealthConnected" field.
  bool? _isHealthConnected;
  bool get isHealthConnected => _isHealthConnected ?? false;
  bool hasIsHealthConnected() => _isHealthConnected != null;

  // "priority" field.
  List<String>? _priority;
  List<String> get priority => _priority ?? const [];
  bool hasPriority() => _priority != null;

  // "time_set_aside" field.
  int? _timeSetAside;
  int get timeSetAside => _timeSetAside ?? 0;
  bool hasTimeSetAside() => _timeSetAside != null;

  String? _modelNumber;
  String get modelNumber => _modelNumber ?? '';
  bool hasModelNumber() => _modelNumber != null;

  // "goal1" field.
  String? _goal1;
  String get goal1 => _goal1 ?? '';
  bool hasGoal1() => _goal1 != null;

  // "goal2" field.
  String? _goal2;
  String get goal2 => _goal2 ?? '';
  bool hasGoal2() => _goal2 != null;

  // "goal3" field.
  String? _goal3;
  String get goal3 => _goal3 ?? '';
  bool hasGoal3() => _goal3 != null;
  
  // "goal4" field.
  String? _goal4;
  String get goal4 => _goal4 ?? '';
  bool hasGoal4() => _goal4 != null;

  // "goal5" field.
  String? _goal5;
  String get goal5 => _goal5 ?? '';
  bool hasGoal5() => _goal5 != null;

  // "romScore" field.
  double? _romScore;
  double get romScore => _romScore ?? 0.0;
  bool hasRomScore() => _romScore != null;

  // "painScore" field.
  double? _painScore;
  double get painScore => _painScore ?? 0.0;
  bool hasPainScore() => _painScore != null;

  // "engagementScore" field.
  double? _engagementScore;
  double get engagementScore => _engagementScore ?? 0.0;
  bool hasEngagementScore() => _engagementScore != null;


  // "preOpMaxKneeFlexion" field.
  double? _preOpMaxKneeFlexion;
  double get preOpMaxKneeFlexion => _preOpMaxKneeFlexion ?? 0.0;
  bool hasPreOpMaxKneeFlexion() => _preOpMaxKneeFlexion != null;

  // "postOpMaxKneeFlexion" field.
  double? _postOpMaxKneeFlexion;
  double get postOpMaxKneeFlexion => _postOpMaxKneeFlexion ?? 0.0;
  bool hasPostOpMaxKneeFlexion() => _postOpMaxKneeFlexion != null;
  
  bool get isSurgeon => (roles?.toList() ?? []).contains('surgeon');
  bool get isPhysio => (roles?.toList() ?? []).contains('physio');

  bool get isHospitalAdmin => (roles?.toList() ?? []).contains('hospitaladmin');
  bool get isAdmin => (roles?.toList() ?? []).contains('admin');
  bool get isStudent => (roles?.toList() ?? []).contains('student');

  // "preOpMaxKneeExtension" field.
  double? _preOpMaxKneeExtension;
  double get preOpMaxKneeExtension => _preOpMaxKneeExtension ?? 0.0;
  bool hasPreOpMaxKneeExtension() => _preOpMaxKneeExtension != null;

  // "postOpMaxKneeExtension" field.
  double? _postOpMaxKneeExtension;
  double get postOpMaxKneeExtension => _postOpMaxKneeExtension ?? 0.0;



  double? _stepImprovementPercentage;
  double get stepImprovementPercentage => _stepImprovementPercentage ?? 0.0;

  bool hasPostOpMaxKneeExtension() => _postOpMaxKneeExtension != null;

  // "time_preOpMaxKneeFlexion" field.
  DateTime? _timePreOpMaxKneeFlexion;
  DateTime? get timePreOpMaxKneeFlexion => _timePreOpMaxKneeFlexion;
  bool hasTimePreOpMaxKneeFlexion() => _timePreOpMaxKneeFlexion != null;

  // "time_postOpMaxKneeFlexion" field.
  DateTime? _timePostOpMaxKneeFlexion;
  DateTime? get timePostOpMaxKneeFlexion => _timePostOpMaxKneeFlexion;
  bool hasTimePostOpMaxKneeFlexion() => _timePostOpMaxKneeFlexion != null;

  // "time_preOpMaxKneeExtension" field.
  DateTime? _timePreOpMaxKneeExtension;
  DateTime? get timePreOpMaxKneeExtension => _timePreOpMaxKneeExtension;
  bool hasTimePreOpMaxKneeExtension() => _timePreOpMaxKneeExtension != null;

  // "time_postOpMaxKneeExtension" field.
  DateTime? _timePostOpMaxKneeExtension;
  DateTime? get timePostOpMaxKneeExtension => _timePostOpMaxKneeExtension;
  bool hasTimePostOpMaxKneeExtension() => _timePostOpMaxKneeExtension != null;

  bool?  _isProfileCreated ;
  int?  _isApprovedByDoctor ;
  DocumentReference? _Hospital;
  DocumentReference? _HospitalID;
  DocumentReference? _Doctor;
  bool?  _isUpdateAvailable ;
  bool? isProfileCreated() => _isProfileCreated == null? false : _isProfileCreated;
  bool? isUpdateAvailable() => _isUpdateAvailable == null? false : _isUpdateAvailable;
  int? isApprovedByDoctor() => _isApprovedByDoctor == null? 0 : _isApprovedByDoctor;
  DocumentReference? Hospital() => _Hospital ;
  DocumentReference? HospitalID() => _HospitalID ;
  DocumentReference? Doctor() => _Doctor == null? null :  _Doctor;

  Map<String, dynamic>? _selectedTimeframes = {};
  Map<String, dynamic>? get selectedTimeFrames => _selectedTimeframes;


  void _initializeFields() {
    _isProfileCreated= snapshotData['isProfileCreated'] as bool?;
    _isApprovedByDoctor= snapshotData['is_approved_by_doctor'] as int?;
    _Hospital= snapshotData['hospital'] as DocumentReference?;
    _HospitalID= snapshotData['hospitalId'] as DocumentReference?;
    _Doctor= snapshotData['doctor'] as DocumentReference?;
    _isUpdateAvailable= snapshotData['is_update_available'] as bool?;
    _displayName = snapshotData['display_name'] as String?;
    _gender = snapshotData['gender'] as String?;
    _education = snapshotData['education'] as String?;
    _department= snapshotData['department'] as String?;

    _email = snapshotData['email'] as String?;
    _password = snapshotData['password'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _dateOfBirth = snapshotData['date_of_birth'] as DateTime?;
    _likedArticles = getDataList(snapshotData['liked_articles']);
    _stage = snapshotData['stage'] as String?;
    _isPostOperative = snapshotData['is_post_operative'] as bool?;
    _roles = getDataList(snapshotData['roles']);
    //_patients = getDataList(snapshotData['patients']);
    _dateOfSurgery = snapshotData['date_of_surgery'] as DateTime?;
    _careTeam = getDataList(snapshotData['care_team']);
    _program = snapshotData['program'] as DocumentReference?;
    _side = snapshotData['side'] as String?;
    _insurer = snapshotData['insurer'] as String?;
    _programStartDate = snapshotData['programStartDate'] as DateTime?;
    _programEndDate = snapshotData['programEndDate'] as DateTime?;
    _dischargeDate = snapshotData['discharge_date'] as DateTime?;
    _isHealthConnected = snapshotData['isHealthConnected'] as bool?;
    _priority = getDataList(snapshotData['priority']);
    _timeSetAside = snapshotData['time_set_aside'] as int?;
    _goal1 = snapshotData['goal1'] as String?;
    _goal2 = snapshotData['goal2'] as String?;
    _goal3 = snapshotData['goal3'] as String?;

    _modelNumber= snapshotData['modelNumber'] as String?;
    _romScore = castToType<double>(snapshotData['romScore']);
    _painScore = castToType<double>(snapshotData['painScore']);
    _engagementScore = castToType<double>(snapshotData['engagementScore']);
    _goal4 = snapshotData['goal4'] as String?;
    _goal5 = snapshotData['goal5'] as String?;
    _preOpMaxKneeFlexion =
        castToType<double>(snapshotData['preOpMaxKneeFlexion']);
    _postOpMaxKneeFlexion =
        castToType<double>(snapshotData['postOpMaxKneeFlexion']);
    _preOpMaxKneeExtension =
        castToType<double>(snapshotData['preOpMaxKneeExtension']);
    _postOpMaxKneeExtension =
        castToType<double>(snapshotData['postOpMaxKneeExtension']);

    _stepImprovementPercentage=
        castToType<double>(snapshotData['stepImprovementPercentage']);

    _timePreOpMaxKneeFlexion =
        snapshotData['time_preOpMaxKneeFlexion'] as DateTime?;
    _timePostOpMaxKneeFlexion =
        snapshotData['time_postOpMaxKneeFlexion'] as DateTime?;
    _timePreOpMaxKneeExtension =
        snapshotData['time_preOpMaxKneeExtension'] as DateTime?;
    _timePostOpMaxKneeExtension =
        snapshotData['time_postOpMaxKneeExtension'] as DateTime?;
    _selectedTimeframes = snapshotData['selectedTimeframes'] as Map<String, dynamic>?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? displayName,
  String? gender,
  String? education,
  String? lastName,
  DocumentReference? hospital,
  DocumentReference? doctor,
  int? isApprovedByDoctor,
  String? email,
  String? password,
  DateTime? createdTime,
  String? photoUrl,
  String? uid,
  String? phoneNumber,
  DateTime? dateOfBirth,
  String? stage,
  bool? isPostOperative,
  DateTime? dateOfSurgery,
  DocumentReference? program,
  String? side,
  String? insurer,
  DateTime? programStartDate,
  DateTime? programEndDate,
  DateTime? dischargeDate,
  bool? isHealthConnected,
  int? timeSetAside,
  String?  modelNumber,
  String? goal1,

  String? goal2,
  String? goal3,
  String? timeSetAsideSelectedOption,
  List<String>? currentPriority,
  Map<String, dynamic>? selectedTimeframes,
  double? romScore,
  double? painScore,
  double? engagementScore,
  String? goal4,
  String? goal5,
  double? preOpMaxKneeFlexion,
  double? postOpMaxKneeFlexion,
  double? preOpMaxKneeExtension,
  double? postOpMaxKneeExtension,
  DateTime? timePreOpMaxKneeFlexion,
  DateTime? timePostOpMaxKneeFlexion,
  DateTime? timePreOpMaxKneeExtension,
  DateTime? timePostOpMaxKneeExtension,
  bool? isProfileCreated,
  bool? isUpdateAvailable,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'display_name': displayName,

      'last_name': lastName,
      'gender': gender,
      'education':education,

      'email': email,
      'password': password,
      'created_time': createdTime,
      'photo_url': photoUrl,
      'uid': uid,
      'phone_number': phoneNumber,
      'date_of_birth': dateOfBirth,
      'stage': stage,

      'program': program,


      'programStartDate': programStartDate,
      'programEndDate': programEndDate,

      'timeSetAsideSelectedOption': timeSetAside,
      'modelNumber': modelNumber,

      'romScore': romScore,
      'painScore': painScore,
      'engagementScore': engagementScore,


      'isProfileCreated': isProfileCreated,
      'isUpdateAvailable': isUpdateAvailable,

    }.withoutNulls,
  );

  return firestoreData;
}
