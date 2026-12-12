import Std

/- 《连云港市旅游促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市旅游促进条例»

/- 原文
第十三条　市、县（区）人民政府及其有关部门应当在通往景区的道路设置符合国家标准的旅游指示标识。
-/

/- 市、县（区）人民政府及其有关部门在通往景区的道路设置旅游指示标识。适用道路须设置旅游指示标识，所设标识须符合国家标准。 -/
def satisfiesScenicSignDuty (leadsToScenicArea signInstalled meetsNationalStandard : Bool) :
    Bool :=
  !leadsToScenicArea || (signInstalled && meetsNationalStandard)

theorem scenicAccessRoadRequiresStandardSign (installed standard : Bool) :
    satisfiesScenicSignDuty true installed standard = true ↔
      installed = true ∧ standard = true := by
  simp [satisfiesScenicSignDuty, Bool.and_eq_true]

example : satisfiesScenicSignDuty true true true = true := by decide
example : satisfiesScenicSignDuty true true false = false := by decide
example : satisfiesScenicSignDuty true false true = false := by decide

/- 原文
第二十四条　市、县（区）人民政府应当合理利用海州古城、板浦古镇以及新浦民主路、连云老街、南城东大街等历史文化街区的历史文化资源，有序发展明清市井、民国风情、航海、渔家、盐商等文化体验旅游项目。
-/

/- 市、县（区）人民政府利用历史文化街区资源发展文化体验旅游项目。本条要求合理利用历史文化街区的历史文化资源，并有序发展文化体验旅游项目。 -/
def satisfiesHeritageTourismDuty (usesDistrictHeritage developsExperience
    reasonableUse orderlyDevelopment : Bool) : Bool :=
  !(usesDistrictHeritage && developsExperience) || (reasonableUse && orderlyDevelopment)

theorem heritageTourismRequiresReasonableUseAndOrderlyDevelopment (reasonable orderly : Bool) :
    satisfiesHeritageTourismDuty true true reasonable orderly = true ↔
      reasonable = true ∧ orderly = true := by
  simp [satisfiesHeritageTourismDuty, Bool.and_eq_true]

example : satisfiesHeritageTourismDuty true true true true = true := by decide
example : satisfiesHeritageTourismDuty true true false true = false := by decide
example : satisfiesHeritageTourismDuty true true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市旅游促进条例»
