import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MaterialRowItem extends StatefulWidget {
  final ProductMaterialModel material;
  final List<String> columns;
  final VoidCallback onChanged;

  const MaterialRowItem({
    super.key,
    required this.material,
    required this.columns,
    required this.onChanged,
  });

  @override
  State<MaterialRowItem> createState() => _MaterialRowItemState();
}

class _MaterialRowItemState extends State<MaterialRowItem> {
  late final TextEditingController tagController;
  late final TextEditingController notesController;
  final Map<String, TextEditingController> brandControllers = {};

  @override
  void initState() {
    super.initState();
    tagController = TextEditingController(text: widget.material.tagName);
    notesController = TextEditingController(text: widget.material.notes);

    _syncControllers();
  }

  void _syncControllers() {
    for (var col in widget.columns) {
      final val = widget.material.brands[col] ?? 0;
      brandControllers[col] = TextEditingController(
        text: val == 0 ? "" : val.toString(),
      );
    }
  }

  @override
  void didUpdateWidget(covariant MaterialRowItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    for (var col in widget.columns) {
      if (!brandControllers.containsKey(col)) {
        final val = widget.material.brands[col] ?? 0;
        brandControllers[col] = TextEditingController(
          text: val == 0 ? "" : val.toString(),
        );
      }
    }
  }

  @override
  void dispose() {
    tagController.dispose();
    notesController.dispose();
    for (var controller in brandControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget textField({
    required TextEditingController controller,
    required String hint,
    bool number = false,
    bool multiLine = false,
    double width = 110,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      width: width.w,
      padding: REdgeInsets.symmetric(horizontal: 6, vertical: 5),
      child: TextField(
        controller: controller,
        keyboardType: multiLine
            ? TextInputType.multiline
            : number
            ? TextInputType.number
            : TextInputType.text,
        maxLines: multiLine ? null : 1,
        minLines: 1,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12.sp),
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          contentPadding: REdgeInsets.symmetric(horizontal: 6, vertical: 8),
        ),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          _numberCell(widget.material.no.toString()),
          textField(
            controller: tagController,
            hint: "",
            width: 100,
            onChanged: (value) {
              widget.material.tagName = value;
              widget.onChanged();
            },
          ),

          ...widget.columns.map((col) {
            final controller = brandControllers[col] ?? TextEditingController();
            return textField(
              controller: controller,
              hint: "",
              number: true,
              width: 110,
              onChanged: (value) {
                final number = int.tryParse(value) ?? 0;
                widget.material.brands[col] = number;
                widget.onChanged();
              },
            );
          }),

          SizedBox(width: 40.w),
          _numberCell(widget.material.count.toString(), 80),

          textField(
            width: 170,
            controller: notesController,
            hint: "",
            multiLine: true,
            onChanged: (value) {
              widget.material.notes = value;
              widget.onChanged();
            },
          ),
        ],
      ),
    );
  }

  Widget _numberCell(String value, [double width = 55]) {
    return Container(
      width: width.w,
      height: 60.h,
      alignment: Alignment.center,
      child: Text(
        value,
        style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
      ),
    );
  }
}