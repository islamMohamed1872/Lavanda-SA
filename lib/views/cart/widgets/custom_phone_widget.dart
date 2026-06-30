import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

class CustomPhoneWidget extends StatelessWidget {
  final String? initialValue;
  final String? code;
  final Function(String, String) updateAction;

  const CustomPhoneWidget({super.key, this.initialValue, this.code, required this.updateAction});

  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
      showCountryFlag: false,
      autofocus: false,
      dropdownIcon: Icon(
        Icons.keyboard_arrow_down,
        size: 12,
        color: AppColors.primaryText,
      ),
      style: AppTextStyles.bodyMedium().copyWith(
        fontFamily: 'SF Pro Display',
        fontSize: 16.0,
        letterSpacing: 0.0,
      ),
      dropdownIconPosition: IconPosition.trailing,
      dropdownTextStyle: AppTextStyles.bodyMedium().copyWith(
        fontFamily: 'SF Pro Display',
        fontSize: 16.0,
        letterSpacing: 0.0,
      ),
      dropdownDecoration:
      BoxDecoration(borderRadius: BorderRadius.circular(12)),
      initialValue: initialValue ?? "",
      flagsButtonMargin: EdgeInsets.only(left: 16),
      keyboardType: TextInputType.phone,
      cursorColor: AppColors.primaryText,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9]'))],
      decoration: InputDecoration(
        alignLabelWithHint: true,
        hintText: 'Enter phone number',
        hintStyle: AppTextStyles.labelMedium().copyWith(
          fontFamily: 'SF Pro Display',
          fontSize: 16.0,
          letterSpacing: 0.0,
          fontWeight: FontWeight.normal,
          ),
        counterText: '',

        // errorText: 'Please enter valid number ',
        errorStyle: AppTextStyles.bodyMedium().copyWith(
          fontFamily: 'SF Pro Display',
          color: AppColors.error,
          fontSize: 14.0,
          letterSpacing: 0.0,
          ),
        // contentPadding: EdgeInsets.only(top: 16, bottom: 16, left: 16),
        contentPadding: EdgeInsetsDirectional.fromSTEB(20.0, 16.5, 20.0, 16.5),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.error,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primaryText,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.black20,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.error,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.black20,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.black20,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      initialCountryCode: code ?? "IN",
      validator: (num) {
        return "Please enter phone number";
      },
      invalidNumberMessage: "Please enter valid phone number",
      onChanged: (value) {
        updateAction.call(value.countryCode, value.number);
      },
      autovalidateMode: AutovalidateMode.onUnfocus,
      onCountryChanged: (value) {
        // updateAction.call(value.countryCode, value.number);
      },
    );
  }

}
