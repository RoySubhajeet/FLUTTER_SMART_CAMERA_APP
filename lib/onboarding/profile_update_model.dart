
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../backend/backend.dart';
import '../backend/schema/programs_record.dart';
import '../core/app_core_model.dart';
import '../core/form_field_controller.dart';


class ProfileUpdateModel extends AppCoreModel {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;


  FocusNode? textFieldFocusNodeEmailID;
  TextEditingController? textControllerEmailID;
  String? Function(BuildContext, String?)? textControllerEmailIDValidator;

  // State field(s) for DropDown widget.
  String? dropDownValue1;


  final Map<String, String> programMap = {};
  // State field(s) for DropDown widget.
  String? dropDownValue2,dropDownValueGender,dropDownValueEducation;
  FormFieldController<String>? dropDownValueController1;

  // State field(s) for CheckboxGroup widget.

  String selectedOption = '';

  // State field(s) for CheckboxListTile widget.
  bool? checkboxListTileValue1;
  // State field(s) for CheckboxListTile widget.
  bool? checkboxListTileValue2;
  // State field(s) for CheckboxListTile widget.
  bool? checkboxListTileValue3;

  PagingController<DocumentSnapshot?, ProgramsRecord>? programsController;
  Query? pagingQuery;
  List<StreamSubscription?> programsStreamSubscriptions = [];

  /// Initialization and disposal methods.

  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
  }

  void dispose() {
    //unfocusNode.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
    programsStreamSubscriptions.forEach((s) => s?.cancel());
    programsController?.dispose();
  }

  /// Action blocks are added here.
  ///
  ///



  /// Additional helper methods are added here.
}
