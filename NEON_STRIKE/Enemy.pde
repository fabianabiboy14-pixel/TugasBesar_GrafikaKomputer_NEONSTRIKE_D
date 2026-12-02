class Enemy {
  float x, y;
  float speed;
  
  Enemy(float ex, float ey, int lvl) {
    x = ex;
    y = ey;
    speed = random(3, 5) + (lvl * 0.6);
  }
  
  void gerak() {
    y += speed;
  }
  
  void tampil() {
    if (imgEnemy != null) {
      image(imgEnemy, x, y);
    } else {
      fill(255, 0, 100);
      rect(x, y, 50, 50);
    }
  }
}
