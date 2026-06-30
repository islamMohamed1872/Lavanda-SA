import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../controllers/profile/profile_cubit.dart';

class PaymobWebViewScreen extends StatefulWidget {
  final String url;
  final String? orderId;
  final int? index;
  final bool isFromMyOrders;

  const PaymobWebViewScreen({super.key, required this.url, required this.isFromMyOrders, this.orderId, this.index});

  @override
  State<PaymobWebViewScreen> createState() => _PaymobWebViewScreenState();
}

class _PaymobWebViewScreenState extends State<PaymobWebViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            /// 🔑 Detect Paymob redirect
            if (request.url.contains("webhook.site")) {
              final uri = Uri.parse(request.url);
              final success = uri.queryParameters['success'] == 'true';
              // context.pop();
              if (success) {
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
              } else {
                print("failed");
                AppToast.show(message: "error_payment".tr(),isError: true);
                context.pop();
              }
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(isBack: true,title: "complete_payment".tr(),onTap: () {
              ProfileCubit.get(context).mainProcess = false;
              context.pop();
              },),
            Expanded(child: WebViewWidget(controller: _controller)),
          ],
        ),
      ),
    );
  }
}
