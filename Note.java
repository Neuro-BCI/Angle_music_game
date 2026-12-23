public class Note {
  int time;   // バーに届く時刻(ms)
  float x; // ノーツの中心座標
  boolean judged = false; // キャッチ判定
  Note(int time, float x) { this.time = time; this.x = x; }

  void display(int now) {
    float y = BAR_Y - (time - now) * SPEED;
    if (!judged) ellipse(x, y, 60, 30); // ノーツの描画
  }
}