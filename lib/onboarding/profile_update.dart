import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import '../auth/firebase_auth/auth_util.dart';
import '../backend/schema/users_record.dart';
import '../core/app_core_drop_down.dart';
import '../core/app_core_model.dart';
import '../core/app_core_util.dart';
import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';
import '../core/form_field_controller.dart';
import '../utils/utils.dart';

import 'profile_update_model.dart';

export 'profile_update_model.dart';

class ProfileUpdateWidget extends StatefulWidget {
  const ProfileUpdateWidget({Key? key}) : super(key: key);

  @override
  _ProfileUpdateWidgetState createState() => _ProfileUpdateWidgetState();
}

class _ProfileUpdateWidgetState extends State<ProfileUpdateWidget> {
  late ProfileUpdateModel _model;
  File? _image;
  String? _imageUrl;
  String? _emailID;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  FormFieldController<String> _dropDownValueControllerEducation =
      FormFieldController<String>(null);
  FormFieldController<String> _dropDownValueControllerGender =
      FormFieldController<String>(null);
  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileUpdateModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    _model.textControllerEmailID ??= TextEditingController();
    _model.textFieldFocusNodeEmailID ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchEmailAndUpdateController();
    });
    // _dropDownValueControllerEducation = FormFieldController<String>(null);
    // _dropDownValueControllerGender = FormFieldController<String>(null);
  }

  Future<void> _fetchEmailAndUpdateController() async {
    try {
      // Fetch the email ID
      String? email = await _fetchEmail(currentUserUid!);

      // Update the controller's text if the email is not null
      if (email != null && email.isNotEmpty) {
        setState(() {
          _model.textControllerEmailID?.text = email;
        });
      }
    } catch (e) {
      // Handle error
      print('Error fetching email: $e');
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<String?> _fetchEmail(String uid) async {
    try {
      // Fetch the user document from Firestore
      final userDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      // Check if the document exists and contains the 'email' field
      if (userDoc.exists && userDoc.data() != null) {
        // Get the email field
        return userDoc.data()!['email'] as String?;
      }
    } catch (e) {
      print('Error fetching user email: $e');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (isiOS) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarBrightness: Theme.of(context).brightness,
          systemStatusBarContrastEnforced: true,
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        // Handle back button press here
        await authManager.signOut();
        ExtendedGoRouter.of(context).clearRedirectLocation();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        context.goNamedAuth('Welcome', context.mounted);
        // Return true to allow the app to be closed or false to prevent it
        return true;
      },
      child: GestureDetector(
        onTap: () => _model.unfocusNode.canRequestFocus
            ? FocusScope.of(context).requestFocus(_model.unfocusNode)
            : FocusScope.of(context).unfocus(),
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: AppTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: AppTheme.of(context).primary,
            // automaticallyImplyLeading: true,
            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.arrow_back),
              color: AppTheme.of(context).secondary,
            ),
            title: Text(
              'Create Profile',
              style: AppTheme.of(context).displaySmall.override(
                    fontFamily: 'Outfit',
                    fontSize: 20.0,
                    color: Colors.white,
                  ),
            ),
            actions: [],
            centerTitle: true,
            elevation: 4,
          ),
          body: SafeArea(
            top: true,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.of(context).secondaryBackground,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0, -1),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(0, 30, 0, 0),
                            child: Center(
                              child: Text(
                                'Let’s complete your profile',
                                style: AppTheme.of(context)
                                    .titleLarge
                                    .override(
                                      fontFamily: 'Poppins',
                                      fontSize: 20,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      lineHeight: 1.5,
                                      color: AppTheme.of(context)
                                          .secondary,
                                    ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                            child: Center(
                              child: Text(
                                'It will help us to know more about you!',
                                style: AppTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'Poppins',
                                      color:
                                          AppTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(8, 4, 8, 0),
                            child: GestureDetector(
                              onTap: () {
                                _getImageFromGallery();
                              },
                              child: SizedBox(
                                height: 200,
                                child: Stack(
                                  children: [
                                    Center(
                                      child: Container(
                                        width: 120,
                                        height: 120,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors
                                                .transparent, // Set your desired border color
                                            width:
                                                2.0, // Set your desired border width
                                          ),
                                          color: AppTheme.of(context)
                                              .secondary,
                                        ),
                                        child: _image != null
                                            ? Image.file(
                                                _image!,
                                                fit: BoxFit.contain,
                                              )
                                            : SvgPicture.asset(
                                                'assets/icons/profile_icon.svg',
                                                fit: BoxFit.contain,
                                                // height: 0,
                                                // width: 0,
                                                // color: Colors.black,
                                              ),
                                      ),
                                    ),
                                    Positioned(
                                        left: 160,
                                        top: 155,
                                        child: CircleAvatar(
                                          backgroundColor: Colors.black,
                                          radius: 15.0,
                                          child: SvgPicture.asset(
                                            'assets/icons/upload.svg',
                                            // color: Colors.white,
                                          ),
                                        ))
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(8, 0, 8, 0),
                            child: TextFormField(
                              controller: _model.textController1,
                              focusNode: _model.textFieldFocusNode1,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'))
                              ],
                              autofocus: true,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'First Name',
                                hintStyle: AppTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Poppins',
                                      color:
                                          AppTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppTheme.of(context)
                                        .secondaryBackground,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        AppTheme.of(context).secondary,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                filled: true,
                                fillColor: AppTheme.of(context).accent4,
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: AppTheme.of(context).secondary,
                                  size: 18,
                                ),
                              ),
                              style: AppTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: AppTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                  ),
                              validator: _model.textController1Validator
                                  .asValidator(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
                            child: TextFormField(
                              controller: _model.textController2,
                              focusNode: _model.textFieldFocusNode2,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'))
                              ],
                              autofocus: true,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'Last Name',
                                hintStyle: AppTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Poppins',
                                      color:
                                          AppTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppTheme.of(context)
                                        .secondaryBackground,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        AppTheme.of(context).secondary,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                filled: true,
                                fillColor: AppTheme.of(context).accent4,
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: AppTheme.of(context).secondary,
                                  size: 18,
                                ),
                              ),
                              style: AppTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: AppTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                  ),
                              validator: _model.textController2Validator
                                  .asValidator(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
                            child: TextFormField(
                              controller: _model.textControllerEmailID,
                              focusNode: _model.textFieldFocusNodeEmailID,
                              autofocus: false,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'Email',
                                hintStyle: AppTheme.of(context)
                                    .bodySmall
                                    .override(
                                      fontFamily: 'Poppins',
                                      color:
                                          AppTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppTheme.of(context)
                                        .secondaryBackground,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        AppTheme.of(context).secondary,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                filled: true,
                                fillColor: AppTheme.of(context).accent4,
                                prefixIcon: Icon(
                                  Icons.email,
                                  color: AppTheme.of(context).secondary,
                                  size: 18,
                                ),
                              ),
                              style: AppTheme.of(context).bodyMedium,
                              validator: _model.textControllerEmailIDValidator
                                  ?.asValidator(context),
                            ),
                          ),

                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppTheme.of(context).accent4,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10, 0, 0, 0),
                                    child: Icon(
                                      Icons.person,
                                      color: AppTheme.of(context)
                                          .secondary,
                                      size: 18,
                                    ),
                                  ),
                                  Expanded(
                                    child: AppCoreDropDown<String>(
                                      controller:
                                          _dropDownValueControllerGender,
                                      options: [
                                        'Male',
                                        'Female',
                                        'Other',
                                        'Rather not say'
                                      ],
                                      onChanged: (val) {
                                        print("Gender updated: $val");
                                        setState(() =>
                                            _model.dropDownValueGender = val);
                                      },
                                      width: 180,
                                      height: 50,
                                      textStyle: AppTheme.of(context)
                                          .labelMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: AppTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                          ),
                                      hintText: 'Your Gender',
                                      fillColor:
                                          AppTheme.of(context).accent4,
                                      elevation: 2,
                                      borderColor: Colors.transparent,
                                      borderWidth: 0,
                                      borderRadius: 10,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          12, 4, 12, 4),
                                      hidesUnderline: true,
                                      isSearchable: false,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(8, 30, 8, 0),
                            child: RichText(
                              text: TextSpan(
                                text:
                                    "The EDZE SMART provides complete information about how we process your personal data.Read our ",
                                style: AppTheme.of(context)
                                    .bodySmall
                                    .copyWith(
                                      color:
                                          AppTheme.of(context).primary,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins',
                                    ),
                                children: [
                                  TextSpan(
                                    text: "Privacy Notice.",
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: AppTheme.of(context)
                                          .secondary,
                                      fontSize:
                                          16.0, // Set your desired color for "Privacy Notice"
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to YourPrivacyNoticeWidget when "Privacy Notice" is tapped
                                        context.pushNamed('PrivacyPolicy');
                                      },
                                  ),
                                  TextSpan(
                                    text: " and  ",
                                    style: AppTheme.of(context)
                                        .bodySmall
                                        .copyWith(
                                          color: Theme.of(context).brightness ==
                                                  Brightness.light
                                              ? AppTheme.of(context)
                                                  .quaternary
                                              : Colors.white,
                                          fontSize: 16.0,
                                        ),
                                  ),
                                  TextSpan(
                                    text: "Terms and Conditions.",
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: AppTheme.of(context)
                                          .secondary,
                                      fontSize:
                                          16.0, // Set your desired color for "Privacy Notice"
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to YourPrivacyNoticeWidget when "Privacy Notice" is tapped
                                        context.pushNamed('TermsConditions');
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(0, 24, 8, 0),
                            child: Theme(
                              data: ThemeData(
                                checkboxTheme: CheckboxThemeData(
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                unselectedWidgetColor:
                                    AppTheme.of(context).secondaryText,
                              ),
                              child: CheckboxListTile(
                                value: _model.checkboxListTileValue1 ??= true,
                                onChanged: (newValue) async {
                                  setState(() => _model.checkboxListTileValue1 =
                                      newValue!);
                                },
                                subtitle: Text(
                                  'I consent to sharing of my personal data with my health care provider to receive better follow up for my therapy.',
                                  style: AppTheme.of(context)
                                      .labelMedium
                                      .copyWith(fontSize: 12.0),
                                ),
                                tileColor: AppTheme.of(context)
                                    .secondaryBackground,
                                activeColor:
                                    AppTheme.of(context).secondary,
                                checkColor: AppTheme.of(context).info,
                                dense: false,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(0, 5, 8, 0),
                            child: Theme(
                              data: ThemeData(
                                checkboxTheme: CheckboxThemeData(
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                unselectedWidgetColor:
                                    AppTheme.of(context).secondaryText,
                              ),
                              child: CheckboxListTile(
                                value: _model.checkboxListTileValue2 ??= true,
                                onChanged: (newValue) async {
                                  setState(() => _model.checkboxListTileValue2 =
                                      newValue!);
                                },
                                /*title: Text(
                                  '',
                                  style: AppTheme.of(context).titleLarge,
                                ),*/
                                subtitle: Text(
                                  'I consent to receive email and messages from Winix Technologies Pvt Ltd about other Winix products and services.',
                                  style:
                                      AppTheme.of(context).labelMedium,
                                ),
                                tileColor: AppTheme.of(context)
                                    .secondaryBackground,
                                activeColor:
                                    AppTheme.of(context).secondary,
                                checkColor: AppTheme.of(context).info,
                                dense: false,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(0, 5, 8, 0),
                            child: Theme(
                              data: ThemeData(
                                checkboxTheme: CheckboxThemeData(
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                unselectedWidgetColor:
                                    AppTheme.of(context).secondaryText,
                              ),
                              child: CheckboxListTile(
                                value: _model.checkboxListTileValue3 ??= true,
                                onChanged: (newValue) async {
                                  setState(() => _model.checkboxListTileValue3 =
                                      newValue!);
                                },
                                subtitle: Text(
                                  'I acknowledge that i have read and accepted the Winix Technologies Terms of use and Program Conditions.',
                                  style:
                                      AppTheme.of(context).labelMedium,
                                ),
                                tileColor: AppTheme.of(context)
                                    .secondaryBackground,
                                activeColor:
                                    AppTheme.of(context).secondary,
                                checkColor: AppTheme.of(context).info,
                                dense: false,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.fromLTRB(
                                10.0, 50.0, 10.0, 20.0),
                            // width: MediaQuery.of(context).size.width,
                            child: Align(
                              alignment: AlignmentDirectional(0, 1),
                              child: ButtonWidget(
                                onPressed: () async {
                                  if (
                                      _model.textController1.text.trim() ==
                                          '' ||
                                      _model.textControllerEmailID.text
                                              .trim() ==
                                          '' ||
                                      (_model.dropDownValueGender == null ||
                                          _model.dropDownValueGender?.trim() ==
                                              '')
                                          ) {
                                    Utils().showErrorSnackbar(context,
                                        'Please fill all the Fields', null);

                                    return;
                                  } else if (_model.checkboxListTileValue1 ==
                                          false ||
                                      _model.checkboxListTileValue2 == false ||
                                      _model.checkboxListTileValue3 == false) {
                                    Utils().showErrorSnackbar(
                                        context,
                                        'Please provide consent to all terms and conditions',
                                        null);
                                  } else if (validateEmail() == false) {
                                    Utils().showErrorSnackbar(context,
                                        'Please Enter a valid Email ID', null);
                                  } else {

                                    print(
                                        "displayName: ${_model.textController1.text.trim() + " " + _model.textController2.text.trim()}");
                                    print(
                                        "lastName:${_model.textController2.text.trim()}");

                                    print("_imageUrl: $_imageUrl");
                                    print(
                                        "email:${_model.textControllerEmailID.text.trim()}");
                                    print(
                                        "gender : ${_model.dropDownValueGender?.trim()}");

                                    if (_imageUrl != null) {
                                      final usersCreateData = {
                                        ...createUsersRecordData(
                                          displayName: _model
                                                  .textController1.text
                                                  .trim() +
                                              " " +
                                              _model.textController2.text
                                                  .trim(),
                                          lastName: _model.textController2.text
                                              .trim(),

                                          photoUrl: _imageUrl,
                                          email: _model
                                              .textControllerEmailID.text
                                              .trim(),

                                          isProfileCreated: true,
                                        ),
                                      };
                                      await UsersRecord.collection
                                          .doc(currentUserUid)
                                          .update(usersCreateData);
                                      ExtendedGoRouter.of(context)
                                          .clearRedirectLocation();
                                    }
                                    else
                                      {
                                        final usersCreateData = {
                                          ...createUsersRecordData(
                                            displayName: _model
                                                .textController1.text
                                                .trim() +
                                                " " +
                                                _model.textController2.text
                                                    .trim(),
                                            lastName: _model.textController2.text
                                                .trim(),

                                            //photoUrl: _imageUrl,
                                            email: _model
                                                .textControllerEmailID.text
                                                .trim(),

                                            isProfileCreated: true,
                                          ),
                                        };
                                        await UsersRecord.collection
                                            .doc(currentUserUid)
                                            .update(usersCreateData);
                                        ExtendedGoRouter.of(context)
                                            .clearRedirectLocation();
                                      }
                                    context.pushNamed('Home');
                                  }
                                },
                                text: 'Save',
                                options: ButtonOptions(
                                  height: 40,
                                  width: MediaQuery.of(context).size.width,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24, 0, 24, 0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0, 0, 0, 0),
                                  color: AppTheme.of(context).secondary,
                                  textStyle: AppTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Readex Pro',
                                        color: Colors.black,
                                      ),
                                  elevation: 3,
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? findUidForTitle(Map<String, String> map, String titleToFind) {
    // Iterate through the map to find the matching title and return the corresponding UID
    for (MapEntry<String, String> entry in map.entries) {
      if (entry.value == titleToFind) {
        return entry.key;
      }
    }
    return null; // Title not found
  }
  /*Future<void> _getImageFromGallery() async {
    final pickedFile = await ImagePicker().getImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }*/

  Future<void> _getImageFromGallery() async {
    final pickedFile =
        await ImagePicker().getImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Read the image file
      final File imageFile = File(pickedFile.path);
      final img.Image? originalImage =
          img.decodeImage(imageFile.readAsBytesSync());

      if (originalImage != null) {
        // Resize the image to 320x320
        final img.Image resizedImage =
            img.copyResize(originalImage, width: 320, height: 320);

        // Save the resized image to a temporary file
        final File resizedFile =
            File(pickedFile.path.replaceAll('.jpg', '_resized.jpg'))
              ..writeAsBytesSync(img.encodeJpg(resizedImage));

        setState(() {
          _image = resizedFile;
        });

        // Upload the resized image to Firebase Storage
        await _uploadImageToFirebase();
      }
    }
  }

  bool validateEmail() {
    // Check if the text controller or its text is null or empty
    if (_model.textControllerEmailID == null ||
        _model.textControllerEmailID.text.isEmpty) {
      return false;
    }

    // Retrieve the text value from the controller
    final value = _model.textControllerEmailID.text;

    // Regular expression for basic email validation
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');

    // Check if the email matches the regular expression
    if (!emailRegex.hasMatch(value.trim())) {
      return false;
    }

    // Return true if all checks pass
    return true;
  }

  Future<void> _uploadImageToFirebase() async {
    if (_image == null) {
      return;
    }

    try {
      final Reference storageReference = FirebaseStorage.instance
          .ref()
          .child('profile_images/${DateTime.now().millisecondsSinceEpoch}.jpg');

      await storageReference.putFile(_image!);

      // Get download URL
      final String downloadURL = await storageReference.getDownloadURL();

      setState(() {
        _imageUrl = downloadURL;
      });

      // Now you can use _imageUrl as needed, e.g., save it to Firestore
    } catch (error) {
      print('Error uploading image to Firebase Storage: $error');
    }
  }
}
