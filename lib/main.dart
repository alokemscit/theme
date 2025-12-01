// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:erp/body2.dart';
import 'package:erp/const/function.dart';
import 'package:erp/const/theme/colors.dart';
import 'package:erp/const/theme/theme.dart';
import 'package:erp/const/widget/custom_accordion.dart';
import 'package:erp/const/widget/custom_datepicker.dart';
import 'package:erp/const/widget/custom_dropdown.dart';
import 'package:erp/const/widget/custom_groupbox.dart';
import 'package:erp/const/widget/custom_heaser_with_child.dart';
import 'package:erp/const/widget/custom_responsive_grid.dart';
import 'package:erp/const/widget/custom_searchable_dropdown.dart';
import 'package:erp/const/widget/custom_table.dart';
import 'package:erp/const/widget/custom_textbox.dart';
import 'package:erp/const/widget/sizebox_extention.dart';
import 'package:erp/const/widget/table_cell_column_extention.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'const/widget/custom_checkbox.dart';
import 'const/widget/custom_panel.dart';
import 'const/widget/custom_scrollable_panel.dart';
 
import 'const/widget/custom_tab_button.dart';
import 'const/widget/custom_tool.dart';

void main() {
  runApp(
    // Wrap the app with ChangeNotifierProvider to manage the theme state
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to the ThemeProvider to get the currently selected theme
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Dynamic Hospital Theme',
      // Apply the theme data from the provider
      theme: themeProvider.getTheme(context),
      home: const ThemeChangeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ThemeChangeScreen extends StatelessWidget {
  const ThemeChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    double d = MediaQuery.of(context).size.width;
    print(d);
    // The Tree Color (Sidebar background) is applied here manually
    final Color treeColor = themeProvider.themeKey == AppThemeKeys.dark
        ? const Color(0xFF36454F) // Dark Mode Sidebar
        : themeProvider.themeKey == AppThemeKeys.blue
            ? const Color(0xFFE0E6ED) // Blue Theme Sidebar
            : const Color(
                0xFFEFEFEF); // Light Green Sidebar (from app_themes.dart)

    return Scaffold(
    
        // appBar: AppBar(
        //   title: const Text('Dynamic Theme & Form UI'),
        // ),
        // Use a Row for the split layout (Sidebar + Main Content)
        body: body2()
       
        );
  }
}

 
// Widget to demonstrate the themed form UI
class HospitalFormUI extends StatelessWidget {
  final TextEditingController _nameController =
      TextEditingController(text: 'John Doe');
  final TextEditingController _idController =
      TextEditingController(text: '1004');
  final TextEditingController _idtesting = TextEditingController();
  var chk = false;
  // A small content box to represent a 'GroupBox'
  Widget _buildGroupBox(BuildContext context) {
    List<c> _list =
        List.generate(5, (i) => c(id: i.toString(), name: "Name $i"));
    return Card(
      // Card Color uses the GroupBox color from the theme
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 22),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            const SizedBox(height: 15),
            CustomTextBox(
              controller: _idtesting,
              width: double.infinity,
              label: 'Passwords',
              isPassword: true,
            ),
            const SizedBox(height: 15),
            CustomTextBox(
              controller: TextEditingController(),
              width: double.infinity,
              isDisable: true,
              label: 'Disabled',
            ),
            const SizedBox(height: 15),
            CustomTextBox(
              controller: TextEditingController(),
              width: double.infinity,
              isError: true,
              label: 'Error',
            ),
            const SizedBox(height: 15),
            CustomTextBox(
              controller: TextEditingController(),
              width: double.infinity,
              isReadonly: true,
              label: 'Readonly',
            ),
            const SizedBox(height: 15),
            CustomTextBox(
              controller: _idtesting,
              width: double.infinity,
              label: 'Search',
              isSearchBox: true,
            ),
            const SizedBox(height: 15),
            CustomTextBox(
                controller: _idtesting,
                width: double.infinity,
                label: 'Passwords'),
            const SizedBox(height: 15),
            CustomDatePicker(controller: TextEditingController()),
            const SizedBox(height: 15),
            Row(
              children: [
                CustomDropDown(
                  id: null,
                  list: List.generate(
                      5, (i) => c(id: i.toString(), name: "Name $i")),
                  onTap: (v) {},
                  isError: true,
                ),
                SizedBox(
                  height: 15,
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Flexible(
                    child: SizedBox(
                  width: 500,
                 // height: 200,
                  child: CustomGroupBox(
                    headerText: 'Password :: ',
                    children: [
                      Text(
                        'Widget Details',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const Divider(),
                      CustomDatePicker(controller: TextEditingController()),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          CustomTextHeaderWithCaptionAndChild(
                              caption: 'Text',
                              child: CustomTextBox(
                                  borderRadious: BorderRadius.only(
                                      bottomRight: Radius.circular(4),
                                      topRight: Radius.circular(4)),
                                  controller: TextEditingController())),
                          CustomTextBox(controller: TextEditingController())
                        ],
                      ),
                      SizedBox(
                        height: 15, 
                      ),
                     
                      Row(
                        children: [
                          CustomSearchableDropdown<c>(
                            isDownIcon: true,
                              label: 'Search Text',
                              width: 100,
                              callback: (v) => Text(v.name ?? ''),
                              suggestionList: (s) => _list
                                  .where((e) => (e.name ?? '')
                                      .toUpperCase()
                                      .contains(s.toUpperCase()))
                                  .toList(),
                              onSelected: (v) {},
                              controller: TextEditingController(),
                              focusNode: FocusNode()),
                             // 15.h,
                              Flexible(
                                child: CustomDropDown(
                                              id: null,
                                              list: List.generate(
                                                          5, (i) => c(id: i.toString(), name: "Name $i")),
                                              onTap: (v) {},
                                              width: 100,
                                            ),
                              ),Flexible(child: CustomTextBox(  controller: TextEditingController())),Flexible(child: CustomDatePicker(controller: TextEditingController()))
                        ],
                      ),
                    ],
                  ),
                )),
              ],
            ),
            15.h,
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(width: 0.1)),
                      child: Row(
                        children: [
                          CustomTool(
                            menu: ToolMenuSet.edit,
                          ),
                          CustomTool(
                            menu: ToolMenuSet.divider,
                          ),
                          CustomTool(
                            menu: ToolMenuSet.save,
                          ),
                          SizedBox(
                            width: 15,
                          ),
                          MenuButton(
                            text: 'Testing ',
                            isSelected: false,
                            isCrossButton: true,
                            buttonClick: () {},
                            crossButtonClick: () {},
                          ),
                          MenuButton(
                            text: 'Testing ',
                            isSelected: true,
                            isCrossButton: true,
                            buttonClick: () {},
                            crossButtonClick: () {},
                          ),
                          MenuButton(
                            text: 'Testing ',
                            isSelected: false,
                            isCrossButton: true,
                            buttonClick: () {},
                            crossButtonClick: () {},
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),

CustomTreeNode(
  textSize: 14,
  leftPad: 12,
  title: "Accounts",
  isSurfix: true,
  children: [
    CustomTreeNode(
      
      paddingBottom: 0,
      leftPad: 18, title: "Cash", children: []),
    CustomTreeNode(
      iconSize: 14,textSize: 11,
      paddingBottom: 0,leftPad: 18, title: "Bank", children: []),
  ],
),
            15.h,
            CustomAccordion(height: 150, width: 800, header: 'View', children: [
              Expanded(
                child: CustomScrollablePanel(
                  minWidth: 600,
                  // isVerticalScroll: true,
                  children: [
                    // Container(width: 700, height: 100,color: Colors.amber,)
                    Expanded(
                      child: CustomTableGeneratorFaster(
                        //  scrollBody: false,
                        //  minWidth: 1300,
                        colWidths: [100, 150],
                        headers: [
                          'Name'.tableCol.asThemeM(context).bold.widget,
                          'Address'.tableCol.asThemeM(context).bold.widget
                        ],
                        rows: [
                          ...List.generate(
                              20,
                              (i) => TableRow(
                                      decoration: BoxDecoration(
                                          color: AppThemeColors.windowColor(
                                              context)),
                                      children: [
                                        'Name'
                                            .tableCell
                                            .asThemeS(context)
                                            .widget,
                                        'Address'
                                            .tableCell
                                            .asThemeS(context)
                                            .widget
                                      ]))
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ]),
            20.h,

            SizedBox(
                height: 500,
                child: SingleChildScrollView(
                  child: CustomResponsiveGrid(
                      breakpoints: RB({
                        1: 0,
                        2: 700,
                        3: 1200,
                        4: 1600,
                        5: 2000,
                      }),
                      children: List.generate(
                          10,
                          (i) => Container(
                                width: 200,
                                height: 80,
                                color: Colors.amber,
                              )),
                      screenWidth: MediaQuery.of(context).size.width),
                )),
            15.h,
            Row(
              children: [
                ThinCheckbox(
                  label: 'Testing',
                  initialValue: chk,
                  onChanged: (value) {
                    chk = value;
                  },
                )
              ],
            ),
            15.h,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Save Data'),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () {},
                  child: Text('Cancel',
                      style: TextStyle(color: Theme.of(context).primaryColor)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildGroupBox(context),
        const SizedBox(height: 30),

        // Example of a second form element/section
        Text(
          'Approval Status',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const Divider(),
        const SizedBox(height: 10),

        SwitchListTile(
          title: const Text('Manager Approval Required'),
          value: true,
          onChanged: (bool value) {},
          // Color of the active switch uses the theme's primaryColor
          activeColor: Theme.of(context).primaryColor,
        ),

        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                // style: ElevatedButton.styleFrom(
                //   minimumSize: const Size(double.infinity ),
                // ),
                child: const Text('SUBMIT FINAL APPROVAL'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class c {
  String? id;
  String? name;
  c({
    this.id,
    this.name,
  });
}
