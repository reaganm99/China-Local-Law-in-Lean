import Std

/- 《东莞市电动自行车管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市电动自行车管理条例»

/- 原文
第二十一条　对本条例施行前购买的不符合现行国家标准的电动自行车，设置两年过渡期管理。由公安机关交通管理部门按照有关规定发放临时号牌，过渡期满后不得上道路行驶。
过渡期从本条例施行之日起计算。
-/

/- 不符合现行国标的存量电动自行车过渡期。施行前购买且不符合现行国标的电动自行车在两年过渡期满后不得上道路行驶 -/
def transitionalRoadBan (boughtBeforeEffect noncompliant : Bool) (completedYears : Nat) : Bool :=
  boughtBeforeEffect && noncompliant && decide (2 ≤ completedYears)

theorem transitionEndsAfterTwoYears (years : Nat) (elapsed : 2 ≤ years) :
    transitionalRoadBan true true years = true := by
  simp [transitionalRoadBan, elapsed]

example : transitionalRoadBan true true 1 = false := by decide
example : transitionalRoadBan true true 2 = true := by decide
example : transitionalRoadBan false true 2 = false := by decide

/- 原文
第四十九条　公安机关交通管理部门可以采取协助维护交通秩序、观看视频课程等方式，对违反道路通行规定的电动自行车驾驶人进行交通安全教育。
电动自行车驾驶人有违反道路通行规定的行为，情节轻微，且自愿接受交通安全教育的，可以给予口头警告，免予罚款处罚。
-/

/- 电动自行车驾驶人道路轻微违法的裁量。违反道路通行规定、情节轻微且自愿接受交通安全教育时可以口头警告并免罚款 -/
def oralWarningWithFineWaiverAvailable
    (roadViolation minorSeverity voluntaryEducation : Bool) : Bool :=
  roadViolation && minorSeverity && voluntaryEducation

theorem voluntaryEducationRequired (violation minorSeverity : Bool) :
    oralWarningWithFineWaiverAvailable violation minorSeverity false = false := by
  simp [oralWarningWithFineWaiverAvailable]

example : oralWarningWithFineWaiverAvailable true true true = true := by decide
example : oralWarningWithFineWaiverAvailable true false true = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市电动自行车管理条例»


/- 《东莞市电动自行车管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市电动自行车管理条例».Extra50

/- 原文
第五十条　按照规定设立的园区管理委员会比照镇人民政府（街道办事处）职责负责辖区范围内电动自行车管理活动。
-/

/- 园区管理委员会职责。按规定设立的园区管理委员会，比照镇人民政府或街道办事处职责，管理本辖区内的电动自行车活动 -/
def parkCommitteeManagesByTownOrSubdistrictDuties
    (lawfullyEstablished withinJurisdiction isElectricBicycleActivity : Bool) : Bool :=
  lawfullyEstablished && withinJurisdiction && isElectricBicycleActivity

theorem parkCommitteeResponsibilityRequiresJurisdiction
    (lawfullyEstablished withinJurisdiction isElectricBicycleActivity : Bool)
    (h : parkCommitteeManagesByTownOrSubdistrictDuties
      lawfullyEstablished withinJurisdiction isElectricBicycleActivity = true) :
    withinJurisdiction = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).2

example : parkCommitteeManagesByTownOrSubdistrictDuties true true true = true := by decide
example : parkCommitteeManagesByTownOrSubdistrictDuties true false true = false := by decide
example : parkCommitteeManagesByTownOrSubdistrictDuties false true true = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市电动自行车管理条例».Extra50
