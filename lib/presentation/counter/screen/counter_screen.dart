import 'package:flutter/material.dart';
import 'package:flutter_codes/presentation/counter/compo/counter_provider.dart';
import 'package:flutter_codes/presentation/counter/provider/counter_component.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


class CounterScreen extends HookConsumerWidget {
  const CounterScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: const Center(
        child: CounterDisplay(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(counterProvider.notifier).increment(),
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}