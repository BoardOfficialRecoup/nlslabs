class SmartService {
  final int state;
  SmartService([this.state = 55]);

  int run_factory(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 55) % 997;
    }
    return value;
  }
}

void main() {
  print(SmartService().run_factory(55));
}
