class Bullet {
  float x, y;
  
  Bullet(float bx, float by) {
    x = bx;
    y = by;
  }
  
  void gerak() {
    y -= 12;
  }
  
  void tampil() {
    if (imgBullet != null) {
      image(imgBullet, x, y);
    } else {
      fill(220, 20, 60);
      rect(x, y, 6, 20);
    }
  }
}
