import 'package:flutter/material.dart';

class IpConfigModel {
  /// 文字控制器
  late TextEditingController ipController;
  late FocusNode ipFocusNode;

  void initState(BuildContext context) {
    ipController = TextEditingController();
    ipFocusNode = FocusNode();
  }

  void dispose() {
    ipController.dispose();
    ipFocusNode.dispose();
  }
}