class ParallaxLayer {
  PImage img;
  float scrollY = 0;
  float speed;
  float[] awanX = new float[6];
  float[] awanY = new float[6];
  float[] bintangX = new float[25];
  float[] bintangY = new float[25];
  
  ParallaxLayer(String namaFile, float kecepatan) {
    speed = kecepatan;
    img = loadImage(namaFile);
    if (img != null) {
      img.resize(width, height);
    }
    
    for (int i = 0; i < awanX.length; i++) {
      awanX[i] = random(width);
      awanY[i] = random(height);
    }
    
    for (int i = 0; i < bintangX.length; i++) {
      bintangX[i] = random(width);
      bintangY[i] = random(height);
    }
  }
  
  void updateDanTampil(int stage, color warnaLayer) {
    scrollY += speed;
    if (scrollY >= height) {
      scrollY = 0;
    }
    
    if (img != null) {
      tint(warnaLayer);
      image(img, width / 2, scrollY + height / 2);
      image(img, width / 2, scrollY - height / 2);
      noTint();
    } else {
      if (stage < 3) {
        fill(red(warnaLayer), green(warnaLayer), blue(warnaLayer), map(speed, 1, 5, 110, 210));
        float skala = map(speed, 1, 5, 0.7, 1.4);
        for (int i = 0; i < awanX.length; i++) {
          awanY[i] += speed;
          if (awanY[i] > height + 80) {
            awanY[i] = -80;
            awanX[i] = random(width);
          }
          gambarAwan(awanX[i], awanY[i], skala);
        }
      } else {
        fill(red(warnaLayer), green(warnaLayer), blue(warnaLayer), map(speed, 1, 5, 90, 240));
        float ukuran = map(speed, 1, 5, 2, 5);
        for (int i = 0; i < bintangX.length; i++) {
          bintangY[i] += speed;
          if (bintangY[i] > height) {
            bintangY[i] = 0;
            bintangX[i] = random(width);
          }
          circle(bintangX[i], bintangY[i], ukuran);
        }
      }
    }
  }
  
  void gambarAwan(float x, float y, float s) {
    ellipse(x, y, 110 * s, 55 * s);
    ellipse(x - 35 * s, y + 8 * s, 75 * s, 42 * s);
    ellipse(x + 35 * s, y + 8 * s, 75 * s, 42 * s);
    ellipse(x - 15 * s, y - 15 * s, 65 * s, 45 * s);
    ellipse(x + 20 * s, y - 12 * s, 60 * s, 40 * s);
  }
}
