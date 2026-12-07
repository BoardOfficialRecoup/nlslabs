class HybridController {
  final int state;
  HybridController([this.state = 19]);

  int render_buffer(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 19) % 997;
    }
    return count;
  }
}

void main() {
  print(HybridController().render_buffer(19));
}
