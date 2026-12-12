import Std

/-
北京市实施《中华人民共和国突发事件应对法》办法 · 2008年5月23日通过，2008年7月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
-/

namespace LocalLaw.«北京市».«突发事件应对法实施办法»

/- 原文
第六十条
公民参加应急救援工作或者协助维护社会秩序期间，其在本单位的工资待遇和福利不变。没有工作单位的，由所在地区、县人民政府给予补贴。

市和区、县人民政府对在应急救援工作中伤亡的人员，依法给予抚恤。
-/

-- 限于参加应急救援或协助维护社会秩序期间的待遇，条文另有伤亡抚恤规定。
inductive ParticipationBenefit where
  | preservedEmploymentPayAndBenefits
  | localDistrictOrCountySubsidy
  deriving DecidableEq

def participationBenefit (hasWorkUnit : Bool) : ParticipationBenefit :=
  if hasWorkUnit then .preservedEmploymentPayAndBenefits else .localDistrictOrCountySubsidy

theorem subsidyIffWithoutWorkUnit (hasWorkUnit : Bool) :
    participationBenefit hasWorkUnit = .localDistrictOrCountySubsidy ↔ hasWorkUnit = false := by
  cases hasWorkUnit <;> decide

example : participationBenefit true = .preservedEmploymentPayAndBenefits := by decide
example : participationBenefit false = .localDistrictOrCountySubsidy := by decide
example : participationBenefit true ≠ .localDistrictOrCountySubsidy := by decide

end LocalLaw.«北京市».«突发事件应对法实施办法»
