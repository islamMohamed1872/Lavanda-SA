import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentImageWidget extends StatelessWidget {
  final String id;
  const PaymentImageWidget({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 32,
      child: _buildImage(),
    );
  }

  Widget _buildImage() {
    switch (id) {
      case 'cod':
        return Image.asset('assets/images/money_1.png');
      case 'razorpay':
        return Image.asset('assets/images/razorPay.png');
      case 'stripe':
        return Image.asset('assets/images/stripe.png');
      case 'ppcp-gateway':
        return Image.asset('assets/images/paypal.png');
      case 'tamara-gateway':
        return SvgPicture.asset('assets/images/tamara.svg');
      case 'paymob-main':
        return Image.asset('assets/images/paymob.png');
      case 'paymob-17156-apple-pay-website-vpc-sar':
        return SvgPicture.asset('assets/images/apple_pay.svg');
      case 'paymob-17155-card-website-vpc-sar':
      case 'paymob-15204-card-vpc-sar':
        return SvgPicture.asset('assets/images/credit.svg');
      case 'paymob-pixel':
        return Image.asset('assets/images/paymob.png');
      default:
        return Image.asset('assets/images/webview_logo.png');
    }
  }
}
