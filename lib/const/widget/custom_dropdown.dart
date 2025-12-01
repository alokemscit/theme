import 'package:flutter/material.dart';

import '../helper.dart';

// ignore: must_be_immutable
class CustomDropDown extends StatefulWidget {
  CustomDropDown(
      {super.key,
      required this.id,
      required this.list,
      required this.onTap,
      this.width = 100,
      this.height = 28,
      this.labeltext = 'Select',
      this.focusNode,
      this.isError = false,
      this.isAutoValidate = false,
      this.isScapeZeroValue = false,
      this.isDisable = false,this.borderRadious});
  bool isDisable;
  FocusNode? focusNode;
  double height;
  double? width;
  String? id;
  List<dynamic>? list;
  void Function(String? value) onTap;
  String? labeltext;

  bool isError;
  bool isAutoValidate;
  bool isScapeZeroValue;
  BorderRadius? borderRadious;

  @override
  State<CustomDropDown> createState() => _CustomDropDown2State();
}

class _CustomDropDown2State extends State<CustomDropDown> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inputTheme = theme.inputDecorationTheme;
    final resolved = (inputTheme.contentPadding ?? EdgeInsets.zero)
        .resolve(Directionality.of(context));
    final scaled = resolved.copyWith(
      right: 5,
    );
    if (widget.isAutoValidate) {
      if (widget.id == '') {
        setState(() {
          widget.isError = true;
        });
      }
    }
    if ((widget.id ?? '') != '') {
      setState(() {
        widget.isError = false;
      });
    }
    return SizedBox(
      // margin: const EdgeInsets.only(left: 12,top: 12),
      width: widget.width,
      height: widget.height,
      child: DropdownButtonFormField(
        icon: Icon(Icons.keyboard_arrow_down,
            size: (((theme.textTheme.bodyLarge!.fontSize) ?? 16) * 1.5),
            color: theme.colorScheme.secondary),
        padding: EdgeInsets.zero,
        focusNode: widget.focusNode,
        style: theme.textTheme.bodyMedium,
        value: (widget.isScapeZeroValue &&
                (widget.id == '' || widget.id.toString() == '0'))
            ? null
            : widget.list!.where((e) => e.id == widget.id).isEmpty
                ? null
                : (widget.id == '' ? null : widget.id),
        items: widget.list!
            .map((f) => DropdownMenuItem<String>(
                value: f.id.toString(),
                child: Padding(
                  padding: EdgeInsets.zero,
                  child: Text(
                    f.name!,
                    style: theme.textTheme.bodyMedium,
                  ),
                )))
            .toList(),
        onChanged: (v) {
          setState(() {
            widget.isError = true;
            widget.id = v;
          });
          widget.onTap(v);
        },

        // dropdownColor: widget.dropdownColor,
        decoration: InputDecoration(
            //  enabled: false,
            fillColor: widget.isDisable
                ? Colors.grey[theme.brightness == Brightness.dark ? 600 : 50]
                : inputTheme.fillColor,
            focusColor: Colors.white,
            labelText: widget.labeltext,
            labelStyle: widget.isError
                ? inputTheme.labelStyle!.copyWith(color: Colors.red)
                : inputTheme.labelStyle!.copyWith(
                    color: inputTheme.labelStyle!.color!.withOpacity(.6)),
            // hintText: widget.,

            hintStyle: theme.textTheme.labelSmall,
            counterText: '',
            border: CustomBorders.border(
                context: context,
                borderRadious: widget.borderRadious,
                isError: widget.isError,
                isDisabled: widget.isDisable),
            focusedBorder: CustomBorders.focused(context,
                borderRadious: widget.borderRadious, isError: widget.isError),
            enabledBorder: CustomBorders.enabled(context,
                borderRadious: widget.borderRadious, isError: widget.isError),
            disabledBorder: CustomBorders.disabled(context,
                borderRadious: widget.borderRadious),
            contentPadding: scaled

            //const EdgeInsets.only(
            //    // bottom: 6,
            //   // top: 2,
            //     left: 8,
            //     right: 8)
            ),
        isDense: true,
        isExpanded: true,
      ),
    );
  }
}
