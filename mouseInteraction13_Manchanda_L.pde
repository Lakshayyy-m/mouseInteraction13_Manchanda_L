PImage backgroundImg;
float[] fishX = new float[5];
float[] fishY = new float[5];
float[] fishSpeed = new float[5];
color[] fishColors = new color[5];

void setup() {
  size(800, 600);
  
  backgroundImg = createImage(800, 600, RGB);
  backgroundImg.loadPixels();
  for (int i = 0; i < backgroundImg.pixels.length; i++) {
    int y = i / 800;
    backgroundImg.pixels[i] = color(0, 50 + y/8, 100 + y/6);
  }
  backgroundImg.updatePixels();
  
  for (int i = 0; i < fishX.length; i++) {
    fishX[i] = random(width);
    fishY[i] = random(100, height - 100);
    fishSpeed[i] = random(0.5, 2);
    fishColors[i] = color(random(150, 255), random(100, 200), random(50, 150));
  }
}

void draw() {
  image(backgroundImg, 0, 0);
  
  drawSeaweed();
  drawCoral();
  
  for (int i = 0; i < fishX.length; i++) {
    updateFish(i);
    drawFish(fishX[i], fishY[i], fishColors[i]);
  }
  
  drawBubbles();
  
  if (mousePressed) {
    drawMagicalParticles();
  }
  
  fill(255, 255, 255, 200);
  textSize(14);
  text("Move mouse to attract fish | Click to create magic particles", 10, 20);
}

void drawFish(float x, float y, color c) {
  pushMatrix();
  translate(x, y);
  
  fill(c);
  stroke(0, 100);
  strokeWeight(2);
  ellipse(0, 0, 50, 30);
  
  fill(red(c) - 30, green(c) - 30, blue(c) - 30);
  triangle(-25, 0, -40, -15, -40, 15);
  
  fill(255);
  circle(15, -5, 8);
  fill(0);
  circle(16, -5, 4);
  
  fill(red(c) - 20, green(c) - 20, blue(c) - 20, 150);
  triangle(0, 15, -10, 25, 5, 20);
  
  popMatrix();
}

void updateFish(int index) {
  float targetX = mouseX;
  float targetY = mouseY;
  
  float distance = dist(fishX[index], fishY[index], targetX, targetY);
  
  if (distance < 200) {
    fishX[index] += (targetX - fishX[index]) * 0.02 * fishSpeed[index];
    fishY[index] += (targetY - fishY[index]) * 0.02 * fishSpeed[index];
  } else {
    fishX[index] += random(-2, 2) * fishSpeed[index];
    fishY[index] += random(-1, 1) * fishSpeed[index];
  }
  
  if (fishX[index] < 0) fishX[index] = width;
  if (fishX[index] > width) fishX[index] = 0;
  if (fishY[index] < 50) fishY[index] = 50;
  if (fishY[index] > height - 50) fishY[index] = height - 50;
}

void drawMagicalParticles() {
  for (int i = 0; i < 10; i++) {
    float angle = random(TWO_PI);
    float radius = random(20, 60);
    float px = mouseX + cos(angle) * radius;
    float py = mouseY + sin(angle) * radius;
    
    fill(random(150, 255), random(100, 255), random(200, 255), random(100, 200));
    noStroke();
    
    float size = random(5, 15);
    circle(px, py, size);
    
    stroke(255, 255, 255, 150);
    strokeWeight(1);
    line(px - size/2, py, px + size/2, py);
    line(px, py - size/2, px, py + size/2);
  }
}

void drawSeaweed() {
  stroke(34, 139, 34);
  strokeWeight(3);
  noFill();
  
  for (int i = 0; i < 10; i++) {
    float x = i * 80 + 40;
    float sway = sin(frameCount * 0.05 + i) * 10;
    
    beginShape();
    curveVertex(x, height);
    curveVertex(x, height);
    curveVertex(x + sway, height - 100);
    curveVertex(x + sway * 1.5, height - 200);
    curveVertex(x + sway * 2, height - 300);
    curveVertex(x + sway * 2, height - 300);
    endShape();
  }
}

void drawCoral() {
  for (int i = 0; i < 6; i++) {
    float x = i * 140 + 50;
    float y = height - 80;
    
    if (i % 2 == 0) {
      fill(255, 100, 180, 200);
      stroke(200, 50, 130);
      strokeWeight(2);
      for (int j = 0; j < 3; j++) {
        circle(x + j * 15, y, 20 + j * 5);
      }
    } else {
      fill(180, 100, 255, 200);
      stroke(130, 50, 200);
      strokeWeight(2);
      
      rect(x - 2, y, 4, 40);
      
      for (int j = 0; j < 5; j++) {
        pushMatrix();
        translate(x, y);
        rotate(radians(-60 + j * 30));
        rect(0, 0, 3, 30);
        popMatrix();
      }
    }
  }
}

void drawBubbles() {
  noStroke();
  
  for (int i = 0; i < 15; i++) {
    float bubbleX = (i * 60) % width;
    float bubbleY = height - ((frameCount * (i % 3 + 1)) % height);
    
    float distToMouse = dist(bubbleX, bubbleY, mouseX, mouseY);
    float bubbleSize;
    
    if (distToMouse < 100) {
      bubbleSize = random(15, 30);
      fill(200, 230, 255, 150);
    } else {
      bubbleSize = random(5, 15);
      fill(150, 200, 255, 100);
    }
    
    circle(bubbleX, bubbleY, bubbleSize);
    
    fill(255, 255, 255, 80);
    circle(bubbleX - bubbleSize/4, bubbleY - bubbleSize/4, bubbleSize/3);
  }
}
