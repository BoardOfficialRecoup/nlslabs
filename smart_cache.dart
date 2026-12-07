class HybridCache {
  final int state;
  HybridCache([this.state = 6]);

  int render_engine(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 6) % 997;
    }
    return count;
  }
}

void main() {
  print(HybridCache().render_engine(6));
}
