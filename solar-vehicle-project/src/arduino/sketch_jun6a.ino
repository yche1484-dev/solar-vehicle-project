#include <Wire.h>
#include "Adafruit_TCS34725.h"

// -------------------- HC-SR04 pins --------------------
const int trigPin = 9;
const int echoPin = 8;

// -------------------- L293D motor pins --------------------
const int enPin = 5;   // EN1 (PWM)
const int in1Pin = 6;  // IN1
const int in2Pin = 7;  // IN2

// -------------------- Settings --------------------
const int motorSpeed = 200;             // 0 to 255
const float stopDistanceCm = 15.0;      // stop motor if object is closer
const float redMinThreshold = 100.0;    // Scale is now 0-255! Adjust as needed.

// -------------------- TCS34725 --------------------
Adafruit_TCS34725 tcs = Adafruit_TCS34725(
  TCS34725_INTEGRATIONTIME_50MS, 
  TCS34725_GAIN_4X
);
bool tcsOK = false;

// -------------------- Read HC-SR04 distance --------------------
float readDistanceCM() {
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);
  long duration = pulseIn(echoPin, HIGH, 30000); // 30 ms timeout
  if (duration == 0) {
    return -1; // no reading
  }
  return duration * 0.0343 / 2.0;
}

// -------------------- Motor control --------------------
void motorRun() {
  digitalWrite(in1Pin, HIGH);
  digitalWrite(in2Pin, LOW);
  analogWrite(enPin, motorSpeed);
}

void motorStop() {
  analogWrite(enPin, 0);
  digitalWrite(in1Pin, LOW);
  digitalWrite(in2Pin, LOW);
}

void setup() {
  Serial.begin(9600);
  // Set up Ultrasonic pins
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
  // Set up Motor pins
  pinMode(enPin, OUTPUT);
  pinMode(in1Pin, OUTPUT);
  pinMode(in2Pin, OUTPUT);
  // Ensure motor is stopped on boot
  motorStop();
  // Initialize I2C and Color Sensor
  Wire.begin();
  tcsOK = tcs.begin();
  if (tcsOK) {
    Serial.println("TCS34725 found.");
  } else {
    Serial.println("TCS34725 not found. Continuing with HC-SR04 only.");
  }
  Serial.println("System ready.");
}

void loop() {
  // 1. Get Distance
  float distance = readDistanceCM();
  // 2. Get Color
  float red = 0, green = 0, blue = 0;
  
  if (tcsOK) {
    // Logic from the Adafruit ColorView sketch:
    tcs.setInterrupt(false);  // Turn ON the white LED
    delay(60);                // Wait for sensor to read
    tcs.getRGB(&red, &green, &blue); // Grab the 0-255 values
    tcs.setInterrupt(true);   // Turn OFF the white LED
  }
  bool objectNear = false;
  bool redLightFound = false;
  // Main proximity check from HC-SR04
  if (distance > 0 && distance <= stopDistanceCm) {
    objectNear = true;
  }
  // Check from TCS34725 for RED target
  // Red must be greater than Green AND Blue, and higher than the minimum threshold
  if (tcsOK && (red > green) && (red > blue) && (red > redMinThreshold)) {
    redLightFound = true;
  }
  // 3. Motor control logic
  if (objectNear || redLightFound) {
    motorStop();
    if (redLightFound) {
      Serial.println("RED detected -> MOTOR STOP");
    } else {
      Serial.println("Obstacle detected -> MOTOR STOP");
    }
  } else {
    motorRun();
    Serial.println("Path clear -> MOTOR RUN");
  }
  // 4. Debug output
  Serial.print("Distance: ");
  Serial.print(distance);
  Serial.print(" cm | ");
  if (tcsOK) {
    Serial.print("R: ");
    Serial.print(int(red));
    Serial.print("  G: ");
    Serial.print(int(green));
    Serial.print("  B: ");
    Serial.print(int(blue));
  }
  Serial.println();
  
  // Brief delay for stability
  delay(100);
}