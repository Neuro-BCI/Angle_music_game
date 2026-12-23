SerialInput input;
Bar bar;

void setup() {
  size(1000, 240);
  input = new SerialInput(this, "/dev/ttyACM0", 9600);
  bar = new Bar(200);  // バー上端のY座標
}

void draw() {
  background(245);
  input.update();
  fill(40);

  if (!input.hasValue()) {
    text("Waiting for Arduino on " + input.portName, 16, 24);
    return;
  }

  bar.update(input.value);
  bar.display();

  fill(40);
  text("A0 = " + input.value, 16, 24);
}