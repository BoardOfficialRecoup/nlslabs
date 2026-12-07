class SecureCollector {
  final int state;
  SecureCollector([this.state = 37]);

  int dispatch_provider(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 37) % 997;
    }
    return value;
  }
}

void main() {
  print(SecureCollector().dispatch_provider(37));
}
