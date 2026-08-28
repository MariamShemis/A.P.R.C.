import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/utils/ui_utils.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_material_list/data/cubit/product_material_list_cubit.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:a_p_r_c/feature/product_material_list/presentation/widgets/material_row_item.dart';
import 'package:a_p_r_c/feature/product_material_list/presentation/widgets/material_table_header.dart';
import 'package:a_p_r_c/feature/product_material_list/presentation/widgets/material_total_section.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductMaterialListScreen extends StatefulWidget {
  final ProductModel product;

  const ProductMaterialListScreen({super.key, required this.product});

  @override
  State<ProductMaterialListScreen> createState() =>
      _ProductMaterialListScreenState();
}

class _ProductMaterialListScreenState extends State<ProductMaterialListScreen> {
  late List<ProductMaterialModel> materials;
  late List<String> columns;
  late String tableName;

  @override
  void initState() {
    super.initState();

    tableName = widget.product.materialTableName ?? "Monel";

    columns =
        widget.product.materialColumns ??
        ["ABB", "Spriano", "Rose", "Yokogawa"];

    materials = List<ProductMaterialModel>.from(widget.product.materialList);

    if (materials.isEmpty) {
      materials.add(
        ProductMaterialModel(
          no: 1,
          tagName: "",
          brands: {for (var col in columns) col: 0},
          notes: "",
        ),
      );
    } else {
      for (int i = 0; i < materials.length; i++) {
        if (materials[i].no == 0) {
          materials[i].no = i + 1;
        }
        for (var col in columns) {
          materials[i].brands.putIfAbsent(col, () => 0);
        }
      }
    }
  }

  void addRow() {
    setState(() {
      materials.add(
        ProductMaterialModel(
          no: materials.length + 1,
          tagName: "",
          brands: {for (var col in columns) col: 0},
          notes: "",
        ),
      );
    });
  }

  void addColumn() {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(appLocalizations.addNewColumn),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: appLocalizations.supplierName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              appLocalizations.cancel,
              style: TextStyle(color: ColorManager.red),
            ),
          ),
          TextButton(
            onPressed: () async {
              final newCol = controller.text.trim();
              if (newCol.isNotEmpty && !columns.contains(newCol)) {
                setState(() {
                  columns.add(newCol);
                  for (var item in materials) {
                    item.brands[newCol] = 0;
                  }
                });
                Navigator.pop(ctx);
              }
            },
            child: Text(
              appLocalizations.add,
              style: TextStyle(color: ColorManager.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  void renameColumn(String oldName, String newName) {
    setState(() {
      final index = columns.indexOf(oldName);
      if (index != -1) {
        columns[index] = newName;
        for (var item in materials) {
          final val = item.brands.remove(oldName) ?? 0;
          item.brands[newName] = val;
        }
      }
    });
  }

  void deleteColumn(String colName) {
    setState(() {
      columns.remove(colName);
      for (var item in materials) {
        item.brands.remove(colName);
      }
    });
  }

  void editTableName() {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: tableName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(appLocalizations.editTableName),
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
                setState(() {
                  tableName = controller.text.trim();
                });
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

  Future<void> save() async {
    await ProductMaterialListCubit.get(context).updateMaterialList(
      productId: widget.product.id,
      tableName: tableName,
      columns: columns,
      list: materials,
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return BlocConsumer<ProductMaterialListCubit, ProductMaterialListState>(
      listener: (context, state) {
        if (state is ProductMaterialListLoading) {
          UiUtils.showLoading(context, isDismissible: false);
        }
        if (state is ProductMaterialListSuccess) {
          UiUtils.hideLoading(context);
          UiUtils.showToast(appLocalizations.material_list_saved_successfully);
          Navigator.pop(context);
        }
        if (state is ProductMaterialListError) {
          UiUtils.hideLoading(context);
          UiUtils.showError(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
            title: Text(appLocalizations.addSparePartDetails),
          ),
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                heroTag: "add",
                onPressed: addRow,
                backgroundColor: ColorManager.primaryColor,
                child: const Icon(Icons.add, color: Colors.white),
              ),
              SizedBox(height: 10.h),
              FloatingActionButton(
                heroTag: "remove",
                onPressed: () {
                  if (materials.isEmpty) return;
                  setState(() {
                    materials.removeLast();
                    for (int i = 0; i < materials.length; i++) {
                      materials[i].no = i + 1;
                    }
                  });
                },
                backgroundColor: ColorManager.red,
                child: const Icon(Icons.remove, color: Colors.white),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(12, 12, 12, 30),
            child: Column(
              children: [
                SizedBox(height: 15.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: editTableName,
                        child: Container(
                          width: double.infinity,
                          padding: REdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: ColorManager.secondary.withOpacity(0.5),
                            border: Border(
                              bottom: BorderSide(
                                color: ColorManager.grey,
                                width: 1,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tableName,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: ColorManager.blackText,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Icon(
                                Icons.edit,
                                size: 14.sp,
                                color: ColorManager.blackText,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MaterialTableHeader(
                              columns: columns,
                              onAddColumn: addColumn,
                              onRenameColumn: renameColumn,
                              onDeleteColumn: deleteColumn,
                            ),
                            ...materials.map((material) {
                              return MaterialRowItem(
                                material: material,
                                columns: columns,
                                onChanged: () => setState(() {}),
                              );
                            }),
                          ],
                        ),
                      ),
                      MaterialTotalSection(materials: materials),
                    ],
                  ),
                ),
                SizedBox(height: 50.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state is ProductMaterialListLoading
                        ? null
                        : save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      appLocalizations.save,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
