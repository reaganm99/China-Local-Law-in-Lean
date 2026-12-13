import Std

/- 《威海市停车管理和服务条例》
威海市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
-/

namespace LocalLaw.«山东省».«威海市».«威海市停车管理和服务条例»

/- 原文
第六条　有序推进市、区（县级市）人民政府智能化停车管理和服务，促进智慧交通城市发展。
-/

/- 智能化停车职责的地方层级。智能化停车管理和服务的有序推进覆盖市和区（县级市）人民政府。 -/
def parkingDigitalizationCoverage (city district : Bool) : Prop :=
  city = true ∧ district = true

theorem parkingDigitalizationIncludesDistrictLevel {c d : Bool}
    (coverage : parkingDigitalizationCoverage c d) : d = true :=
  coverage.2

example : parkingDigitalizationCoverage true true := by unfold parkingDigitalizationCoverage; decide
example : ¬ parkingDigitalizationCoverage true false := by unfold parkingDigitalizationCoverage; decide

/- 原文
第二十七条　本着同一停车区域地上高于地下、白天高于夜间、道路停车泊位高于停车场和停车泊位紧张区域高于停车泊位宽松区域的原则，合理确定政府投资建设的公共停车场和道路停车泊位的停车收费价格，并建立价格动态调整机制，充分发挥政府指导价在解决城市停车困难方面的价格调节作用。
-/

/- 政府投资停车设施的收费比较原则。对适用收费的比较，用严格不等式表达地上高于地下、白天高于夜间、道路泊位高于停车场、泊位紧张区域高于泊位宽松区域。 -/
def parkingPriceOrder (above below day night street lot scarce ample : Nat) : Prop :=
  below < above ∧ night < day ∧ lot < street ∧ ample < scarce

theorem streetParkingCostsMoreThanCarPark
    {above below day night street lot scarce ample : Nat}
    (order : parkingPriceOrder above below day night street lot scarce ample) : lot < street :=
  order.2.2.1

example : parkingPriceOrder 5 4 4 3 6 5 8 2 := by unfold parkingPriceOrder; decide
example : ¬ parkingPriceOrder 5 4 4 3 6 6 8 2 := by unfold parkingPriceOrder; decide

end LocalLaw.«山东省».«威海市».«威海市停车管理和服务条例»
