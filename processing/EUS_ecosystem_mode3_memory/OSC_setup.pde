
float bSpeed, bSpeed2, gestures, bowPos, pitch, volume, density, pressure, spare;
volatile int modeFromMax = 0;
int targetBees = 25;  // default

// Clear names for the newly trained audience controls.
volatile int audienceSpeedClass = 2;  // 1 fast/windy, 2 neutral, 3 slow/sunny
int audienceWeatherClass = 2;     // 2 neutral, 1 hot, 3 storm
int audienceHorizontalClass = 2;  // 1 left, 2 centre, 3 right
// The controller currently permitted to affect the visuals.
int activeHorizontalClass = 2;

// Existing violin pitch model remains unchanged.
int violinPitchClass = 1;

// Used to print only when a classification changes.
int previousAudienceSpeedClass = -1;
int previousAudienceWeatherClass = -1;
int previousAudienceHorizontalClass = -1;
int previousViolinPitchClass = -1;



void oscEvent(OscMessage theOscMessage) {
  if (theOscMessage.checkAddrPattern("/max/mode")) {
    if (theOscMessage.checkTypetag("i")) {
      int receivedMode = theOscMessage.get(0).intValue();
      if (receivedMode >= 1 && receivedMode <= 3) {
        modeFromMax = receivedMode;
      }
    }
    return;
  }

  if (theOscMessage.checkAddrPattern("/wek/outputs") == true) {
    if (theOscMessage.checkTypetag("ffffffffff")) {
      // Audience movement/speed class (retrained from the interface motion).
      bSpeed = theOscMessage.get(0).floatValue();
      // Legacy second output; retained for Wekinator's ten-output layout.
      bSpeed2 = theOscMessage.get(1).floatValue();
      // Audience weather class: 1 heat, 2 neutral, 3 storm.
      gestures = theOscMessage.get(2).floatValue();
      // Audience horizontal class: 1 left, 2 centre, 3 right.
      bowPos = theOscMessage.get(3).floatValue();
      // Existing violin pitch class: 1 to 4.
      pitch = theOscMessage.get(4).floatValue();
      // Existing performer amplitude output.
      volume = theOscMessage.get(5).floatValue();
      // Existing performer note-density output.
      density = theOscMessage.get(6).floatValue();
      // Existing pressure/range output.
      pressure = theOscMessage.get(7).floatValue();
      spare = theOscMessage.get(8).floatValue();

      // Convert Wekinator's float outputs into safe class numbers.
int speedClass = round(bSpeed);
audienceSpeedClass = speedClass >= 1 && speedClass <= 3 ? speedClass : 2;

audienceWeatherClass =
  constrain(round(gestures), 1, 3);

audienceHorizontalClass =
  constrain(round(bowPos), 1, 3);

violinPitchClass =
  constrain(round(pitch), 1, 4);

// Print only when one of the classifications changes.
if (
  audienceSpeedClass != previousAudienceSpeedClass ||
  audienceWeatherClass != previousAudienceWeatherClass ||
  audienceHorizontalClass != previousAudienceHorizontalClass ||
  violinPitchClass != previousViolinPitchClass
) {
  println(
    "audience speed=" + audienceSpeedClass +
    " weather=" + audienceWeatherClass +
    " horizontal=" + audienceHorizontalClass +
    " | violin pitch=" + violinPitchClass +
    " | Max mode=" + modeFromMax
  );

  previousAudienceSpeedClass = audienceSpeedClass;
  previousAudienceWeatherClass = audienceWeatherClass;
  previousAudienceHorizontalClass = audienceHorizontalClass;
  previousViolinPitchClass = violinPitchClass;
}

      //swarm.updateHeights(pitch, flower);
      //println("bPos ;" + pitch);
      //swarm.updateHeights(violinPitchClass, flower);
       
      volume = theOscMessage.get(5).floatValue();
      float mappedValue = map(volume, 1, 5, 1, 15);
      targetBees = int(pow(mappedValue, 2));


      // Mode 3 remembers a rolling window of both performer and audience
      // behaviour. Storing the classified values makes the memory resistant
      // to small Wekinator fluctuations between classes.
      rememberValue(volumeMemory, volume);
      rememberValue(densityMemory, density);
      rememberValue(bowPosMemory, violinPitchClass);
      rememberValue(gestureMemory, audienceWeatherClass);
      rememberValue(audienceSpeedMemory, audienceSpeedClass);
      rememberValue(horizontalMemory, audienceHorizontalClass);



      // Optional: handle button 4 kill here
    }
  }

  if (theOscMessage.checkAddrPattern("/max/outputs/buttons") == true) {

    int buttonID = theOscMessage.get(0).intValue();

    println("button: " + buttonID);
      switch (buttonID) {
    case 5: // Button 3 short press is now reserved for calibration.
      useAutonomousSlider = false;
      println("Button 3: calibration control (hold for two seconds)");
      break;

    case 6: // Arduino performs calibration locally after the long hold.
      useAutonomousSlider = false;
      println("Button 3 held: Arduino calibration should be blue");
      break;


  }
}
}

void rememberValue(ArrayList<Float> memory, float value) {
  // OSC writes these memories while the animation thread reads them.
  synchronized (memory) {
    memory.add(value);
    if (memory.size() > maxMemorySize) {
      memory.remove(0);
    }
  }
}

void sendAutonomousSliderToMax() {
  if (toMax != null && oscP5 != null) {  // ✅ optional safe check
    OscMessage msg = new OscMessage("/processing/autonomousSlider");
    msg.add(autonomousSlider);  // 1, 2, or 3
    oscP5.send(msg, toMax);
  } else {
    println("❌ Cannot send autonomousSlider - OSC or toMax not ready");
  }
}
