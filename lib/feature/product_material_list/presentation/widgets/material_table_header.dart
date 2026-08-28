import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MaterialTableHeader extends StatelessWidget {
  final List<String> columns;
  final Function(String oldName, String newName) onRenameColumn;
  final Function(String columnName) onDeleteColumn;
  final VoidCallback onAddColumn;

  const MaterialTableHeader({
    super.key,
    required this.columns,
    required this.onRenameColumn,
    required this.onDeleteColumn,
    required this.onAddColumn,
  });

  Widget cell(
      BuildContext context,
      String title,
      double width, {
        bool isEditable = false,
      }) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Container(
      width: width.w,
      padding: REdgeInsets.symmetric(vertical: 12, horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: ColorManager.grey, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorManager.blackText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (isEditable)
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert, size: 16.sp),
              padding: EdgeInsets.zero,
              onSelected: (value) {
                if (value == 'edit') {
                  _showEditDialog(context, title);
                } else if (value == 'delete') {
                  onDeleteColumn(title);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'edit',
                  child: Text(appLocalizations.editName),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(
                    appLocalizations.deleteColumn,
                    style: TextStyle(color: ColorManager.red),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, String currentName) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(appLocalizations.renameColumn),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              appLocalizations.cancel,
              style: TextStyle(color: ColorManager.red),
            ),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                onRenameColumn(currentName, controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: Text(
              appLocalizations.save,
              style: TextStyle(color: ColorManager.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final headerColor = ColorManager.secondary.withOpacity(0.5);

    return Container(
      color: headerColor,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          cell(context, appLocalizations.no_, 55),
          cell(context, appLocalizations.tagName, 100),
          ...columns.map((col) => cell(context, col, 110, isEditable: true)),
          InkWell(
            onTap: onAddColumn,
            child: Container(
              width: 40.w,
              padding: REdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: ColorManager.grey, width: 1),
                ),
              ),
              child: Icon(
                Icons.add_circle,
                color: ColorManager.primaryColor,
                size: 22.sp,
              ),
            ),
          ),

          cell(context, appLocalizations.count, 80),
          cell(context, appLocalizations.notes, 170),
        ],
      ),
    );
  }
}