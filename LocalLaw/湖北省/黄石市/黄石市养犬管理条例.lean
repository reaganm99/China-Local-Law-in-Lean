import Std

/-
《黄石市养犬管理条例》 · 2022年10月26日黄石市人大常委会通过，2022年11月25日湖北省人大常委会批准，2022年12月28日公布，2023年3月1日施行
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
-/

/- 原文 · 第二十一条（节选）
第二十一条　携犬出户，应当遵守下列规定：
（一）由完全民事行为能力人牵领，为犬只佩戴犬只识别牌，束长度不超过1.5米的犬链（绳）；遇到行人、车辆，提前收紧犬链（绳），主动避让；
-/

namespace LocalLaw.«湖北省».«黄石市».«养犬管理»

/- 假定属于条例适用范围的一般携犬出户。以毫米表示犬链（绳）长度，
   输入为实际使用的犬链（绳）。本模型只检验第二十一条第一款第（一）项。 -/
def meetsFirstItem (lengthMillimeters : Nat)
    (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) : Bool :=
  handlerHasFullCivilCapacity && wearingTag && decide (lengthMillimeters ≤ 1500) &&
    meetsEncounterDuties

/- meetsEncounterDuties 表示未遇行人、车辆，或已提前收紧犬链（绳）并主动避让。 -/
theorem leashAtLimit (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) :
    meetsFirstItem 1500 handlerHasFullCivilCapacity wearingTag meetsEncounterDuties =
      (handlerHasFullCivilCapacity && wearingTag && meetsEncounterDuties) := by
  simp [meetsFirstItem]

example : meetsFirstItem 1501 true true true = false := by decide
example : meetsFirstItem 1500 true true true = true := by decide
example : meetsFirstItem 1500 true true false = false := by decide

end LocalLaw.«湖北省».«黄石市».«养犬管理»
