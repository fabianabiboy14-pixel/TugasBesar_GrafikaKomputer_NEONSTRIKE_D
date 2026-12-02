class Player {
  float x, y;
  float targetX, targetY;
  float speed = 8;
  int hp = 3;
  
  Player(float px, float py) {
    x = targetX = px;
    y = targetY = py;
  }
  
  void reset(float px, float py) {
    x = targetX = px;
    y = targetY = py;
    hp = 3;
  }
  
  void gerak() {
    if (atas) targetY -= speed;
    if (bawah) targetY += speed;
    if (kiri) targetX -= speed;
    if (kanan) targetX += speed;
    
    targetX = constrain(targetX, 30, width - 30);
    targetY = constrain(targetY, 30, height - 30);
    
    x = lerp(x, targetX, 0.2);
    y = lerp(y, targetY, 0.2);
  }
  
  void tampil() {
    if (imgPlayer != null) {
      image(imgPlayer, x, y);
    } else {
      fill(0, 255, 255);
      rect(x, y, 60, 60);
    }
  }
}
