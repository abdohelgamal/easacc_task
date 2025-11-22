import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';

class MyDropDownTextField<T> extends StatelessWidget {
  const MyDropDownTextField({
    super.key,
    required this.dataList,
    this.selectedItemBuilder,
    this.itemBuilder,
    this.value,
    this.labelText,
    this.hintText,
    this.prefixSvgIconPath,
    this.suffixSvgIconPath,
    this.height,
    this.width,
    this.radius,
    this.color,
    this.onChanged,
  });
  final String? labelText;
  final String? hintText;
  final Map<T, dynamic> dataList;
  final Widget Function(MapEntry<T, dynamic> item)? selectedItemBuilder;
  final DropdownMenuItem<T> Function(MapEntry<T, dynamic> item)? itemBuilder;
  final T? value;
  final String? prefixSvgIconPath;
  final String? suffixSvgIconPath;
  final double? height;
  final double? width;
  final double? radius;
  final Color? color;
  final void Function(T? newValue)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null)
          Text(
            labelText!,
            style: TextStyleFactory.getTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        if (labelText != null) const SizedBox(height: 8),
        SizedBox(
          height: height ?? 51,
          width: width ?? double.infinity,
          child: DropdownButtonHideUnderline(
            child: DropdownButtonFormField<T?>(
              borderRadius: BorderRadius.circular(radius ?? 10),
              initialValue: value,
              selectedItemBuilder: (context) => dataList.entries
                  .map<Widget>(
                    selectedItemBuilder ??
                        (mapEntry) => Text(
                          mapEntry.value.toString(),
                          style: TextStyleFactory.getTextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                  )
                  .toList(),
              icon: suffixSvgIconPath != null
                  ? const SizedBox.shrink()
                  : const Icon(Icons.expand_more_rounded, size: 24),
              hint: hintText != null
                  ? Text(
                      hintText!,
                      style: TextStyleFactory.getTextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  : null,
              isExpanded: true,
              style: TextStyleFactory.getTextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                labelText: labelText,
                labelStyle: TextStyleFactory.getTextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
                hintText: hintText,
                hintStyle: TextStyleFactory.getTextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
                errorStyle: TextStyleFactory.getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10),
                  borderSide: const BorderSide(),
                ),
                suffixIconConstraints: const BoxConstraints(
                  // maxHeight: 44,
                  maxWidth: 44,
                ),
                filled: true,
                isDense: true,
                prefixIconConstraints: const BoxConstraints(
                  maxHeight: 44,
                  maxWidth: 44,
                ),
              ),
              items: dataList.isEmpty
                  ? null
                  : dataList.entries
                        .map<DropdownMenuItem<T>>(
                          itemBuilder ??
                              (mapEntry) => DropdownMenuItem<T>(
                                value: mapEntry.key,
                                child: Text(
                                  mapEntry.value.toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: ColorsManager.textBlack,
                                  ),
                                ),
                              ),
                        )
                        .toList(),
              onChanged: dataList.isNotEmpty ? onChanged : null,
            ),
          ),
        ),
      ],
    );
  }
}
