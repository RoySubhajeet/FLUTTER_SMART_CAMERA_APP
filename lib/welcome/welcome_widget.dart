


import 'package:EdzeSmart/welcome/welcome_model.dart';
import 'package:go_router/go_router.dart';


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';

class WelcomePageWidget extends StatefulWidget {
  const WelcomePageWidget({super.key});

  static String routeName = 'LoginPage';
  static String routePath = '/loginPage';

  @override
  State<WelcomePageWidget> createState() => _WelcomePageWidgetState();
}

class _WelcomePageWidgetState extends State<WelcomePageWidget> {
  late WelcomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = new WelcomePageModel();
    _model.initState(context);
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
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
                  padding: EdgeInsetsDirectional.fromSTEB(0, 300, 0, 0),
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: AppTheme.of(context).secondBackground,
                      borderRadius: BorderRadius.circular(30),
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
                                Center(
                                  child: Text(
                                    'EDZE SMART',
                                    style: AppTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          color: AppTheme.of(context).secondary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                      fontSize:30.0,
                                        ),
                                  ),
                                ),
                                Center(
                                  child: Text(
                                    'Making intelligence Smarter',
                                    style: AppTheme.of(context)
                                        .bodyMedium
                                        .override(
                                      fontFamily: 'Poppins',
                                      color: Color(0xFF1F1F1F),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontSize:18.0,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0, 18, 0, 18),
                                  child: ButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed('Login');
                                    },
                                    icon: Icon(
                                      Icons.person,
                                      color: Color(0xFF4B39EF),
                                      size: 20,
                                    ),
                                    text: 'Sign in',
                                    options: ButtonOptions(
                                      width: 300,
                                      height: 50,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0, 0, 0, 0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 0, 0),
                                      color:
                                          AppTheme.of(context).tertiary,
                                      textStyle: GoogleFonts.getFont(
                                        'Open Sans',
                                        color:Colors.black,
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
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0, 0, 0, 18),
                                  child: ButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed('Register');
                                    },
                                    icon: Icon(
                                      Icons.account_box,
                                      color: Color(0xFF4B39EF),
                                      size: 20,
                                    ),
                                    text: 'Create Account',
                                    options: ButtonOptions(
                                      width: 300,
                                      height: 50,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0, 0, 0, 0),
                                      iconPadding:
                                      EdgeInsetsDirectional.fromSTEB(
                                          0, 0, 0, 0),
                                      color:
                                      AppTheme.of(context).secondary,
                                      textStyle: GoogleFonts.getFont(
                                        'Open Sans',
                                        color: Colors.black,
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
