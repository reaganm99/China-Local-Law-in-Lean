import Std

/- 《朔州市养犬管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例»

/- 原文
第二十一条　在重点管理区域内养犬，每户限养一只，导盲犬和肢体重残人扶助犬除外。
重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者送交犬只救助站。
-/

/- 重点管理区域每户限养规则。每户限养一只，导盲犬及肢体重残人扶助犬不计入限制 -/
inductive DogKind where
  | guide | severePhysicalDisabilityAssistance | counted

def countedDogs (dogs : List DogKind) : Nat :=
  match dogs with
  | [] => 0
  | .guide :: rest | .severePhysicalDisabilityAssistance :: rest => countedDogs rest
  | .counted :: rest => countedDogs rest + 1

def meetsHouseholdLimit (dogs : List DogKind) : Bool :=
  decide (countedDogs dogs ≤ 1)

theorem secondCountedDogExceedsLimit (dogs : List DogKind) (h : countedDogs dogs = 1) :
    meetsHouseholdLimit (.counted :: dogs) = false := by
  simp [meetsHouseholdLimit, countedDogs, h]

example : meetsHouseholdLimit [.guide, .counted, .severePhysicalDisabilityAssistance] = true := by decide
example : meetsHouseholdLimit [.guide, .counted, .counted] = false := by decide

/- 原文
第二十二条　携带犬只出户应当遵守下列规定：
（一）由完全民事行为能力人携带;
（二）为犬只束牵引带，牵引带长度不得超过1.2米;
（三）主动避让行人，尤其是老年人、残疾人、孕妇和儿童;
（四）即时清除犬只排泄的粪便;
（五）制止犬只吠叫和攻击行为;
（六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期;
（七）法律法规规定的其他情形。
-/

/- 犬只出户的携带人及牵引带条件。须由完全民事行为能力人携带并为犬只束牵引带，长度至多1.2米 -/
def meetsCarrierAndLeashConditions (carrierHasFullCapacity leashAttached : Bool)
    (leashLengthCm : Rat) : Bool :=
  carrierHasFullCapacity && leashAttached && decide (leashLengthCm ≤ 120)

theorem overlongLeashFails (leashLengthCm : Rat) (h : 120 < leashLengthCm) :
    meetsCarrierAndLeashConditions true true leashLengthCm = false := by
  simp [meetsCarrierAndLeashConditions, Rat.not_le.mpr h]

example : meetsCarrierAndLeashConditions true true 120 = true := by decide
example : meetsCarrierAndLeashConditions true true 121 = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例»
