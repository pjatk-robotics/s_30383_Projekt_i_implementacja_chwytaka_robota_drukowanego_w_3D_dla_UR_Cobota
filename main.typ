#import "pjatk-template.typ": apply-pjatk-template
#show: apply-pjatk-template.with(
  language: "pl",
  thesis-type: "engineering",
  faculty: "Faculty of Computer Science",
  department: "Department of Mechanics, Computer Science and Robotics",
  specialization: "Robotics and Intelligent Autonomous Systems",
  field-of-study: "Computer Science",
  faculty-pl: "Wydział Informatyki",
  department-pl: "Katedra Mechaniki, Informatyki i Robotyki",
  specialization-pl: "Robotyka i Inteligentne Systemy Autonomiczne",
  field-of-study-pl: "Informatyka",
  authors: ("Radosław Kiełt --- s30383",),
  title: "Projekt i implementacja chwytaka robota drukowanego w 3D dla UR Cobota",
  title-pl: "Projekt i implementacja chwytaka robota drukowanego w 3D dla UR Cobota",
  title-en: "Design and Implementation of a 3D-\u{2060}Printed Gripper for a UR Cobot",
  supervisor: "Julia Wiśniewska, MSc Eng.",
  supervisor-pl: "mgr inż. Julia Wiśniewska",
  reviewer: "",
  reviewer-pl: "",
  thesis-date: datetime(year: 2027, month: 2, day: 1),
  abstract: [
    A two-finger gripper was designed and built for the Universal Robots UR7e collaborative robot. The base, fingers and curved links were 3D printed in PLA. A single servomotor moves both fingers along two guide rods. The gripper was calibrated by measuring the distance between the fingers at several servomotor angles. The microcontroller uses the calibration data to determine the angle required for a given grip width. A Python application communicates with the robot controller over Ethernet and with the gripper's microcontroller via Bluetooth. It allows the operator to control the robot and gripper manually, save working positions and start a programmed sequence of movements.
  ],
  abstract-pl: [
    W~ramach pracy zaprojektowano i~wykonano chwytak dwupalczasty do robota współpracującego Universal Robots UR7e. Bazę chwytaka, palce i~łączniki krzywoliniowe wydrukowano z~PLA. Do przesuwania obu palców wzdłuż dwóch wałków prowadzących wykorzystano jeden serwomechanizm. Podczas kalibracji zmierzono rozstaw palców dla kilku nastaw kąta obrotu serwomechanizmu. Na podstawie tych pomiarów program mikrokontrolera wyznacza kąt odpowiadający zadanej szerokości chwytu. W~języku Python opracowano aplikację, która komunikuje się ze sterownikiem robota przez sieć Ethernet, a~z mikrokontrolerem chwytaka przez łącze Bluetooth. Aplikacja umożliwia ręczne sterowanie robotem i~chwytakiem, zapisywanie pozycji roboczych oraz uruchamianie zaprogramowanej sekwencji ruchów.
  ],
  keywords: [chwytak dwupalczasty #sym.dot.op chwytanie #sym.dot.op druk 3D #sym.dot.op pobieranie i odkładanie przedmiotów #sym.dot.op robot współpracujący UR],
  keywords-pl: [chwytak dwupalczasty #sym.dot.op chwytanie #sym.dot.op druk 3D #sym.dot.op pobieranie i odkładanie przedmiotów #sym.dot.op robot współpracujący UR],
  keywords-en: [3D printing #sym.dot.op pick-and-place #sym.dot.op robotic grasping #sym.dot.op two-finger gripper #sym.dot.op UR cobot],
)

#include "contents/introduction.typ"

= Podstawy teoretyczne i przegląd rozwiązań

#include "contents/context.typ"

= Projekt i wykonanie chwytaka

#include "contents/content.typ"

#include "contents/implementation-gripper-code.typ"

#include "contents/implementation-python-interface.typ"

#include "contents/use-cases.typ"

= Badania i wyniki

#include "contents/testing.typ"

= Wnioski

#include "contents/conclusions.typ"
