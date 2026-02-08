import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_practise/counter_model.dart';

final counterProvider= StateProvider<int>((ref){
  return 0;
});

final otherCounterProvider= ChangeNotifierProvider<CounterModel>((ref){
  return CounterModel(counter: 0);
});