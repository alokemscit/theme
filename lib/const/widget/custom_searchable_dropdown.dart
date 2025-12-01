import 'dart:async';

import 'package:erp/const/widget/custom_textbox.dart';
import 'package:flutter/material.dart';
import 'package:searchable_dropdown/surchable_dropdown.dart';

// ignore: must_be_immutable
class CustomSearchableDropdown<T> extends StatefulWidget {
  final Widget? Function(T) callback;
  final FutureOr<List<T>?> Function(String) suggestionList;
  Function(T)? onSelected;
  TextEditingController controller;
  FocusNode focusNode;
  Function(String v)? onTextChenge;
  Function(String v)? onSubmitted;
  TextAlign? textAlign;
  double height;
  double width;
  Color bgColor;
  String label;
  bool showOnFocus;
  bool isDisable;
  bool isError;
  bool isDownIcon;

  BorderRadius? borderRadius;

  CustomSearchableDropdown(
      {super.key,
      required this.callback,
      required this.suggestionList,
      required this.onSelected,
      required this.controller,
      required this.focusNode,
      this.onTextChenge,
      this.onSubmitted,
      this.textAlign = TextAlign.start,
      this.height = 28,
      this.width = double.infinity,
      this.label = '',
      this.showOnFocus = true,
      this.isDisable = false,
      this.bgColor = Colors.transparent,
      this.isError = false,
      this.borderRadius,this.isDownIcon=true});

  @override
  _CustomSearchableDropdownState<T> createState() =>
      _CustomSearchableDropdownState<T>();
}

class _CustomSearchableDropdownState<T>
    extends State<CustomSearchableDropdown<T>> {
  bool _isDisposed = false; // Keep track if widget is disposed

  @override
  void initState() {
    super.initState();
    _isDisposed = false; // Not disposed when initialized
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTypeAheadField<T>(
      showOnFocus: widget.showOnFocus,
      focusNode: widget.focusNode,
      controller: widget.controller,
      builder: (context, controller, focusNode) {
        return CustomTextBox(
          issuffixIcon: widget.isDownIcon,
          //  fontSize: widget.fontSize,
          isError: widget.isError,
          borderRadious: widget.borderRadius,
          //isFilled: true,
          isDisable: widget.isDisable,
          // fillColor: widget.bgColor,
          height: widget.height,
          textAlign: widget.textAlign,
          // fontColor: widget.TextBoxTextColor,
          // fontWeight: widget.FontWidth,
          controller: controller,
          focusNode: focusNode,
          width: widget.width,
          onChange: (v) {
            if (widget.onTextChenge != null) {
              widget.onTextChenge!(v);
            }
            setState(() {
              widget.isError = false;
            });
          },
          onSubmitted: (v) {
            if (widget.onSubmitted != null) {
              widget.onSubmitted!(v);
            }
          },
          label: widget.label,
        );
      },
      decorationBuilder: (context, child) => Material(
        color: Theme.of(context).cardTheme.color,
        type: MaterialType.card,
        elevation: 4,
        borderRadius: BorderRadius.circular(2),
        child: child,
      ),
      itemBuilder: (context, c) {
        Widget? result = widget.callback(c);
        return result != null
            ? Row(
                children: [
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 4),
                      child: result,
                    ),
                  ),
                ],
              )
            : Container();
      },
      suggestionsCallback: (v) {
        return widget.suggestionList(v);
      },
      onSelected: (v) {
        if (!_isDisposed && mounted) {
          // Check if not disposed
          widget.onSelected!(v);
          setState(() {
            widget.isError = false;
          });
        }
      },
    );
  }
}
