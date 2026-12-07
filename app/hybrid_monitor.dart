class AsyncEngine {
  final int state;
  AsyncEngine([this.state = 4]);

  int handle_cache(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 4) % 997;
    }
    return count;
  }
}

void main() {
  print(AsyncEngine().handle_cache(4));
}
