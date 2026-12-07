
import oscP5.*;
import netP5.*;

import java.util.ArrayList;
import java.util.List;

boolean useAutonomousSlider = false;
int autonomousSlider = 1;
int finalSlider = 0;  // The mode received from Max for this frame.


int lastDisplayedMode = 0;
int modeEnteredAt = 0;
final int modeTwoPromptDuration = 6000;  // milliseconds

int lastSentSlider = -1; // 🧠 tracks the last sent slider value


PImage grass;


OscP5 oscP5;
//NetAddress dest;
NetAddress toMax;


ArrayList<Float> volumeMemory = new ArrayList<Float>();
int gestureState = 0;
ArrayList<Float> gestureMemory = new ArrayList<Float>();
ArrayList<Float> audienceSpeedMemory = new ArrayList<Float>();
ArrayList<Float> horizontalMemory = new ArrayList<Float>();

// Wekinator is currently sending roughly 30 messages per second, so 300
// samples gives Mode 3 approximately ten seconds of recent behaviour.
int maxMemorySize = 300;
PVector currentBG = new PVector(30, 40, 70);
color targetBG;
ArrayList<Float> densityMemory = new ArrayList<Float>();

// Historical name retained so the rest of the sketch remains compatible.
// This contains violin pitch classes, not the audience's bow position.
ArrayList<Float> bowPosMemory = new ArrayList<Float>();

Flower[] flower;
Flowers flowers;
Swarm swarm;

ArrayList<Flowers> flowerList = new ArrayList<Flowers>();

PVector currentTint = new PVector(200, 220, 255);
color targetTint;
float currentTintAlpha = 180;
float targetTintAlpha = 180;
float alphaPulse = 0;  // dynamic part


int targetFPS = 60;
int detailLevel = 1;


boolean flowerSparkle = false;





void setup() {
  fullScreen(P2D, 2);
  //size(600, 600);
  frameRate(30); // You can try 30 if it's still too slow

  grass = loadImage("grass.png");
  //colorMode(HSB, 360, 100, 100);
  oscP5 = new OscP5(this, 12000);
  toMax = new NetAddress("127.0.0.1", 6451);

  flower = new Flower[4];
  flower[0] = new Flower(width*0.63, height*0.18, 100, 0.4, 7);
  flower[1] = new Flower(width*0.4, height*0.4, 110, 0.9, 8);
  flower[2] = new Flower(width*0.6, height*0.60, 80, 0.5, 6);
  flower[3] = new Flower(width/2, height*0.83, 101, 0.63, 7);
  swarm = new Swarm(); // Initialize swarm
  flowers = new Flowers();


  targetBG = color(currentBG.x, currentBG.y, currentBG.z);
  targetTint = color(currentTint.x, currentTint.y, currentTint.z);

  //bee.updateDimensions(width, height);
}

void draw() {
  int previousMode = finalSlider;
   adjustDetailLevel();

  if (useAutonomousSlider) {
    updateAutonomousSlider();
    if (autonomousSlider != lastSentSlider) {
      sendAutonomousSliderToMax();
      lastSentSlider = autonomousSlider;
    }
  }
  finalSlider = modeFromMax;
  if (finalSlider != previousMode) {
    swarm.resetMotionHistory();
  }

  // Retain fractional colour values so small changes accumulate across frames.
  float colorResponse = finalSlider == 1 ? 0.06f : 0.01f;
  approachColor(currentBG, targetBG, colorResponse);
  approachColor(currentTint, targetTint, colorResponse);
  currentTintAlpha = lerp(currentTintAlpha, targetTintAlpha, colorResponse);
  float finalAlpha = constrain(currentTintAlpha + alphaPulse, 0, 255);

  background(currentBG.x, currentBG.y, currentBG.z);
  tint(currentTint.x, currentTint.y, currentTint.z, finalAlpha);
  image(grass, 0, 0, width, height);
  noTint();

  switch (finalSlider) {
  case 1:
    drawMode1();  // Live movement, tilt, and voice
    break;

  case 2:
    drawMode2();  // Shared control
    break;

  case 3:
    drawMode3();  // Visual memory and autonomous drift
    break;

  default:
    // Optional: draw idle or debug screen
    fill(255);
    textAlign(CENTER, CENTER);
    text("Waiting for Max...", width/2, height/2);
    break;
  }

  drawModeOverlay();
}

void approachColor(PVector rgb, color target, float amount) {
  rgb.set(
    lerp(rgb.x, red(target), amount),
    lerp(rgb.y, green(target), amount),
    lerp(rgb.z, blue(target), amount)
  );
}

void drawModeOverlay() {
  int now = millis();
  if (finalSlider != lastDisplayedMode) {
    lastDisplayedMode = finalSlider;
    modeEnteredAt = now;
  }
  if (finalSlider < 1 || finalSlider > 3) return;

  String label = "Mode " + finalSlider;
  String prompt = "";
  if (finalSlider == 1) {
    prompt = "Try a hum or a short shh.";
  } else if (finalSlider == 2 && now - modeEnteredAt < modeTwoPromptDuration) {
    prompt = "Make a sound, then leave space for a reply.";
  }

  pushStyle();
  float margin = max(24, height * 0.035f);
  float padding = 12;
  float labelSize = max(26, height * 0.028f);
  float promptSize = max(18, height * 0.019f);
  float labelHeight = labelSize * 1.25f;
  boolean hasPrompt = !prompt.isEmpty();

  textAlign(LEFT, TOP);
  textSize(labelSize);
  float panelWidth = textWidth(label);
  float panelHeight = labelHeight;
  if (hasPrompt) {
    textSize(promptSize);
    panelWidth = max(panelWidth, textWidth(prompt));
    panelHeight += promptSize * 1.25f;
  }

  rectMode(CORNER);
  noStroke();
  fill(0, 182);
  rect(margin, margin, panelWidth + 2 * padding, panelHeight + 2 * padding, 5);

  fill(255);
  textSize(labelSize);
  text(label, margin + padding, margin + padding);
  if (hasPrompt) {
    textSize(promptSize);
    text(prompt, margin + padding, margin + padding + labelHeight);
  }
  popStyle();
}

void adjustDetailLevel() {
    float currentFPS = frameRate;
    if (currentFPS >= targetFPS - 5) {
        detailLevel = 1; // High Detail
    } else if (currentFPS >= targetFPS / 2) {
        detailLevel = 2; // Medium Detail
    } else {
        detailLevel = 3; // Low Detail
    }
}
