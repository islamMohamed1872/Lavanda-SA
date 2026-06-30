import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../../../util/form_field_controller.dart';

class CustomDropdownList<T> extends StatelessWidget {
  const CustomDropdownList({
    super.key,
    required this.options,
    this.controller,
    this.onChanged,
    this.hintText,
    this.icon,
    this.width,
    this.height,
    this.maxHeight,
    this.fillColor,
    this.disabled = false,
    this.isSearchable = false,
    this.searchController,
    this.optionLabels,
    this.textStyle = const TextStyle(fontSize: 16),
    this.elevation = 1.0,
    this.borderWidth = 1.0,
    this.borderRadius = 8.0,
    this.borderColor = Colors.black12,
    this.margin = const EdgeInsets.symmetric(horizontal: 12),
  });

  // Controllers
  final FormFieldController<T?>? controller;
  final TextEditingController? searchController;

  // Data
  final List<T> options;
  final List<String>? optionLabels;

  // Callbacks
  final ValueChanged<T?>? onChanged;

  // UI
  final String? hintText;
  final Widget? icon;
  final double? width;
  final double? height;
  final double? maxHeight;
  final Color? fillColor;

  final TextStyle textStyle;
  final double elevation;
  final double borderWidth;
  final double borderRadius;
  final Color borderColor;
  final EdgeInsetsGeometry margin;

  final bool disabled;
  final bool isSearchable;

  Map<T, String> get _labels => Map.fromEntries(
    options.asMap().entries.map(
          (e) => MapEntry(
        e.value,
        optionLabels != null && optionLabels!.length > e.key
            ? optionLabels![e.key]
            : e.value.toString(),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fillColor ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: DropdownButton2<T>(
          value: controller?.value,
          isExpanded: true,

          /// Icon
          iconStyleData: icon != null
              ? IconStyleData(icon: icon!)
              : const IconStyleData(),

          /// Hint
          hint: hintText != null
              ? Padding(
            padding: margin,
            child: Text(hintText!, style: textStyle),
          )
              : null,

          /// Items
          items: options.map((e) {
            final isSelected = controller?.value == e;
            return DropdownMenuItem<T>(
              value: e,
              child: Padding(
                padding: margin,
                child: Text(
                  _labels[e]!,
                  style: textStyle.copyWith(
                    fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),

          /// Change
          onChanged: disabled
              ? null
              : (val) {
            controller?.value = val;
            onChanged?.call(val);
          },

          /// Button style
          buttonStyleData: ButtonStyleData(
            elevation: elevation.toInt(),
            padding: EdgeInsets.zero,
            overlayColor: MaterialStateProperty.resolveWith<Color?>(
                  (states) =>
              states.contains(MaterialState.pressed)
                  ? Colors.black.withOpacity(0.05)
                  : null,
            ),
          ),

          /// Menu item style (hover / selected)
          menuItemStyleData: MenuItemStyleData(
            padding: EdgeInsets.zero,
            overlayColor: MaterialStateProperty.resolveWith<Color?>(
                  (states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.blue.withOpacity(0.08);
                }
                if (states.contains(MaterialState.hovered)) {
                  return Colors.black.withOpacity(0.04);
                }
                return null;
              },
            ),
          ),

          /// Dropdown style (NO barrierColor here)
          dropdownStyleData: DropdownStyleData(
            maxHeight: maxHeight,
            decoration: BoxDecoration(
              color: fillColor ?? Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          /// Search
          dropdownSearchData: isSearchable && searchController != null
              ? DropdownSearchData<T>(
            searchController: searchController!,
            searchInnerWidgetHeight: 56,
            searchInnerWidget: Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: searchController,
                style: textStyle,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Search...',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor),
                  ),
                ),
              ),
            ),
            searchMatchFn: (item, searchValue) {
              return _labels[item.value]!
                  .toLowerCase()
                  .contains(searchValue.toLowerCase());
            },
          )
              : null,
        ),
      ),
    );
  }
}
