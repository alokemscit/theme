import 'package:erp/const/theme/colors.dart';
import 'package:erp/const/theme/theme.dart';
import 'package:erp/const/widget/sizebox_extention.dart';
import 'package:erp/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'const/widget/custom_split_view.dart';

class body2 extends StatefulWidget {
  const body2({super.key});
  @override
  State<body2> createState() => _body2State();
}

class _body2State extends State<body2> {
  bool b = true;
  final GlobalKey<ScaffoldState> sKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: sKey,
      drawer: Drawer(
        width: 220,
        child: _deawer(context, _updateLeftPanel, b, sKey),
      ),
      body: _body2(context, _updateLeftPanel, b, sKey),
    );
  }

  void _updateLeftPanel(bool value) {
    setState(() {
      b = value;
    });
  }
}

_body2(BuildContext context, Function(bool b) fun, bool k,
    GlobalKey<ScaffoldState> sKey) {
  var w = MediaQuery.of(context).size.width;
  var w2 = 1000;
  var color = AppThemeColors.secondary(context);
  // print(k);
  return Column(
    children: [
      Expanded(
        child: SplitView(
          axis: Axis.horizontal,
          initialFraction: w < w2 ? 0 : 0,
          minFirstPanelSize: w < w2 ? 0 : 220,
          maxFirstPanelSize: w < w2 ? 0 : 400,
          dividerThickness: w < w2 ? 0 : 2,
          isShowLeftPanel: k,
          dividerColor: Colors.transparent,
          first: _deawer(context, fun, k, sKey),
          second: Stack(
            children: [
              10.h,
              Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(child: HospitalFormUI()))
                ],
              ),
              k && !(w < w2)
                  ? SizedBox.shrink()
                  : Positioned(
                      top: 0,
                      left: 0,
                      child: InkWell(
                          onTap: () {
                            if (w < w2) {
                              //print('small');
                              if (sKey.currentState != null &&
                                  !sKey.currentState!.isDrawerOpen) {
                                 sKey.currentState!.openDrawer();
                              }
                              return;
                            }

                            fun(true);
                          },
                          child: Icon(
                            Icons.menu_sharp,
                          )))
            ],
          ),
        ),
      ),
    ],
  );
}

_deawer(BuildContext context, Function(bool b) fun, bool k,
    GlobalKey<ScaffoldState> sKey) {
  final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
  final currentKey = Provider.of<ThemeProvider>(context).themeKey;
  return Container(
      decoration: BoxDecoration(
          color: AppThemeColors.scaffoldBackground(context).withOpacity(0.9),
          borderRadius: BorderRadius.only(topRight: Radius.circular(8)),
          boxShadow: [
            BoxShadow(
                color: AppThemeColors.secondary(context).withOpacity(0.99),
                spreadRadius: 0,
                blurRadius: 2)
          ]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                  onTap: () {
                
                              if (sKey.currentState != null &&
                                  sKey.currentState!.isDrawerOpen) {
                                 sKey.currentState!.closeDrawer();
                             
                             // return;
                            }
                    fun(false);
                  },
                  child: Icon(Icons.menu_open)),
            ],
          ),
          10.h,
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //const Divider(),
                  _buildThemeButton(context, themeProvider, 'Light Green',
                      AppThemeKeys.lightGreen, currentKey),
                  _buildThemeButton(context, themeProvider, 'Blue Theme',
                      AppThemeKeys.blue, currentKey),
                  _buildThemeButton(context, themeProvider, 'Dark Mode',
                      AppThemeKeys.dark, currentKey),
                  _buildThemeButton(context, themeProvider, 'Min tGlass',
                      AppThemeKeys.mintGlass, currentKey),
                  _buildThemeButton(context, themeProvider, 'coolGrey',
                      AppThemeKeys.coolGrey, currentKey),
                  _buildThemeButton(context, themeProvider, 'sunsetRed',
                      AppThemeKeys.sunsetRed, currentKey),
                  _buildThemeButton(context, themeProvider, 'royalGold',
                      AppThemeKeys.royalGold, currentKey),
                  _buildThemeButton(context, themeProvider, 'TinyGreen',
                      AppThemeKeys.tinyhtGreen, currentKey),
                ],
              ),
            ),
          ),
        ],
      ));
}

Widget _buildThemeButton(BuildContext context, ThemeProvider provider,
    String title, AppThemeKeys key, AppThemeKeys currentKey) {
  return ListTile(
    title: Text(title,
        style: Theme.of(context).textTheme.bodyMedium),
    trailing: currentKey == key
        ? Icon(Icons.check_circle)
        : null,
    onTap: () => provider.setTheme(key),
  );
}
