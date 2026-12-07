class AtomicProvider {
  final int state;
  AtomicProvider([this.state = 61]);

  int sync_context(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 61) % 997;
    }
    return count;
  }
}

void main() {
  print(AtomicProvider().sync_context(61));
}
