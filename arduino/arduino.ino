#include <PWMServo.h>
#include <SoftwareSerial.h>

SoftwareSerial bluetooth(2, 3);   // RX, TX
PWMServo chwytakServo;

const int servoPin = 10;
const int pinLeda = 13;

// Zakres pracy serwa
const int KAT_ZAMKNIETY = 45;
const int KAT_OTWARTY   = 120;

// Srednie rozstawy z 5 pomiarow (mm) i odpowiadajace im katy serwa.
const float ZMIERZONE_SZEROKOSCI[] = {52.0, 57.42, 62.92, 67.04, 71.94};
const int KATY_DLA_SZEROKOSCI[] = {45, 66, 86, 101, 120};
const int LICZBA_PUNKTOW_KALIBRACJI = 5;

// Po włączeniu chwytak ma rozpocząć od pozycji maksymalnie zamkniętej.
int aktualnyKat = KAT_ZAMKNIETY;
float szerokoscPrzedmiotu = 52.0;

void wyslijWiadomosc(String tekst) {
  Serial.println(tekst);
  bluetooth.println(tekst);
}

void wypiszMenu() {
  wyslijWiadomosc("--- Chwytak ---");
  wyslijWiadomosc("ZERO");
  wyslijWiadomosc("WIDTH 65");
  wyslijWiadomosc("GRAB");
  wyslijWiadomosc("GRAB 65");
  wyslijWiadomosc("RELEASE");
  wyslijWiadomosc("STATUS");
  wyslijWiadomosc("----------------");
}

void ustawKat(int nowyKat) {
  if (nowyKat > KAT_OTWARTY) nowyKat = KAT_OTWARTY;
  if (nowyKat < KAT_ZAMKNIETY) nowyKat = KAT_ZAMKNIETY;

  digitalWrite(pinLeda, HIGH);

  if (aktualnyKat < nowyKat) {
    for (int i = aktualnyKat; i <= nowyKat; i++) {
      chwytakServo.write(i);
      delay(10);
    }
  } else {
    for (int i = aktualnyKat; i >= nowyKat; i--) {
      chwytakServo.write(i);
      delay(10);
    }
  }

  aktualnyKat = nowyKat;

  digitalWrite(pinLeda, LOW);
}

int szerokoscNaKat(float szerokoscMm) {
  if (szerokoscMm <= ZMIERZONE_SZEROKOSCI[0]) {
    return KATY_DLA_SZEROKOSCI[0];
  }

  int ostatniPunkt = LICZBA_PUNKTOW_KALIBRACJI - 1;
  if (szerokoscMm >= ZMIERZONE_SZEROKOSCI[ostatniPunkt]) {
    return KATY_DLA_SZEROKOSCI[ostatniPunkt];
  }

  for (int i = 1; i < LICZBA_PUNKTOW_KALIBRACJI; i++) {
    if (szerokoscMm <= ZMIERZONE_SZEROKOSCI[i]) {
      float udzial = (szerokoscMm - ZMIERZONE_SZEROKOSCI[i - 1]) /
                     (ZMIERZONE_SZEROKOSCI[i] - ZMIERZONE_SZEROKOSCI[i - 1]);
      float kat = KATY_DLA_SZEROKOSCI[i - 1] +
                  udzial * (KATY_DLA_SZEROKOSCI[i] - KATY_DLA_SZEROKOSCI[i - 1]);
      return round(kat);
    }
  }

  return KATY_DLA_SZEROKOSCI[ostatniPunkt];
}

void zero() {
  ustawKat(KAT_OTWARTY);
  wyslijWiadomosc("OK ZERO -> 72 mm");
}

void releaseObject() {
  int nowyKat = aktualnyKat + 40;
  if (nowyKat > KAT_OTWARTY) nowyKat = KAT_OTWARTY;

  ustawKat(nowyKat);
  wyslijWiadomosc("OK RELEASE -> " + String(aktualnyKat));
}

void setWidth(float szerokoscMm) {
  szerokoscPrzedmiotu = szerokoscMm;
  wyslijWiadomosc("OK WIDTH = " + String(szerokoscPrzedmiotu, 1) + " mm");
}

void grab(float szerokoscMm) {
  szerokoscPrzedmiotu = szerokoscMm;

  int docelowyKat = szerokoscNaKat(szerokoscPrzedmiotu);
  ustawKat(docelowyKat);

  wyslijWiadomosc("OK GRAB target=" + String(szerokoscPrzedmiotu, 1) +
                  " angle=" + String(aktualnyKat));
}

void status() {
  wyslijWiadomosc("STATUS angle=" + String(aktualnyKat) +
                  " width=" + String(szerokoscPrzedmiotu, 1));
}

float pobierzLiczbeZKomendy(String komenda) {
  komenda.trim();

  int spacja = komenda.indexOf(' ');
  if (spacja < 0) spacja = komenda.indexOf('=');
  if (spacja < 0) return NAN;

  String liczba = komenda.substring(spacja + 1);
  liczba.trim();
  return liczba.toFloat();
}

void obsluzKomende(String komenda) {
  komenda.trim();
  if (komenda.length() == 0) return;

  String upper = komenda;
  upper.toUpperCase();

  if (upper == "ZERO") {
    zero();
  }
  else if (upper == "RELEASE") {
    releaseObject();
  }
  else if (upper == "STATUS") {
    status();
  }
  else if (upper.startsWith("WIDTH")) {
    float w = pobierzLiczbeZKomendy(komenda);
    if (isnan(w)) {
      wyslijWiadomosc("ERR WIDTH requires number, e.g. WIDTH 65");
      return;
    }
    setWidth(w);
  }
  else if (upper.startsWith("GRAB")) {
    float w = pobierzLiczbeZKomendy(komenda);
    if (isnan(w)) {
      grab(szerokoscPrzedmiotu);   // użyj zapisanej szerokości
    } else {
      grab(w);                     // ustaw i od razu chwyć
    }
  }
  else {
    wyslijWiadomosc("ERR Unknown command");
  }
}

void setup() {
  Serial.begin(9600);
  bluetooth.begin(9600);

  pinMode(pinLeda, OUTPUT);
  digitalWrite(pinLeda, LOW);

  chwytakServo.attach(servoPin);
  aktualnyKat = KAT_ZAMKNIETY;
  chwytakServo.write(KAT_ZAMKNIETY);

  wyslijWiadomosc("POWER ON");
  wyslijWiadomosc("READY");
  wypiszMenu();
  status();
}

void loop() {
  String komenda = "";

  if (bluetooth.available() > 0) {
    komenda = bluetooth.readStringUntil('\n');
    if (komenda.length() > 0) {
      wyslijWiadomosc("BT CMD: " + komenda);
      obsluzKomende(komenda);
    }
  }
  else if (Serial.available() > 0) {
    komenda = Serial.readStringUntil('\n');
    if (komenda.length() > 0) {
      wyslijWiadomosc("USB CMD: " + komenda);
      obsluzKomende(komenda);
    }
  }
}