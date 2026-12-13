import Std

/- 《重庆市就业促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
-/

namespace LocalLaw.«重庆市».«本级».«重庆市就业促进条例»

/- 原文
第十二条　对符合税收优惠政策或者免除行政事业性收费政策条件的单位和人员，市、区县（自治县）人民政府相关部门依法予以税收优惠或者免除行政事业性收费。
-/

/- 税费优惠资格。市县级相关部门对符合条件单位人员依法予以税收优惠或免行政事业性收费。 -/
def employmentSupportMeasures (eligibleTax eligibleFeeWaiver : Bool) : Bool × Bool :=
  (eligibleTax, eligibleFeeWaiver)
theorem employmentTaxPreferenceEligibility (eligibleTax eligibleFeeWaiver : Bool) :
    (employmentSupportMeasures eligibleTax eligibleFeeWaiver).1 = true ↔ eligibleTax = true := by rfl
example : employmentSupportMeasures true false = (true, false) := by decide
example : employmentSupportMeasures false true ≠ (true, true) := by decide

end LocalLaw.«重庆市».«本级».«重庆市就业促进条例»
