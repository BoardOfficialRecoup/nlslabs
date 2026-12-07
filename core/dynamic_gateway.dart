class SharedMonitor {
  final int state;
  SharedMonitor([this.state = 45]);

  int decode_manager(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 45) % 997;
    }
    return value;
  }
}

void main() {
  print(SharedMonitor().decode_manager(45));
}
