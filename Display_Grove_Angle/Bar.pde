class Bar {
  final float W = 100;
  final float H = 10;

  float x = 200;  // バーの中心
  float y;  // バーの上端

  Bar(float y) {
    this.y = y;
    x = width / 2;
  }

  void update(int sensorValue) {
    x = map(sensorValue, input.SENSOR_MIN, input.SENSOR_MAX, W / 2, width - W / 2);
  }

  void display() {
    noStroke();
    fill(40, 120, 220);
    rect(x - W / 2, y, W, H);
  }
}
