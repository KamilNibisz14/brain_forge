import 'dart:async';

import 'package:flutter/material.dart';

typedef StreamWidgetListener<T> = void Function(BuildContext context, T event);

class StreamListener<T> extends StatefulWidget {
  const StreamListener({required this.stream, required this.listener, required this.child, super.key});

  final Stream<T> stream;
  final StreamWidgetListener<T> listener;
  final Widget child;

  @override
  _StreamListenerState<T> createState() => _StreamListenerState<T>();
}

class _StreamListenerState<T> extends State<StreamListener<T>> {
  StreamSubscription<T>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(StreamListener<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stream != widget.stream) {
      unawaited(_unsubscribe());
      _subscribe();
    }
  }

  void _subscribe() {
    _subscription = widget.stream.listen((event) {
      widget.listener(context, event);
    });
  }

  Future<void> _unsubscribe() async {
    await _subscription?.cancel();
  }

  @override
  void dispose() {
    unawaited(_unsubscribe());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
