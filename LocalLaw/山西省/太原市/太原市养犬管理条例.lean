import Std

/- 《太原市养犬管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-09-30，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
-/

namespace LocalLaw.«山西省».«太原市».«太原市养犬管理条例»

/- 原文
第二十条　在重点管理区域内，携带犬只出户应当遵守下列规定：
（一）由完全民事行为能力人携带；
（二）为犬只束牵引带，牵引带长度不得超过1.2米；
（三）主动避让行人尤其是老年人、残疾人、孕妇和儿童;
（四）即时清除犬只排泄的粪便；
（五）制止犬只吠叫和攻击行为；
（六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期；
（七）法律法规规定的其他情形。
-/

/- 重点管理区域内携犬出户的前两项要求。携带人须具有完全民事行为能力，犬只须束牵引带且带长不超过120厘米。 -/
def carrierAndLeash (fullCapacity leashed : Bool) (lengthCm : Nat) : Bool :=
  fullCapacity && leashed && decide (lengthCm ≤ 120)

theorem carrierAndLeashRequirements (capacity leashed : Bool) (cm : Nat) :
    carrierAndLeash capacity leashed cm = true ↔
      capacity = true ∧ leashed = true ∧ cm ≤ 120 := by
  simp [carrierAndLeash, Bool.and_eq_true, and_assoc]

example : carrierAndLeash true true 120 = true := by decide
example : carrierAndLeash true true 121 = false := by decide
example : carrierAndLeash true false 100 = false := by decide

/- 原文
第二十七条　重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者交由公安机关犬只留检机构收留。
-/

/- 重点管理区域内出生幼犬后超出限养数量的犬只。养犬人须在出生后三个月内转让超额犬只给他人饲养，或者送交公安机关犬只留检机构收留。 -/
def excessDogDisposition (withinThreeMonths transferred acceptedByHoldingFacility : Bool) : Bool :=
  withinThreeMonths && (transferred || acceptedByHoldingFacility)

theorem excessDogDispositionRequirements (timely transferred held : Bool) :
    excessDogDisposition timely transferred held = true ↔
      timely = true ∧ (transferred = true ∨ held = true) := by
  simp [excessDogDisposition, Bool.and_eq_true, Bool.or_eq_true]

example : excessDogDisposition true true false = true := by decide
example : excessDogDisposition true false true = true := by decide
example : excessDogDisposition false true false = false := by decide
example : excessDogDisposition true false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市养犬管理条例»
