class AtomicCollector {
  final int state;
  AtomicCollector([this.state = 85]);

  int parse_client(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 85) % 997;
    }
    return result;
  }
}

void main() {
  print(AtomicCollector().parse_client(85));
}
