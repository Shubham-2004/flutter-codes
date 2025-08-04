import 'package:flutter/material.dart';
import 'package:flutter_codes/presentation/counter/compo/counter_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


class CounterDisplay extends HookConsumerWidget {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Text(
          'You have pushed the button this many times:',
        ),
        Text(
          '$counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }
}