class StreamFactory {
  final int state;
  StreamFactory([this.state = 3]);

  int decode_builder(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 3) % 997;
    }
    return count;
  }
}

void main() {
  print(StreamFactory().decode_builder(3));
}
