import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practise/counter_provider.dart';

class Homepage extends ConsumerWidget {
  const Homepage({super.key});

  // @override
  // Widget build(BuildContext context, WidgetRef ref) {
  //   return Scaffold(
  //     appBar: AppBar(title: const Text('Riverpod Practise')),
  //     body: Center(
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           const Text('Counter Value'),
  //           Text(ref.watch(counterProvider).toString(), style: const TextStyle(fontSize: 30)),
  //           ElevatedButton(onPressed: (){
  //             ref.read(counterProvider.notifier).state++;
  //           }, child: const Text('Increment')),
  //           const SizedBox(height: 10),
  //           ElevatedButton(onPressed: (){
  //             ref.read(counterProvider.notifier).state--;
  //           }, child: const Text('Decrement'))
  //         ],
  //       )
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Practise')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Counter Value'),
            Text(
              ref.watch(otherCounterProvider).counter.toString(),
              style: const TextStyle(fontSize: 30),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(otherCounterProvider.notifier).increment();
              },
              child: const Text('Increment'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                ref.read(otherCounterProvider.notifier).decrement();
              },
              child: const Text('Decrement'),
            ),
          ],
        ),
      ),
    );
  }
}
