import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/lat_lng.dart';



class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();

  factory AppState() {
    return _instance;
  }

  AppState._internal();

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();


  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DateTime? _dailyTaskDate;

  DateTime? get dailyTaskDate => _dailyTaskDate;

  set dailyTaskDate(DateTime? _value) {
    _dailyTaskDate = _value;
    _value != null
        ? prefs.setInt('ff_dailyTaskDate', _value.millisecondsSinceEpoch)
        : prefs.remove('ff_dailyTaskDate');
  }

  List<String> _popupMenuProgramDetails = [
    'Edit',
    'Copy',
    'Duplicate',
    '--',
    'Delete'
  ];
  List<String> get popupMenuProgramDetails => _popupMenuProgramDetails;
  set popupMenuProgramDetails(List<String> _value) {
    _popupMenuProgramDetails = _value;
  }

  void addToPopupMenuProgramDetails(String _value) {
    _popupMenuProgramDetails.add(_value);
  }

  void removeFromPopupMenuProgramDetails(String _value) {
    _popupMenuProgramDetails.remove(_value);
  }

  void removeAtIndexFromPopupMenuProgramDetails(int _index) {
    _popupMenuProgramDetails.removeAt(_index);
  }

  void updatePopupMenuProgramDetailsAtIndex(
    int _index,
    String Function(String) updateFn,
  ) {
    _popupMenuProgramDetails[_index] =
        updateFn(_popupMenuProgramDetails[_index]);
  }

  String _popupMenuSelected = '';
  String get popupMenuSelected => _popupMenuSelected;
  set popupMenuSelected(String _value) {
    _popupMenuSelected = _value;
  }

  List<String> _optionsTaskEvents = [
    'Enrolment Date',
    'Start of Program',
    'Date of Surgery',
    'End of Program'
  ];
  List<String> get optionsTaskEvents => _optionsTaskEvents;
  set optionsTaskEvents(List<String> _value) {
    _optionsTaskEvents = _value;
  }

  void addToOptionsTaskEvents(String _value) {
    _optionsTaskEvents.add(_value);
  }

  void removeFromOptionsTaskEvents(String _value) {
    _optionsTaskEvents.remove(_value);
  }

  void removeAtIndexFromOptionsTaskEvents(int _index) {
    _optionsTaskEvents.removeAt(_index);
  }

  void updateOptionsTaskEventsAtIndex(
    int _index,
    String Function(String) updateFn,
  ) {
    _optionsTaskEvents[_index] = updateFn(_optionsTaskEvents[_index]);
  }

  int _pageNumber = 0;
  int get pageNumber => _pageNumber;
  set pageNumber(int _value) {
    _pageNumber = _value;
  }

  int _pageSize = 100;
  int get pageSize => _pageSize;
  set pageSize(int _value) {
    _pageSize = _value;
  }

  DateTime? _tmpDateTimestamp;
  DateTime? get tmpDateTimestamp => _tmpDateTimestamp;
  set tmpDateTimestamp(DateTime? _value) {
    _tmpDateTimestamp = _value;
  }

  String _tmpDateString = '';
  String get tmpDateString => _tmpDateString;
  set tmpDateString(String _value) {
    _tmpDateString = _value;
  }

  String _tmpDateOfBirth = '';
  String get tmpDateOfBirth => _tmpDateOfBirth;
  set tmpDateOfBirth(String _value) {
    _tmpDateOfBirth = _value;
  }

  String _tmpDateOfSurgery = '';
  String get tmpDateOfSurgery => _tmpDateOfSurgery;
  set tmpDateOfSurgery(String _value) {
    _tmpDateOfSurgery = _value;
  }

  bool _valueOfFalse = false;
  bool get valueOfFalse => _valueOfFalse;
  set valueOfFalse(bool _value) {
    _valueOfFalse = _value;
  }
  String _hospitalAdminRoleName = 'hospitaladmin';
  String get hospitalAdminRoleName => _hospitalAdminRoleName;
  String _adminRoleName = 'admin';
  String get adminRoleName => _adminRoleName;
  set adminRoleName(String _value) {
    _adminRoleName = _value;
  }

  String _surgeonRoleName = 'trainer';
  String get surgeonRoleName => _surgeonRoleName;
  set surgeonRoleName(String _value) {
    _surgeonRoleName = _value;
  }

  String _studentRoleName = 'student';
  String get studentRoleName => _studentRoleName;
  set studentRoleName(String _value) {
    _studentRoleName = _value;
  }

  String _physioRoleName = 'physio';
  String get physioRoleName => _physioRoleName;
  set physioRoleName(String _value) {
    _physioRoleName = _value;
  }

  String _nurseRoleName = 'nurse';
  String get nurseRoleName => _nurseRoleName;
  set nurseRoleName(String _value) {
    _nurseRoleName = _value;
  }

  List<String> _popupMenuTask = ['Edit', 'Copy', '--', 'Delete'];
  List<String> get popupMenuTask => _popupMenuTask;
  set popupMenuTask(List<String> _value) {
    _popupMenuTask = _value;
  }

  void addToPopupMenuTask(String _value) {
    _popupMenuTask.add(_value);
  }

  void removeFromPopupMenuTask(String _value) {
    _popupMenuTask.remove(_value);
  }

  void removeAtIndexFromPopupMenuTask(int _index) {
    _popupMenuTask.removeAt(_index);
  }

  void updatePopupMenuTaskAtIndex(
    int _index,
    String Function(String) updateFn,
  ) {
    _popupMenuTask[_index] = updateFn(_popupMenuTask[_index]);
  }

  DocumentReference? _copyPasteTask;
  DocumentReference? get copyPasteTask => _copyPasteTask;
  set copyPasteTask(DocumentReference? _value) {
    _copyPasteTask = _value;
  }

  DateTime? _displayedDate;
  DateTime? get displayedDate => _displayedDate ??= DateTime.now();
  set displayedDate(DateTime? _value) {
    _displayedDate = _value;
  }

  int _defaultProgramDuration = 90;
  int get defaultProgramDuration => _defaultProgramDuration;
  set defaultProgramDuration(int _value) {
    _defaultProgramDuration = _value;
  }

  bool _showExerciseTasks = true;
  bool get showExerciseTasks => _showExerciseTasks;
  set showExerciseTasks(bool _value) {
    _showExerciseTasks = _value;
    prefs.setBool('ff_showExerciseTasks', _value);
  }

  bool _showScoringTasks = true;
  bool get showScoringTasks => _showScoringTasks;
  set showScoringTasks(bool _value) {
    _showScoringTasks = _value;
    prefs.setBool('ff_showScoringTasks', _value);
  }

  bool _showReadingTasks = true;
  bool get showReadingTasks => _showReadingTasks;
  set showReadingTasks(bool _value) {
    _showReadingTasks = _value;
    prefs.setBool('ff_showReadingTasks', _value);
  }

  DocumentReference? _woundMassageArticleRef;
  DocumentReference? get woundMassageArticleRef => _woundMassageArticleRef;
  set woundMassageArticleRef(DocumentReference? _value) {
    _woundMassageArticleRef = _value;
    _value != null
        ? prefs.setString('ff_woundMassageArticleRef', _value.path)
        : prefs.remove('ff_woundMassageArticleRef');
  }

  DocumentReference? _woundIcingArticleRef;
  DocumentReference? get woundIcingArticleRef => _woundIcingArticleRef;
  set woundIcingArticleRef(DocumentReference? _value) {
    _woundIcingArticleRef = _value;
    _value != null
        ? prefs.setString('ff_woundIcingArticleRef', _value.path)
        : prefs.remove('ff_woundIcingArticleRef');
  }

  DocumentReference? _exerciseRef;
  DocumentReference? get exerciseRef => _exerciseRef;
  set exerciseRef(DocumentReference? exerciseRef){
    _exerciseRef = exerciseRef;
  }

  DocumentReference? _scheduledTaskRef;
  DocumentReference? get scheduledTaskRef => _scheduledTaskRef;
  set scheduledTaskRef(DocumentReference? scheduledTaskRef){
    _scheduledTaskRef = scheduledTaskRef;
  }

  bool _appLaunchedFromNotification = false;
  bool get appLaunchedFromNotification => _appLaunchedFromNotification;
  set appLaunchedFromNotification(bool val){
    _appLaunchedFromNotification = val;
  }

  // _weekTitles is store in global so that we can pass it in View Program screen from any part of the app
  List<String> _weekTitles = [];
  List<String> get weekTitles => _weekTitles;
  set weekTitles(List<String> val){
    _weekTitles = val;
  }
  int _allNotificationsRead = -1;
  int get allNotificationsRead => _allNotificationsRead;
  set notificationsRead(int value) {
    _allNotificationsRead = value;
  }
}

LatLng? _latLngFromString(String? val) {
  if (val == null) {
    return null;
  }
  final split = val.split(',');
  final lat = double.parse(split.first);
  final lng = double.parse(split.last);
  return LatLng(lat, lng);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}


}
