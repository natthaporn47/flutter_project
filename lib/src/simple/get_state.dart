import 'package:flutter/material.dart';

abstract class DisposableInterface {}

abstract class GetxController extends DisposableInterface {
  void update([List<Object>? ids, bool condition = true]) {}
}

mixin GetStateUpdaterMixin<T extends StatefulWidget>on State<T> {
  void getUpdate(){
    if (mounted) setState(() {});
  }
}
typedef GetControllerBuilder<T extends DisposableInterface> = Widget Function(T controller);

class GetBuilder<T extends GetxController> extends StatefulWidget{
  final GetControllerBuilder<T> builder;
  final bool global;
  final Object? id;
  final String? tag;
  final bool autoRemove;
  final bool assignId;
  final Object Function(T value)? filter;
  final void Function(GetBuilderState<T> state)? initState,
    dispose,
    didChangeDependencies;
  final void Function(GetBuilder oldWidget, GetBuilderState<T> state)?
    didUpdateWidget;
  final T? init;

  const GetBuilder({
    Key? key,
    this.init,
    this.global = true,
    required this.builder,
    this.autoRemove = true,
    this.assignId = false,
    this.initState,
    this.filter,
    this.tag,
    this.dispose,
    this.id,
    this.didChangeDependencies,
    this.didUpdateWidget,
  }): super(key: key);
  @override
  State<GetBuilder<T>> createState() => GetBuilderState<T>();
}

class GetBuilderState<T extends GetxController> extends State<GetBuilder<T>>
    with GetStateUpdaterMixin {
  @override
  Widget build(BuildContext context) {
    final controller = widget.init;
    if (controller == null) {
      return const SizedBox.shrink();
    }
    return widget.builder(controller);
  }
}


