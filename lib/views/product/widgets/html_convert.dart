import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class HtmlConvert extends StatelessWidget {
  final String text;
  const HtmlConvert({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return HtmlWidget(
      text.replaceAll('\n', '<br>'),

      // Apply custom styles
      customStylesBuilder: (element) {
        switch (element.localName) {
          case 'body':
            return {
              'font-size': '20px',
              'color': AppColors.primaryText.toString(),
              'font-family': 'SF Pro Display',
              'letter-spacing': '0.17px',
              'font-weight': '700',
            };
          case 'p':
          case 'li':
            return {
              'font-size': '16px',
              'color': AppColors.primaryText.toString(),
              'font-family': 'SF Pro Display',
              'letter-spacing': '0.17px',
              'font-weight': '400',
            };
        }
        return null;
      },

      // Handle link taps
      onTapUrl: (url) async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          return await launchUrl(uri);
        }
        return false; // Return false if URL is null or cannot be launched
      },

      // Render HTML as a column
      renderMode: RenderMode.column,

      // Default text styling
      textStyle: TextStyle(
        fontSize: 16,
        color: AppColors.primaryText,
        fontFamily: 'SF Pro Display',
        letterSpacing: 0.17,
      ),
    );
  }
}
