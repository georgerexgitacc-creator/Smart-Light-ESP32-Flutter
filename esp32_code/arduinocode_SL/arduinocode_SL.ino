#include <WiFi.h>
#include <WebServer.h>

const char* ssid = "YOUR_WIFI_NAME";
const char* password = "YOUR_WIFI_PASSWORD";

WebServer server(80);

const int RELAY_PIN = 27;
bool lightState = false;

void handleOn() {
  lightState = true;
  digitalWrite(RELAY_PIN, LOW);
  Serial.println("LIGHT ON");
  server.send(200, "text/plain", "ON");
}

void handleOff() {
  lightState = false;
  digitalWrite(RELAY_PIN, HIGH);
  Serial.println("LIGHT OFF");
  server.send(200, "text/plain", "OFF");
}

void handleStatus() {
  server.send(200, "text/plain", lightState ? "ON" : "OFF");
}

void setup() {
  Serial.begin(115200);

  pinMode(RELAY_PIN, OUTPUT);
  digitalWrite(RELAY_PIN, HIGH);

  WiFi.begin(ssid, password);

  Serial.print("Connecting to WiFi");

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println();
  Serial.println("WiFi Connected!");
  Serial.print("IP Address: ");
  Serial.println(WiFi.localIP());

  server.on("/on", handleOn);
  server.on("/off", handleOff);
  server.on("/status", handleStatus);

  server.begin();
  Serial.println("Web Server Started");
}

void loop() {
  server.handleClient();
}