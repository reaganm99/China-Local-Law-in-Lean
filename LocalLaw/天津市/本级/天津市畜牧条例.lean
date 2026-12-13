import Std

/- 《天津市畜牧条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
-/

namespace LocalLaw.«天津市».«本级».«天津市畜牧条例»

/- 原文
第三条　本市鼓励和扶持生态型、集约型、效益型畜牧业的发展，推广畜禽规模化、标准化养殖，提高畜牧业综合生产能力，增加农民收入。
-/

/- 市级畜牧业发展扶持方向。鼓励扶持生态型集约型效益型发展并提高综合生产能力和农民收入 -/
def alignedLivestockSupport (ecological intensive efficient supportsProductionCapacity supportsFarmIncome : Bool) : Bool :=
  ecological && intensive && efficient && supportsProductionCapacity && supportsFarmIncome

theorem alignedLivestockSupportBoundary :
    alignedLivestockSupport true true true true true = true ∧ alignedLivestockSupport true true true true false = false := by decide

example : alignedLivestockSupport true true true true true = true := by decide
example : alignedLivestockSupport true true true true false = false := by decide

/- 原文
第十八条　为预防、控制畜禽疫病，养殖场、养殖小区内的水禽与旱禽、家禽与家畜不得混养。
农户利用房前屋后空地零星饲养畜禽，应当符合防疫要求。
-/

/- 农户零星饲养的防疫合规义务。 农户在房前屋后零星饲养畜禽应符合防疫要求 -/
def livestockHouseholdPreventionDuty (farmHousehold scatteredHomeRaising meetsEpidemicPreventionRules : Bool) : Bool :=
  farmHousehold && scatteredHomeRaising && meetsEpidemicPreventionRules

theorem livestockHouseholdPreventionDutyBoundary :
    livestockHouseholdPreventionDuty true true true = true ∧ livestockHouseholdPreventionDuty true true false = false := by decide

example : livestockHouseholdPreventionDuty true true true = true := by decide
example : livestockHouseholdPreventionDuty true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市畜牧条例»
