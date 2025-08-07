import 'dart:io';

import 'package:EdzeSmart/core/app_core_model.dart';
import 'package:EdzeSmart/core/app_core_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:go_router/go_router.dart';

import '../app_state.dart';
import '../auth/firebase_auth/auth_util.dart';
import '../backend/schema/users_record.dart';
import '../backend/user_utils.dart';
import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';
import '../utils/utils.dart';

import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'login_page_model.dart';
export 'login_page_model.dart';
import '/core/custom_functions.dart' as functions;
class LoginPageWidget extends StatefulWidget {
  const LoginPageWidget({super.key});

  static String routeName = 'LoginPage';
  static String routePath = '/loginPage';

  @override
  State<LoginPageWidget> createState() => _LoginPageWidgetState();
}

class _LoginPageWidgetState extends State<LoginPageWidget>
    with TickerProviderStateMixin {
  late LoginPageModel _model;
  bool _isSigningIn = false;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = new LoginPageModel();
    _model.initState(context);

    _model.emailAddressTextController ??= TextEditingController();
    _model.emailAddressFocusNode ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: AppTheme.of(context).secondaryBackground,
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/multiple_smart_connected_cameras.jpg',
                      width: double.infinity,
                      height: MediaQuery.sizeOf(context).height * 0.35,
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  flex: 6,
                  child: Container(
                    width: 100,
                    height: double.infinity,
                    decoration: BoxDecoration(),
                    alignment: AlignmentDirectional(0, -1),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(0, 120, 0, 32),
                            child: Container(
                              width: 200,
                              height: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              alignment: AlignmentDirectional(0, 0),
                            ),
                          ),
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(0),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 2,
                                    sigmaY: 2,
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.8,
                                    decoration: BoxDecoration(
                                      color: AppTheme.of(context)
                                          .secondBackground,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(0),
                                        bottomRight: Radius.circular(0),
                                        topLeft: Radius.circular(60),
                                        topRight: Radius.circular(60),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                  alignment: AlignmentDirectional(0, 0),
                                  child: Container(
                                    width: double.infinity,
                                    constraints: BoxConstraints(
                                      maxWidth: 570,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Align(
                                      alignment: AlignmentDirectional(0, 0),
                                      child: Padding(
                                        padding: EdgeInsets.all(32),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Welcome Back!',
                                              textAlign: TextAlign.center,
                                              style:
                                                  AppTheme.of(context)
                                                      .displaySmall
                                                      .override(
                                                        fontFamily: 'Poppins',
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts: false,
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 12, 0, 24),
                                              child: Text(
                                                'welcome back we missed you',
                                                textAlign: TextAlign.center,
                                                style:
                                                    AppTheme.of(context)
                                                        .labelLarge
                                                        .override(
                                                          color: AppTheme
                                                                  .of(context)
                                                              .secondary,
                                                          fontFamily: 'Poppins',
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts: false,
                                                        ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                width: double.infinity,
                                                child: TextFormField(
                                                  controller: _model
                                                      .emailAddressTextController,
                                                  focusNode: _model
                                                      .emailAddressFocusNode,
                                                  autofocus: true,
                                                  autofillHints: [
                                                    AutofillHints.email
                                                  ],
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelText: 'Email',
                                                    labelStyle: AppTheme
                                                            .of(context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts: false,
                                                          color: Colors.white,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFABA4AD),
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .primary,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .alternate,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .alternate,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    filled: true,
                                                    fillColor:
                                                        Color(0xFF544A56),
                                                  ),
                                                  style: AppTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        fontFamily: 'Poppins',
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts: false,
                                                      ),
                                                  keyboardType: TextInputType
                                                      .emailAddress,
                                                  validator: _model
                                                      .emailAddressTextControllerValidator
                                                      ?.asValidator(context),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                width: double.infinity,
                                                child: TextFormField(
                                                  controller: _model
                                                      .passwordTextController,
                                                  focusNode:
                                                      _model.passwordFocusNode,
                                                  autofocus: true,
                                                  autofillHints: [
                                                    AutofillHints.password
                                                  ],
                                                  obscureText: !_model
                                                      .passwordVisibility,
                                                  decoration: InputDecoration(
                                                    labelText: 'Password',
                                                    labelStyle: AppTheme
                                                            .of(context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts: false,
                                                          color: Colors.white,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0xFFABA4AD),
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .primary,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    filled: true,
                                                    fillColor:
                                                        Color(0xFF544A56),
                                                    suffixIcon: InkWell(
                                                      onTap: () => setState(
                                                        () => _model
                                                                .passwordVisibility =
                                                            !_model
                                                                .passwordVisibility,
                                                      ),
                                                      focusNode: FocusNode(
                                                          skipTraversal: true),
                                                      child: Icon(
                                                        _model.passwordVisibility
                                                            ? Icons
                                                                .visibility_outlined
                                                            : Icons
                                                                .visibility_off_outlined,
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24,
                                                      ),
                                                    ),
                                                  ),
                                                  style: AppTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        fontFamily: 'Poppins',
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts: false,
                                                      ),
                                                  validator: _model
                                                      .passwordTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                width: double.infinity,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Color(0xFF9C3FE4),
                                                      Color(0xFFC65647)
                                                    ],
                                                    stops: [0, 1],
                                                    begin: AlignmentDirectional(
                                                        -1, 0),
                                                    end: AlignmentDirectional(
                                                        1, 0),
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Stack(
                                                  children: [
                                                    ButtonWidget(
                                                      onPressed: () {
                                                        String? email = _model
                                                            .emailAddressTextController
                                                            ?.text;
                                                        String? password = _model
                                                            .passwordTextController
                                                            ?.text;
                                                        print(
                                                            'Email: ${email} ${password}');
                                                        if (email!.isEmpty ||
                                                            password!.isEmpty) {
                                                          Utils().showErrorSnackbar(
                                                              context,
                                                              'Email or Password is Invalid',
                                                              null);
                                                          return;
                                                        }
                                                        setState(() =>
                                                            _isSigningIn =
                                                                true);
                                                        _submitForm();
                                                        setState(() =>
                                                            _isSigningIn =
                                                                false);
                                                      },
                                                      text: 'Sign In',
                                                      options: ButtonOptions(
                                                        width: double.infinity,
                                                        height: double.infinity,
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0, 0, 0, 0),
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0, 0, 0, 0),
                                                        color:
                                                            AppTheme.of(
                                                                    context)
                                                                .tertiary,
                                                        textStyle:
                                                            AppTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  fontFamily:
                                                                      'Poppins',
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      false,
                                                                ),
                                                        elevation: 3,
                                                        borderSide: BorderSide(
                                                          color: Colors
                                                              .transparent,
                                                          width: 1,
                                                        ),
                                                      ),
                                                      showLoadingIndicator:
                                                          false,
                                                    ),
                                                    if (_isSigningIn)
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(9.0),
                                                        child: Center(
                                                          child: SizedBox(
                                                            width: 20.0,
                                                            height: 20.0,
                                                            child:
                                                                CircularProgressIndicator(
                                                              color: AppTheme
                                                                      .of(context)
                                                                  .secondBackground,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 12, 0, 12),
                                              child: RichText(
                                                textScaler:
                                                MediaQuery.of(context)
                                                    .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                      'Forgot password?  ',
                                                      style: TextStyle(),
                                                    ),
                                                    TextSpan(
                                                      text: 'Click here',
                                                      style: AppTheme
                                                          .of(context)
                                                          .bodyMedium
                                                          .override(
                                                        fontFamily:
                                                        'Poppins',
                                                        color: AppTheme
                                                            .of(context)
                                                            .secondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        useGoogleFonts:
                                                        false,
                                                      ),
                                                      mouseCursor:
                                                      SystemMouseCursors
                                                          .click,
                                                      recognizer:
                                                      TapGestureRecognizer()
                                                        ..onTap = () async {
                                                          context.pushNamed(
                                                              'ForgotPassword');
                                                        },
                                                    )
                                                  ],
                                                  style: AppTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .override(
                                                    fontFamily: 'Poppins',
                                                    letterSpacing: 0.0,
                                                    useGoogleFonts: false,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(16, 0, 16, 24),
                                              child: Text(
                                                'Or sign in with',
                                                textAlign: TextAlign.center,
                                                style:
                                                    AppTheme.of(context)
                                                        .labelLarge
                                                        .override(
                                                          color: AppTheme
                                                                  .of(context)
                                                              .primary,
                                                          fontFamily: 'Poppins',
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts: false,
                                                        ),
                                              ),
                                            ),
                                            Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0, 0, 0, 16),
                                                      child: Stack(
                                                        children: [
                                                          ButtonWidget(
                                                            onPressed: () {
                                                              print(
                                                                  'Google Login Button pressed ...');

                                                             // _handleGoogleSignIn();
                                                            },
                                                            text: '',
                                                            icon: FaIcon(
                                                              FontAwesomeIcons
                                                                  .google,
                                                              size: 20,
                                                              color: AppTheme
                                                                      .of(context)
                                                                  .primary,
                                                            ),
                                                            options:
                                                                ButtonOptions(
                                                              width: double
                                                                  .infinity,
                                                              height: 44,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          0,
                                                                          0,
                                                                          0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          0,
                                                                          0,
                                                                          0),
                                                              //color: Color(0xFF544A56),
                                                              textStyle:
                                                                  AppTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'Poppins',
                                                                        color: AppTheme.of(context)
                                                                            .primaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            false,
                                                                      ),
                                                              elevation: 0,
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0xFFABA4AD),
                                                                width: 2,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12),
                                                              hoverColor:
                                                                  AppTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                            ),
                                                          ),
                                                          if (_isSigningIn)
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(9.0),
                                                              child: Center(
                                                                child: SizedBox(
                                                                  width: 20.0,
                                                                  height: 20.0,
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color: AppTheme.of(
                                                                            context)
                                                                        .primary,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  /*Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 16),
                                                  child: ButtonWidget(
                                                    onPressed: () {
                                                      print(
                                                          'Button pressed ...');
                                                    },
                                                    text: '',
                                                    icon: FaIcon(
                                                      FontAwesomeIcons.envelope,
                                                      size: 22,
                                                      color: AppTheme.of(context).primary,
                                                    ),
                                                    options: FFButtonOptions(
                                                      width: double.infinity,
                                                      height: 44,
                                                      padding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(
                                                          0, 0, 0, 0),
                                                      iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(
                                                          0, 0, 0, 0),
                                                      //color: Color(0xFF544A56),
                                                      textStyle:
                                                      AppTheme.of(
                                                          context)
                                                          .titleSmall
                                                          .override(
                                                        fontFamily:
                                                        'Poppins',
                                                        color: AppTheme.of(
                                                            context)
                                                            .primaryText,
                                                        letterSpacing:
                                                        0.0,
                                                        useGoogleFonts:
                                                        false,
                                                      ),
                                                      elevation: 0,
                                                      borderSide: BorderSide(
                                                        color:
                                                        Color(0xFFABA4AD),
                                                        width: 2,
                                                      ),
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          12),
                                                      hoverColor:
                                                      Color(0xFFABA4AD),
                                                    ),
                                                  ),
                                                ),
                                              ),*/
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0, 0, 0, 16),
                                                      child: ButtonWidget(
                                                        onPressed: () {
                                                          print(
                                                              'Phone Button pressed ...');
                                                          // context.pushNamed(
                                                          //     'PhoneLogin');
                                                        },
                                                        text: '',
                                                        icon: FaIcon(
                                                          FontAwesomeIcons
                                                              .phone,
                                                          size: 22,
                                                          color: AppTheme
                                                                  .of(context)
                                                              .primary,
                                                        ),
                                                        options:
                                                            ButtonOptions(
                                                          width:
                                                              double.infinity,
                                                          height: 44,
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(0,
                                                                      0, 0, 0),
                                                          iconPadding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(0,
                                                                      0, 0, 0),
                                                          //color: Color(0xFF544A56),
                                                          textStyle:
                                                              AppTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    fontFamily:
                                                                        'Poppins',
                                                                    color: AppTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        false,
                                                                  ),
                                                          elevation: 0,
                                                          borderSide:
                                                              BorderSide(
                                                            color: Color(
                                                                0xFFABA4AD),
                                                            width: 2,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          hoverColor:
                                                              Color(0xFFABA4AD),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ]
                                                //.divide(SizedBox(width: 20))
                                                //.around(SizedBox(width: 20)),
                                                ),

                                            // You will have to add an action on this rich text to go to your login page.
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 12, 0, 12),
                                              child: RichText(
                                                textScaler:
                                                    MediaQuery.of(context)
                                                        .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          'Already have an account?  ',
                                                      style: TextStyle(),
                                                    ),
                                                    TextSpan(
                                                      text: 'Sign Up here',
                                                      style: AppTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily:
                                                                'Poppins',
                                                            color: AppTheme
                                                                    .of(context)
                                                                .secondary,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            useGoogleFonts:
                                                                false,
                                                          ),
                                                      mouseCursor:
                                                          SystemMouseCursors
                                                              .click,
                                                      recognizer:
                                                          TapGestureRecognizer()
                                                            ..onTap = () async {
                                                              context.pushNamed(
                                                                  'Register');
                                                            },
                                                    )
                                                  ],
                                                  style: AppTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Poppins',
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts: false,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ) //.animateOnPageLoad(animationsMap[
                                  //'containerOnPageLoadAnimation']!),
                                  ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateUserDeviceInfo() async {
    if (currentUserDocument?.modelNumber.isEmpty ?? true) {
      final model = await _getDeviceInfo();
      await UsersRecord.collection.doc(currentUserUid).update({
        'modelNumber': model,
      });
    }
  }

  Future<String> _getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        return (await deviceInfo.androidInfo).model;
      } else if (Platform.isIOS) {
        return (await deviceInfo.iosInfo).model ?? 'Unknown iOS Device';
      }
    } catch (e) {
      print('Error getting device info: $e');
    }
    return 'Unknown Device';
  }
  Future<bool?> getIsProfileCreated(String uid) async {
    try {
      DocumentSnapshot<Map<String, dynamic>> docSnapshot =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (docSnapshot.exists) {
        // Safely access the boolean field
        return docSnapshot.data()?['isProfileCreated'] as bool?;
      } else {
        print("User document does not exist.");
        return null;
      }
    } catch (e) {
      print("Error fetching user profile: $e");
      return null;
    }
  }
  Future<void> _handleUserProfile(var user) async {
    print("isProfileCreated() =${currentUserDocument?.isProfileCreated()}");
    bool? isCreated = await getIsProfileCreated(currentUserUid);
    if (isCreated == true) {
      print("Profile is created.");
    } else {
      print("Profile not created yet or user does not exist.");
    }
    if (!(currentUserDocument?.isProfileCreated() ?? false)) {
      await _initializeUserProfile(user);
      context.pushNamed('Onboarding');
    } else {
      await _checkForProgramUpdates();
      context.goNamedAuth('Home', context.mounted);
    }
  }

  Future<void> _checkForProgramUpdates() async {
    if (currentUserDocument?.isUpdateAvailable() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Creating your new program...')),
      );

      await UserUtils.deleteScheduledTasksForUser(currentUserReference!);
      await UserUtils.createScheduledTasksForUser(currentUserReference!);

      await UsersRecord.collection.doc(currentUserUid).update({
        'isUpdateAvailable': false,
      });

      ScaffoldMessenger.of(context).hideCurrentSnackBar();
    }
  }

  Future<void> _initializeUserProfile(var user) async {
    final programEndDate = functions.addDaysToDate(
      getCurrentTimestamp,
      AppState().defaultProgramDuration,
    );

    await UsersRecord.collection.doc(user.uid).update({
      'programStartDate': getCurrentTimestamp,
      'programEndDate': programEndDate,
      'isProfileCreated': false,
      'isUpdateAvailable': false,
      'roles': [AppState().studentRoleName],
    });
  }

  Future<void> _submitForm() async {
    //if (!_formKey.currentState!.validate()) return;

    print('EMAIL_LOGIN');
    print("isProfileCreated() =${currentUserDocument?.isProfileCreated()}");
    ExtendedGoRouter.of(context).prepareAuthEvent();

    final user = await authManager.signInWithEmail(
      context,
      _model.emailAddressTextController.text,
      _model.passwordTextController.text,
    );

    if (user == null) {
      print('EMAIL_LOGIN XX');
      return;}

    if (!user.emailVerified) {
      await Utils().showEmailVerificationDialog(
          context,
          user,
          'Check your spam/trash folder for confirmation mail',
          'Check your spam or trash folder in your mail if the confirmation mail is not received in inbox folder.',
          'assets/images/check_mail.svg',
          true,
          false);
      return;
    }
    print('EMAIL_LOGIN 2');
    await _updateUserDeviceInfo();
    print('EMAIL_LOGIN 3');
    await _handleUserProfile(user);
  }

  Future<void> _handleGoogleSignIn() async {
    logFirebaseEvent('GOOGLE_SIGN_IN');
    ExtendedGoRouter.of(context).prepareAuthEvent();
    setState(() => _isSigningIn = true);

    try {
      final user = await authManager.signInWithGoogle(context);
      if (user == null) return;

      await _updateUserDeviceInfo();
      await _handleUserProfile(user);
    } catch (e) {
      print(e);
    } finally {
      setState(() => _isSigningIn = false);
    }
  }
}
