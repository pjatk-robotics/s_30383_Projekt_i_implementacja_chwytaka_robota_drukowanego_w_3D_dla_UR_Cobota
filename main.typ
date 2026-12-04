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
  title-en: "Design and Implementation of a 3D-Printed Gripper for a UR Cobot",
  supervisor: "Julia Wiśniewska",
  supervisor-pl: "Julia Wiśniewska",
  reviewer: "Name and surname of reviewer",
  reviewer-pl: "Imię i nazwisko recenzenta",
  abstract: [
    This thesis presents the design of a two-finger gripper for a Universal Robots cobot and its software integration. The redesigned fingers have a measured opening range of 52 to 72 mm. Cubes with a nominal side length of 58 mm are used as demonstration objects to illustrate selected robot motions and pick-and-place operation, not as the gripper's only intended application. The work describes the CAD model, microcontroller firmware for servo control, Bluetooth serial communication, and a Python application for manual robot control and a demonstration stacking sequence. It also provides protocols for documenting physical trials, including opening repeatability and gripper mass, and distinguishes measured values from results to be collected in further tests.
  ],
  abstract-pl: [
    Praca przedstawia projekt chwytaka dwupalczastego przeznaczonego do współpracy z cobotem Universal Robots oraz jego integrację programową. Zmienione palce mają zmierzony zakres rozstawu 52--72 mm. Kostki o nominalnym boku 58 mm są elementami demonstracyjnymi, które pozwalają przedstawić wybrane ruchy robota i działanie sekwencji pick-and-place, nie zaś jedynym przewidzianym zastosowaniem chwytaka. W pracy opisano model CAD, firmware mikrokontrolera sterujący serwomechanizmem, komunikację szeregową Bluetooth oraz aplikację Python do ręcznego sterowania robotem i demonstracyjnego układania kostek. Przygotowano protokoły dokumentowania prób fizycznych, w tym powtarzalności rozstawu oraz masy chwytaka, rozróżniając wartości już zmierzone od wyników do uzupełnienia w kolejnych badaniach.
  ],
  keywords: [chwytak dwupalczasty #sym.dot.op cobot UR #sym.dot.op druk 3D #sym.dot.op chwytanie #sym.dot.op pick-and-place],
  keywords-pl: [chwytak dwupalczasty #sym.dot.op cobot UR #sym.dot.op druk 3D #sym.dot.op chwytanie #sym.dot.op pick-and-place],
  keywords-en: [two-finger gripper #sym.dot.op UR cobot #sym.dot.op 3D printing #sym.dot.op robotic grasping #sym.dot.op pick-and-place],
)

#include "contents/introduction.typ"

#include "contents/context.typ"

#include "contents/functional-requirements.typ"

#include "contents/non-functional-requirements.typ"

#include "contents/use-cases.typ"

#include "contents/content.typ"

#include "contents/implementation-gripper-code.typ"

#include "contents/implementation-python-interface.typ"

#include "contents/testing.typ"

#include "contents/ai-report.typ"
