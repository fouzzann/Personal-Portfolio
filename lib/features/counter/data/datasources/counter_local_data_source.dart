import '../models/counter_model.dart';

abstract class CounterLocalDataSource {
  Future<CounterModel> getLastCounter();
  Future<void> cacheCounter(CounterModel counterToCache);
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  int _cachedValue = 0; // Simulated persistent local storage

  @override
  Future<CounterModel> getLastCounter() {
    return Future.value(CounterModel(value: _cachedValue));
  }

  @override
  Future<void> cacheCounter(CounterModel counterToCache) {
    _cachedValue = counterToCache.value;
    return Future.value();
  }
}
