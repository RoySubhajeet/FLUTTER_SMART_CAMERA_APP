

import 'package:go_router/go_router.dart';


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';
import 'onboarding_model.dart';

class OnboardingWidget extends StatefulWidget {
  const OnboardingWidget({super.key});

  static String routeName = 'LoginPage';
  static String routePath = '/loginPage';

  @override
  State<OnboardingWidget> createState() => _OnboardingWidgetState();
}

class _OnboardingWidgetState extends State<OnboardingWidget> {
  late onBoardingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = new onBoardingModel();
    _model.initState(context);
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  List<String> _options = [
    'Student',
    'Trainer',
  ];
  void _onChipTapped(String option) {
    setState(() {
      if (_model.checkboxGroupValues == null) {
        _model.checkboxGroupValues = [];
        _model.checkboxGroupValues!.add(option);
      } else {
        if (_model.checkboxGroupValues!.contains(option)) {
          _model.checkboxGroupValues!.remove(option);
        } else {
          if (_model.checkboxGroupValues!.length < 3) {
            // Limit selection to 3
            _model.checkboxGroupValues!.add(option);
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      body: Stack(
        children: [
          Align(
            alignment: AlignmentDirectional(0, -1),
            child: Image.asset(
              'assets/images/multiple_smart_connected_cameras.jpg',
              width: double.infinity,
              height: 450,
              fit: BoxFit.cover,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                flex: 3,
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 380, 0, 0),
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: AppTheme.of(context).secondBackground,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 25, 0, 0),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 12),
                              child: Image.asset(
                                'assets/icons/Edze_nobackground.png',
                                width: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Text(
                                      'Welcome to EDZE SMART',
                                      style: AppTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: AppTheme.of(context)
                                                .secondary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20.0,
                                          ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Text(
                                      'Congratulations, you\'ve made a really good choice for .Lets make things smart',
                                      style: AppTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: AppTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14.0,
                                          ),
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0, 18, 0, 18),
                                  child: ButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed('ProfileUpdate');
                                    },
                                    icon: Icon(
                                      Icons.start,
                                      color: AppTheme.of(context)
                                          .secondary,
                                      size: 20,
                                    ),
                                    text: 'Continue',
                                    options: ButtonOptions(
                                      width: 300,
                                      height: 50,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0, 0, 0, 0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 0, 0),
                                      color:
                                          AppTheme.of(context).primary,
                                      textStyle: GoogleFonts.getFont(
                                        'Open Sans',
                                        color: AppTheme.of(context)
                                            .secondary,
                                        fontSize: 16,
                                      ),
                                      elevation: 2,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 0,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                  ),
                                ),

                              ],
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
        ],
      ),
    );
  }
}

