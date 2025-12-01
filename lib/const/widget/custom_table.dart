import 'package:erp/const/theme/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTableGeneratorFaster extends StatelessWidget {
  CustomTableGeneratorFaster({
    super.key,
    required this.colWidths,
    required this.headers,
    required this.rows,
    Decoration? decorationHeader,
  });
  final List<int> colWidths;
  final List<Widget> headers;
  final List<TableRow> rows;
  Decoration? decorationHeader;

  @override
  Widget build(BuildContext context) {
    TableBorder border = TableBorder.all(
        color: AppThemeColors(context).borderColor,
        width: AppThemeColors.borderWidth(context) * .5);
    decorationHeader = decorationHeader ??
        BoxDecoration(
          // border: Border.all( width: AppThemeColors.borderWidth(context) *.6,color: AppThemeColors(context).borderColor ),
          color: AppThemeColors(context).hoverBg,
          borderRadius: BorderRadius.only(
              topRight:
                  AppThemeColors.inputBorder(context).borderRadius.topRight,
              topLeft:
                  AppThemeColors.inputBorder(context).borderRadius.topLeft),
        );
    final ScrollController _contr = ScrollController();
    return Column(
      children: [
        Table(
          border: border,
          columnWidths: _columnWidthFlex(colWidths),
          children: [
            TableRow(decoration: decorationHeader, children: headers),
          ],
        ),
        Expanded(
            child: Scrollbar(
          controller: _contr,
          child: ListView.builder(
              controller: _contr,
              itemCount: rows.length,
              itemBuilder: (context, index) {
                var x = rows[index];
                return Table(
                  border: border,
                  columnWidths: _columnWidthFlex(colWidths),
                  children: [
                    x,
                  ],
                );
              }),
        ))
      ],
    );
  }
}

Map<int, TableColumnWidth> _columnWidthFlex(List<int> widths) =>
    widths.asMap().map(
          (i, w) => MapEntry(i, FlexColumnWidth(w.toDouble())),
        );

Map<int, TableColumnWidth> columnWidthFixed(
  List<int> widths, {
  double minWidth = 1200,
  double colWidth = 0,
  bool scrollable = false,
}) {
  final sum = widths.fold<int>(0, (a, b) => a + b);
  final factor = minWidth / sum;

  return widths.asMap().map((i, w) {
    final width = colWidth == 0 && !scrollable
        ? FlexColumnWidth(w.toDouble())
        : FixedColumnWidth(
            (colWidth == 0 ? w * factor : w * colWidth).toDouble());

    return MapEntry(i, width);
  });
}

class _CustomTableHeaderWeb extends StatelessWidget {
  const _CustomTableHeaderWeb({
    super.key,
    required this.colWidths,
    required this.children,
    this.fixed = false,
    this.minWidth = 1200,
    this.transparent = false,
    this.fixedColWidth = 0,
    this.scrollable = false,
  });

  final List<int> colWidths;
  final List<Widget> children;
  final bool fixed;
  final double minWidth;
  final bool transparent;
  final double fixedColWidth;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeColors(context);

    return Table(
      border: TableBorder.all(
        color: theme.borderColor,
        width: AppThemeColors.borderWidth(context) * .5,
      ),
      columnWidths: fixed
          ? columnWidthFixed(
              colWidths,
              minWidth: minWidth,
              colWidth: fixedColWidth,
              scrollable: scrollable,
            )
          : _columnWidthFlex(colWidths),
      children: [
        TableRow(
          decoration: transparent
              ? null
              : BoxDecoration(
                  color: theme.hoverBg,
                  borderRadius: BorderRadius.only(
                    topLeft: AppThemeColors.inputBorder(context)
                        .borderRadius
                        .topLeft,
                    topRight: AppThemeColors.inputBorder(context)
                        .borderRadius
                        .topRight,
                  ),
                ),
          children: children,
        ),
      ],
    );
  }
}

class CustomTableGenerator extends StatelessWidget {
  const CustomTableGenerator({
    super.key,
    required this.colWidths,
    required this.headers,
    required this.rows,
    this.scrollBody = true,
    this.fixed = false,
    this.minWidth = 1200,
    this.oneColumnResponsive = false,
    this.fixedColWidth = 0,
    this.wideScrollable = false,
  });

  final List<int> colWidths;
  final List<Widget> headers;
  final List<TableRow> rows;

  final bool scrollBody;
  final bool fixed;
  final bool oneColumnResponsive;
  final double minWidth;
  final double fixedColWidth;
  final bool wideScrollable;

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeColors(context);
    final ScrollController _scrollController = ScrollController();
    final border = TableBorder.all(
      color: theme.borderColor,
      width: AppThemeColors.borderWidth(context) * .8,
    );

    final widths = fixed
        ? columnWidthFixed(
            oneColumnResponsive ? [1] : colWidths,
            minWidth: minWidth,
            colWidth: fixedColWidth,
            scrollable: wideScrollable,
          )
        : _columnWidthFlex(colWidths);

    final table = Table(
      border: border,
      columnWidths: widths,
      children: rows,
    );

    return Column(
      children: [
        if (headers.isNotEmpty)
          _CustomTableHeaderWeb(
            colWidths: colWidths,
            children: headers,
            fixed: fixed,
            minWidth: minWidth,
            fixedColWidth: fixedColWidth,
            scrollable: wideScrollable,
          ),
        scrollBody
            ? Expanded(
                child: Scrollbar(
                    controller: _scrollController,
                    child: SingleChildScrollView(
                        controller: _scrollController, child: table)))
            : table,
      ],
    );
  }
}
