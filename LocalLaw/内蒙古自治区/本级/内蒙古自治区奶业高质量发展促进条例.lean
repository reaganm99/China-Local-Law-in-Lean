import Std

/- 《内蒙古自治区奶业高质量发展促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区奶业高质量发展促进条例»

/- 原文
第六条　旗县级以上人民政府对本行政区域内的乳品质量安全监督管理负总责。
奶畜养殖者、生鲜乳收购者、乳制品生产者和销售者对其生产、收购、运输、销售的乳品质量安全负责，是乳品质量安全的第一责任者。
-/

/- 第六条第一款政府总责。同时检查政府层级和事项是否位于本行政区域 -/
def hasOverallSupervisionDuty (countyLevelOrHigher withinJurisdiction : Bool) : Bool :=
  countyLevelOrHigher && withinJurisdiction

theorem localSupervisionRequiresCountyLevel (countyLevelOrHigher withinJurisdiction : Bool) :
    hasOverallSupervisionDuty countyLevelOrHigher withinJurisdiction = true ↔
      countyLevelOrHigher = true ∧ withinJurisdiction = true := by
  cases countyLevelOrHigher <;> cases withinJurisdiction <;> decide

example : hasOverallSupervisionDuty true true = true := rfl
example : hasOverallSupervisionDuty true false = false := rfl
example : hasOverallSupervisionDuty false true = false := rfl

/- 原文
第四十七条　违反本条例规定的行为，《中华人民共和国畜牧法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 处罚规则的衔接。行为违反本条例且国家法律或法规已对其作出具体处罚规定时从其规定 -/
def followsNationalPenaltyRule (violatesOrdinance hasSpecificNationalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificNationalPenalty

theorem nationalPenaltyRequiresViolationAndSpecificRule
    (violatesOrdinance hasSpecificNationalPenalty : Bool) :
    followsNationalPenaltyRule violatesOrdinance hasSpecificNationalPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificNationalPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificNationalPenalty <;> decide

example : followsNationalPenaltyRule true true = true := rfl
example : followsNationalPenaltyRule true false = false := rfl
example : followsNationalPenaltyRule false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区奶业高质量发展促进条例»
