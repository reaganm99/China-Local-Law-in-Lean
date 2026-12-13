import Std

/- 《天津市城乡规划条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
-/

namespace LocalLaw.«天津市».«本级».«天津市城乡规划条例»

/- 原文
第二十六条　中心城区、环城四区、滨海新区和新城规划范围内的镇、乡和村庄，不再单独编制镇规划、乡规划和村庄规划。
镇总体规划确定的镇规划范围内的村庄，不再单独编制村庄规划。
-/

/- 乡镇村规划不单编的区域。中心城区环城四区滨海新区和新城规划范围内乡镇村不另编，镇总体规划范围内村亦不另编 -/
def separateLocalPlanningOmitted (specifiedHigherPlanningArea villageTownOrTownship village coveredByTownMasterPlan : Bool) : Bool :=
  (specifiedHigherPlanningArea && villageTownOrTownship) || (village && coveredByTownMasterPlan)

theorem separateLocalPlanningOmittedBoundary :
    separateLocalPlanningOmitted true true true true = true ∧ separateLocalPlanningOmitted true false true false = false := by decide

example : separateLocalPlanningOmitted true true true true = true := by decide
example : separateLocalPlanningOmitted true false true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市城乡规划条例»
