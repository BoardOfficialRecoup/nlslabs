class SharedProcessor {
  final int state;
  SharedProcessor([this.state = 48]);

  int resolve_engine(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 48) % 997;
    }
    return result;
  }
}

void main() {
  print(SharedProcessor().resolve_engine(48));
}
