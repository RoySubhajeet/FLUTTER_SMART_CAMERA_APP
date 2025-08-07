import 'package:EdzeSmart/backend/backend.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';

import '../auth/firebase_auth/auth_util.dart';
import '../backend/firebase_analytics/analytics.dart';
import '../backend/user_utils.dart';

import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';
import '../core/expanded_image_view.dart';
import '../core/nav/nav.dart';
import '../core/nav/serialization_util.dart';
import '../utils/utils.dart';

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';
import 'more_menu_model.dart';

class MoreMenuWidget extends StatefulWidget {
  const MoreMenuWidget({super.key});

  static String routeName = 'profile';
  static String routePath = '/profile';

  @override
  State<MoreMenuWidget> createState() => _MoreMenuWidgetState();
}

class _MoreMenuWidgetState extends State<MoreMenuWidget> {
  late MoreMenuModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  String _version = '0.0.0';
  @override
  void initState() {
    super.initState();
    _model = new MoreMenuModel();
    _model.initState(context);
    _model.switchValue1 = true;
    _model.switchValue2 = true;
    //_loadVersion();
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
        backgroundColor: AppTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 30, 20, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          width: MediaQuery.sizeOf(context).width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(5, 0, 0, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    if (currentUserPhoto != null &&
                                        currentUserPhoto != '')
                                      AuthUserStreamWidget(
                                        builder: (context) => InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'MORE_MENU_PAGE_Image_nox2okkm_ON_TAP');
                                            await Navigator.push(
                                              context,
                                              PageTransition(
                                                type: PageTransitionType.fade,
                                                child: ExpandedImageView(
                                                  image: CachedNetworkImage(
                                                    imageUrl: currentUserPhoto,
                                                    fit: BoxFit.contain,
                                                    placeholder: (context,
                                                            url) =>
                                                        SizedBox(
                                                            width: 50,
                                                            height: 50,
                                                            child:
                                                                CircularProgressIndicator()),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Icon(Icons.error),
                                                  ),
                                                  allowRotation: false,
                                                  tag: currentUserPhoto,
                                                  useHeroAnimation: true,
                                                ),
                                              ),
                                            );
                                          },
                                          child: Hero(
                                            tag: currentUserPhoto,
                                            transitionOnUserGestures: true,
                                            child: Container(
                                              padding: EdgeInsets.all(0.0),
                                              width: 80,
                                              height: 80,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      width:
                                                          4.0, // Set your desired border width
                                                      color: Colors.white),
                                                  color: Colors.transparent),
                                              // backgroundImage: ,
                                              child: ClipOval(
                                                child: CachedNetworkImage(
                                                  imageUrl: currentUserPhoto,
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                      SizedBox(
                                                          width: 50,
                                                          height: 50,
                                                          child:
                                                              CircularProgressIndicator()),
                                                  errorWidget:
                                                      (context, url, error) =>
                                                          Icon(Icons.error),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    if (currentUserPhoto == null ||
                                        currentUserPhoto == '')
                                      AuthUserStreamWidget(
                                        builder: (context) => ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(18),
                                          child: Container(
                                            width: 80,
                                            height: 80,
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
                                            child: SvgPicture.asset(
                                              'assets/icons/profile_icon.svg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
                                    Align(
                                      alignment: AlignmentDirectional(-1, 0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10, 0, 10, 0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 4),
                                              child: Text(
                                                currentUserDisplayName,
                                                style: AppTheme.of(context)
                                                    .bodySmall
                                                    .override(
                                                      fontFamily: 'Poppins',
                                                      color:
                                                          AppTheme.of(context)
                                                              .primaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 0, 8),
                                              child: Text(
                                                'EDZESMART',
                                                textAlign: TextAlign.start,
                                                style: AppTheme.of(context)
                                                    .bodySmall
                                                    .override(
                                                      fontFamily: 'Poppins',
                                                      color:
                                                          AppTheme.of(context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                ButtonWidget(
                                  onPressed: () {
                                    print('Button pressed ...');
                                  },
                                  text: 'Edit',
                                  options: ButtonOptions(
                                    width: 80,
                                    height: 30,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0, 0, 0, 0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0, 0, 0, 0),
                                    color: AppTheme.of(context).primary,
                                    textStyle: AppTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily: 'Poppins',
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                        ),
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Material(
                            color: Colors.transparent,
                            elevation: 0.5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Container(
                              width: MediaQuery.sizeOf(context).width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0, 10, 0, 10),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      'Age',
                                      style: AppTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: AppTheme.of(context).primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                    Text(
                                      '22 y',
                                      style: AppTheme.of(context)
                                          .bodySmall
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: AppTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 10, 20, 10),
                  child: Material(
                    color: Colors.transparent,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 5),
                              child: Text(
                                'Account',
                                style:
                                    AppTheme.of(context).titleMedium.override(
                                          fontFamily: 'Poppins',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          lineHeight: 1.5,
                                        ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.person_pin_circle_outlined,
                                  color: AppTheme.of(context).primary,
                                  size: 20,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          'Personal Data',
                                          style: AppTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily: 'Poppins',
                                                color: AppTheme.of(context)
                                                    .secondaryText,
                                                letterSpacing: 0.0,
                                                lineHeight: 1.5,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppTheme.of(context).secondaryText,
                                  size: 24,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 10, 20, 10),
                  child: Material(
                    color: Colors.transparent,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 5),
                              child: Text(
                                'Notifications',
                                style:
                                    AppTheme.of(context).titleMedium.override(
                                          fontFamily: 'Poppins',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          lineHeight: 1.5,
                                        ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.notifications_none,
                                  color: AppTheme.of(context).primary,
                                  size: 20,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          'Pop-up Notifications',
                                          style: AppTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily: 'Poppins',
                                                color: AppTheme.of(context)
                                                    .secondaryText,
                                                letterSpacing: 0.0,
                                                lineHeight: 1.5,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Switch(
                                  value: _model.switchValue1!,
                                  onChanged: (newValue) async {
                                    setState(
                                        () => _model.switchValue1 = newValue!);
                                  },
                                  activeColor: AppTheme.of(context).primary,
                                  inactiveTrackColor:
                                      AppTheme.of(context).accent1,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.mark_email_unread_outlined,
                                  color: AppTheme.of(context).primary,
                                  size: 20,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          'Email Notification',
                                          style: AppTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily: 'Poppins',
                                                color: AppTheme.of(context)
                                                    .secondaryText,
                                                letterSpacing: 0.0,
                                                lineHeight: 1.5,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Switch(
                                  value: _model.switchValue2!,
                                  onChanged: (newValue) async {
                                    setState(
                                        () => _model.switchValue2 = newValue!);
                                  },
                                  activeColor: AppTheme.of(context).primary,
                                  inactiveTrackColor:
                                      AppTheme.of(context).accent1,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 10, 20, 10),
                  child: Material(
                    color: Colors.transparent,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 5),
                              child: Text(
                                'Other',
                                style:
                                    AppTheme.of(context).titleMedium.override(
                                          fontFamily: 'Poppins',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          lineHeight: 1.5,
                                        ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                // context.pushNamed('chatWidget',
                                //     queryParameters: {
                                //       'initMessage': serializeParam(
                                //           "Hi i am EDZESMART assistant , how can i help you?",
                                //           ParamType.String),
                                //       'faq': serializeParam(
                                //           "None", ParamType.String)
                                //     }.withoutNulls);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.contact_support_outlined,
                                    color: AppTheme.of(context).primary,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            'Contact Us',
                                            style: AppTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  fontFamily: 'Poppins',
                                                  color: AppTheme.of(context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppTheme.of(context).secondaryText,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                context.pushNamed('PrivacyPolicy');
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.privacy_tip_outlined,
                                    color: AppTheme.of(context).primary,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            'Privacy Policy',
                                            style: AppTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  fontFamily: 'Poppins',
                                                  color: AppTheme.of(context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppTheme.of(context).secondaryText,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                context.pushNamed('TermsConditions');
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.settings_outlined,
                                    color: AppTheme.of(context).primary,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            'Terms and Conditions',
                                            style: AppTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  fontFamily: 'Poppins',
                                                  color: AppTheme.of(context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppTheme.of(context).secondaryText,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                print("onTap");
                                ExtendedGoRouter.of(context).prepareAuthEvent();
                                await authManager.signOut();
                                ExtendedGoRouter.of(context)
                                    .clearRedirectLocation();

                                context.goNamedAuth('Welcome', context.mounted);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.logout,
                                    color: AppTheme.of(context).primary,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            'Logout',
                                            style: AppTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  fontFamily: 'Poppins',
                                                  color: AppTheme.of(context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppTheme.of(context).secondaryText,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 20),
                  child: Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 30.0),
                      child: Text(
                        'Version $_version',
                        style: TextStyle(
                          fontSize: 11.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                if (!kIsWeb)
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 30.0),
                      child: TextButton(
                        onPressed: () {
                          showDeleteDialog(context);
                        },
                        child: Text(
                          'Delete Account',
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0)),
              actions: [
                TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: Text('Cancel')),
                TextButton(
                    onPressed: () async {
                      try {
                        // context.pop();
                        if (currentUserDocument != null &&
                            currentUserDocument?.uid != null) {
                          Utils().showLoadingDialog(context);
                          await AppStateNotifier.instance
                              .setVideoPlayingFlag(false);
                          logFirebaseEvent('MORE_MENU_PAGE_Button_ON_TAP');

                          ExtendedGoRouter.of(context).prepareAuthEvent();
                          String uid = currentUserDocument?.uid ?? '';
                          await UserUtils.deleteScheduledTasksForUser(
                              currentUserReference!);
                          await authManager.reauthenticateUser(
                              FirebaseAuth.instance.currentUser);
                          await authManager.deleteUser(context);
                          // await UserUtils.deleteUserRecord(
                          //     uid);

                          ExtendedGoRouter.of(context).clearRedirectLocation();
                          // if (!(currentUserDocument?.roles
                          //     ?.toList()
                          //     ?.contains('patient') ??
                          //     false))
                          //   context.goNamedAuth('Login', context.mounted);
                          // else
                          Utils().stopLoadingDialog(context);
                          // await authManager.signOut();
                          // await UserUtils.deleteUserRecord(
                          //     uid);
                          context.goNamedAuth('Welcome', context.mounted);
                        }
                      } catch (e) {
                        Utils().stopLoadingDialog(context);
                        Utils().showErrorSnackbar(
                            context,
                            'Error in deleting account. Please try again.',
                            null);
                      }
                    },
                    child: Text('Ok'))
              ],
              title: Text('Delete Account?'),
              actionsAlignment: MainAxisAlignment.end,
              content:
                  Text('Are you sure that you want to delete the account?'));
        });
  }

  Future<void> _loadVersion() async {
    // fetchTimestamp();
    try {
      if (!kIsWeb) {
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        setState(() {
          _version = packageInfo.version;
        });
      } else {
        setState(() {
          _version = '1.0.0';
        });
      }
    } catch (e) {
      print('Error fetching package info: $e');
    }
  }
}
