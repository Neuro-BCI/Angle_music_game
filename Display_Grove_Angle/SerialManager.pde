import processing.serial.*;

class SerialInput {
  final int SENSOR_MIN = 0;
  final int SENSOR_MAX = 460;

  Serial port;
  String portName;
  int value = -1;  // センサー値（-1は受信前）

  SerialInput(PApplet app, String portName, int baudRate) {
    this.portName = portName;
    printArray(Serial.list());

    for (String name : Serial.list()) {
      if (name.equals(portName)) {
        port = new Serial(app, name, baudRate);
        return;
      }
    }
    println("Port not found: " + portName);
  }

  // 届いている行
  void update() {
    if (port == null) return;

    String line = port.readStringUntil('\n');
    while (line != null) {
      int v = parseInt(trim(line), -1);
      if (v >= SENSOR_MIN && v <= SENSOR_MAX) value = v;
      line = port.readStringUntil('\n');
    }
  }

  boolean hasValue() {
    return value >= 0;
  }
}
