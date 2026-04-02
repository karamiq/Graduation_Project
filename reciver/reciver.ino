#include <WiFi.h>
#include <PubSubClient.h>
#include <ArduinoJson.h>

// ================= USB SERIAL (ESP32-S3) =================
#define USE_USB_SERIAL true

// -------- WIFI --------
const char *ssid = "Meow";
const char *password = "07709590600";

// -------- MQTT --------
const char *mqtt_server = "192.168.0.207";
const int mqtt_port = 1883;
const char *topic = "device/xy";

WiFiClient espClient;
PubSubClient client(espClient);

// -------- L298N PINS (ESP32-S3 SAFE) --------
#define IN1  5
#define IN2  6
#define IN3  7
#define IN4  8
#define ENA  9    // PWM
#define ENB  10   // PWM

// -------- PWM CONFIG (ESP32-S3) --------
#define PWM_FREQ 1000
#define PWM_RES 8

// ================= MOTOR SETUP =================
void setupMotors() {
  Serial.println("[MOTOR] Initializing...");

  pinMode(IN1, OUTPUT);
  pinMode(IN2, OUTPUT);
  pinMode(IN3, OUTPUT);
  pinMode(IN4, OUTPUT);

  // ESP32-S3 PWM (Core 3.x)
  ledcAttach(ENA, PWM_FREQ, PWM_RES);
  ledcAttach(ENB, PWM_FREQ, PWM_RES);

  ledcWrite(ENA, 200);
  ledcWrite(ENB, 200);

  stopMotors();
  Serial.println("[MOTOR] Ready");
}

void stopMotors() {
  digitalWrite(IN1, LOW);
  digitalWrite(IN2, LOW);
  digitalWrite(IN3, LOW);
  digitalWrite(IN4, LOW);
}

// ================= MOTOR CONTROL =================
void moveMotor(int x, int y) {
  int moveSpeed = 200;

  if(x == 0) {
      if (y == 0) {
      Serial.println("[MOTOR] STOP");
      stopMotors();
      return;
    }

    ledcWrite(ENA, moveSpeed);
    ledcWrite(ENB, moveSpeed);

    if (y > 0) {
      Serial.println("[MOTOR] FORWARD");
      digitalWrite(IN1, HIGH);
      digitalWrite(IN2, LOW);
      digitalWrite(IN3, HIGH);
      digitalWrite(IN4, LOW);
    } else {
      Serial.println("[MOTOR] BACKWARD");
      digitalWrite(IN1, LOW);
      digitalWrite(IN2, HIGH);
      digitalWrite(IN3, LOW);
      digitalWrite(IN4, HIGH);
    } 
  } else if(x==1) {
      digitalWrite(IN1, HIGH);
      digitalWrite(IN2, LOW);
      digitalWrite(IN3, LOW);
      digitalWrite(IN4, HIGH);
    } else if (x== -1) {
      digitalWrite(IN1, LOW);
      digitalWrite(IN2, HIGH);
      digitalWrite(IN3, HIGH);
      digitalWrite(IN4, LOW);
    }
}

// ================= MQTT CALLBACK =================
void callback(char *topic, byte *payload, unsigned int length) {
  char message[length + 1];
  memcpy(message, payload, length);
  message[length] = '\0';

  StaticJsonDocument<200> doc;
  if (deserializeJson(doc, message)) {
    Serial.println("[MQTT] JSON parse error");
    return;
  }

  int x = doc["x"] | 0;
  int y = doc["y"] | 0;

  Serial.printf("[MQTT] X=%d | Y=%d\n", x, y);
  moveMotor(x, y);
}

// ================= MQTT RECONNECT =================
void reconnect() {
  while (!client.connected()) {
    Serial.print("[MQTT] Connecting... ");
    if (client.connect("ESP32S3_MOTOR")) {
      Serial.println("OK");
      client.subscribe(topic);
    } else {
      Serial.print("FAIL rc=");
      Serial.println(client.state());
      delay(2000);
    }
  }
}

// ================= SETUP =================
void setup() {
  Serial.begin(115200);
  delay(1500); // مهم للـ ESP32-S3 USB
  Serial.println("\n[ESP32-S3] Booting...");

  setupMotors();

  WiFi.begin(ssid, password);
  Serial.print("[WiFi] Connecting");

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("\n[WiFi] Connected");
  Serial.println(WiFi.localIP());

  client.setServer(mqtt_server, mqtt_port);
  client.setCallback(callback);
}

// ================= LOOP =================
void loop() {
  if (!client.connected()) {
    reconnect();
  }
  client.loop();
}
