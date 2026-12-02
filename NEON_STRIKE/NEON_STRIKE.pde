Player p;
ArrayList<Bullet> peluru;
ArrayList<Enemy> musuh;
ParallaxLayer bgJauh, bgTengah, bgDekat;
PImage imgPlayer, imgEnemy, imgBullet;
int skor = 0;
int level = 1;
int stage = 1;
int prevStage = 1;
int stageBannerTimer = 0;
int state = 0;
int glitchTimer = 0;
boolean atas, bawah, kiri, kanan;
color currentSky, targetSky;
color currentCloud, targetCloud;
color currentHud, targetHud;

void setup() {
  size(900, 600);
  rectMode(CENTER);
  imageMode(CENTER);
  noStroke();
  
  bgJauh = new ParallaxLayer("bg_jauh.png", 1.0);
  bgTengah = new ParallaxLayer("bg_tengah.png", 2.5);
  bgDekat = new ParallaxLayer("bg_dekat.png", 4.5);
  
  imgPlayer = loadImage("pesawatku.png");
  imgEnemy = loadImage("pesawatenemy.png");
  imgBullet = loadImage("peluru.png");
  
  if (imgPlayer != null) imgPlayer.resize(60, 60);
  if (imgEnemy != null) imgEnemy.resize(75, 75);
  if (imgBullet != null) imgBullet.resize(12, 28);
  
  p = new Player(width / 2, height - 80);
  peluru = new ArrayList<Bullet>();
  musuh = new ArrayList<Enemy>();
  
  currentSky = targetSky = color(75, 160, 245);
  currentCloud = targetCloud = color(255, 255, 255);
  currentHud = targetHud = color(15, 40, 90);
}

void draw() {
  if (state == 0) {
    background(75, 160, 245);
    bgJauh.updateDanTampil(1, color(255, 255, 255));
    bgTengah.updateDanTampil(1, color(255, 255, 255));
    bgDekat.updateDanTampil(1, color(255, 255, 255));
    
    fill(15, 40, 90);
    textAlign(CENTER, CENTER);
    textSize(40);
    text("NEON STRIKE", width / 2, height / 2 - 40);
    fill(255);
    textSize(20);
    text("Tekan SPASI untuk Mulai", width / 2, height / 2 + 30);
  } 
  else if (state == 1) {
    level = 1 + (skor / 100);
    stage = constrain(level, 1, 3);
    
    if (stage != prevStage) {
      stageBannerTimer = 120;
      prevStage = stage;
    }
    
    if (stage == 1) {
      targetSky = color(75, 160, 245);
      targetCloud = color(255, 255, 255);
      targetHud = color(15, 40, 90);
    } else if (stage == 2) {
      targetSky = color(230, 100, 75);
      targetCloud = color(255, 190, 145);
      targetHud = color(255, 255, 255);
    } else {
      targetSky = color(12, 16, 38);
      targetCloud = color(180, 220, 255);
      targetHud = color(0, 255, 255);
    }
    
    currentSky = lerpColor(currentSky, targetSky, 0.03);
    currentCloud = lerpColor(currentCloud, targetCloud, 0.03);
    currentHud = lerpColor(currentHud, targetHud, 0.05);
    
    background(currentSky);
    bgJauh.updateDanTampil(stage, currentCloud);
    bgTengah.updateDanTampil(stage, currentCloud);
    bgDekat.updateDanTampil(stage, currentCloud);
    
    int jedaSpawn = max(20, 60 - (level * 5));
    
    if (frameCount % jedaSpawn == 0) {
      musuh.add(new Enemy(random(50, width - 50), -50, level));
    }
    
    p.gerak();
    p.tampil();
    
    for (int i = peluru.size() - 1; i >= 0; i--) {
      Bullet b = peluru.get(i);
      b.gerak();
      b.tampil();
      if (b.y < -20) peluru.remove(i);
    }
    
    for (int i = musuh.size() - 1; i >= 0; i--) {
      Enemy e = musuh.get(i);
      e.gerak();
      e.tampil();
      
      if (e.y > height + 50) {
        musuh.remove(i);
        continue;
      }
      
      if (dist(p.x, p.y, e.x, e.y) < 45) {
        musuh.remove(i);
        p.hp -= 1;
        glitchTimer = 15;
        if (p.hp <= 0) {
          state = 2;
        }
        continue;
      }
      
      for (int j = peluru.size() - 1; j >= 0; j--) {
        Bullet b = peluru.get(j);
        if (dist(e.x, e.y, b.x, b.y) < 32) {
          musuh.remove(i);
          peluru.remove(j);
          skor += 10;
          break;
        }
      }
    }
    
    if (glitchTimer > 0) {
      efekGlitch();
      glitchTimer--;
    }
    
    if (stageBannerTimer > 0) {
      float alphaBanner = map(stageBannerTimer, 0, 120, 0, 255);
      fill(red(currentHud), green(currentHud), blue(currentHud), alphaBanner);
      textAlign(CENTER, CENTER);
      textSize(28);
      if (stage == 2) text("STAGE 2: SUNSET ZONE", width / 2, 70);
      if (stage == 3) text("STAGE 3: DEEP SPACE", width / 2, 70);
      stageBannerTimer--;
    }
    
    fill(currentHud);
    textAlign(LEFT, TOP);
    textSize(20);
    text("Skor: " + skor, 20, 20);
    text("HP: " + p.hp, 20, 50);
    text("Stage: " + stage + " (Lv." + level + ")", 20, 80);
  } 
  else if (state == 2) {
    background(120, 0, 30);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(42);
    text("SYSTEM CORRUPTED", width / 2, height / 2 - 40);
    textSize(24);
    text("Skor Akhir: " + skor, width / 2, height / 2 + 15);
    textSize(18);
    text("Tekan R untuk Kembali ke Menu", width / 2, height / 2 + 65);
  }
}

void efekGlitch() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    if (random(1) < 0.15) {
      int geser = int(random(-25, 25));
      int targetIdx = constrain(i + geser, 0, pixels.length - 1);
      pixels[i] = pixels[targetIdx];
    }
    if (random(1) < 0.04) {
      pixels[i] = color(255, 0, 120);
    }
  }
  updatePixels();
}

void keyPressed() {
  if (state == 0 && key == ' ') {
    state = 1;
    skor = 0;
    level = 1;
    stage = 1;
    prevStage = 1;
    stageBannerTimer = 0;
    glitchTimer = 0;
    currentSky = targetSky = color(75, 160, 245);
    currentCloud = targetCloud = color(255, 255, 255);
    currentHud = targetHud = color(15, 40, 90);
    p.reset(width / 2, height - 80);
    peluru.clear();
    musuh.clear();
    atas = bawah = kiri = kanan = false;
  }
  
  if (state == 2 && (key == 'r' || key == 'R')) {
    state = 0;
  }
  
  if (state == 1) {
    if (key == 'w' || key == 'W' || keyCode == UP) atas = true;
    if (key == 's' || key == 'S' || keyCode == DOWN) bawah = true;
    if (key == 'a' || key == 'A' || keyCode == LEFT) kiri = true;
    if (key == 'd' || key == 'D' || keyCode == RIGHT) kanan = true;
    
    if (key == ' ') {
      peluru.add(new Bullet(p.x, p.y - 30));
    }
  }
}

void keyReleased() {
  if (key == 'w' || key == 'W' || keyCode == UP) atas = false;
  if (key == 's' || key == 'S' || keyCode == DOWN) bawah = false;
  if (key == 'a' || key == 'A' || keyCode == LEFT) kiri = false;
  if (key == 'd' || key == 'D' || keyCode == RIGHT) kanan = false;
}
