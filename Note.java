public class Note {
  int time;   // バーに届く時刻(ms)

  float x; // ノーツの中心座標
  float y = 0;
  
  boolean judged = false; // キャッチ判定

  Note(int time, float x) { // 落ちはじめの時間
    this.time = time; 
    this.x = x; 
    }

  void display(int now, float SPEED, float NOTE_Y) { // 現在秒，速度，バーの位置
    float y = NOTE_Y - (time - now) * SPEED;
    if (!judged) ellipse(x, y, 60, 30); // ノーツの描画
  }
}