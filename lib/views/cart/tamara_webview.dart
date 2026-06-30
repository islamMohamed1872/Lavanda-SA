import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:tamara_flutter_sdk/tamara_sdk.dart';
import 'package:webview_flutter/webview_flutter.dart';


class TamaraWebViewScreen extends StatefulWidget {
  final String url;
  final bool isFromMyOrders;
  final String? orderId;
  final int? index;

  const TamaraWebViewScreen({
    super.key,
    required this.url,
    required this.isFromMyOrders, this.orderId,  this.index,
  });

  @override
  State<TamaraWebViewScreen> createState() => _TamaraWebViewScreenState();
}

class _TamaraWebViewScreenState extends State<TamaraWebViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: _handleNavigation,
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  NavigationDecision _handleNavigation(NavigationRequest request) {
    final uri = Uri.parse(request.url);
    final path = uri.path.toLowerCase();
    print(path);
    /// ✅ SUCCESS
    if (path.contains('success') || path.contains('thank-you')) {
      _handleSuccess();
      return NavigationDecision.prevent;
    }

    /// ❌ CANCEL / FAIL
    if (path.contains('cancel') ||
        path.contains('fail') ||
        path.contains('failure') ||
        path.contains('error')) {
      _handleFailure();
      return NavigationDecision.prevent;
    }

    return NavigationDecision.navigate;
  }

  void _handleSuccess() {
    if(widget.isFromMyOrders){
      ProfileCubit.get(context).updateOrder(orderId: widget.orderId!, index: widget.index!);
      context.pop();
    }
    else{
      ProfileCubit.get(context).initOrdersPaging();
      ProfileCubit.get(context).ordersPagingController.refresh();
      final cubit = CartCubit.get(context);
      cubit.createOrder(isPaid: true);
      cubit.mainProcess = true;
      context.pop();
    }

  }

  void _handleFailure() {
    AppToast.show(message: "error_payment".tr(), isError: true);

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              isBack: true,
              title: "complete_payment".tr(),
            ),
            Expanded(
              child: WebViewWidget(controller: _controller),
            ),
          ],
        ),
      ),
    );
  }
}
