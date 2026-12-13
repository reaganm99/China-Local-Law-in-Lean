import Std

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2013-08-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国道路交通安全法》办法»

/- 原文
第二十三条　驾驶大、中型客车从事长途运输的驾驶人，应当有3年以上驾驶经历并在最近3年内无重大以上交通责任事故记录。
-/

/- 大中型客车长途运输驾驶人。须同时达到三年驾驶经历门槛以及最近三年无重大以上交通责任事故记录的要求 -/
def meetsLongDistanceDriverRequirements
    (drivingYears : Nat) (recentMajorResponsibilityAccident : Bool) : Prop :=
  3 ≤ drivingYears ∧ recentMajorResponsibilityAccident = false

theorem longDistanceDriverRequirements (years : Nat) (recent : Bool)
    (h : meetsLongDistanceDriverRequirements years recent) :
    3 ≤ years ∧ recent = false := h

example : meetsLongDistanceDriverRequirements 3 false := by
  unfold meetsLongDistanceDriverRequirements
  decide

example : ¬ meetsLongDistanceDriverRequirements 2 false := by
  unfold meetsLongDistanceDriverRequirements
  decide

example : ¬ meetsLongDistanceDriverRequirements 8 true := by
  unfold meetsLongDistanceDriverRequirements
  decide

/- 原文
第六十五条　公安机关交通管理部门及其交通警察对违反道路交通安全法律、行政法规和本办法规定的行为，应当及时纠正并依法予以处罚;情节轻微未影响道路通行的，应当指出其违法行为，给予口头警告后放行。
-/

/- 违法行为的轻微情节分支。有道路交通违法行为、情节轻微且未影响道路通行时适用指出违法并口头警告后放行的分支 -/
def warningAndReleaseApplies
    (roadTrafficViolation minorCircumstances affectsPassage : Bool) : Bool :=
  roadTrafficViolation && minorCircumstances && !affectsPassage

theorem trafficImpactExcludesWarningAndRelease :
    warningAndReleaseApplies true true true = false := rfl

example : warningAndReleaseApplies true true false = true := rfl
example : warningAndReleaseApplies true false false = false := rfl
example : warningAndReleaseApplies false true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国道路交通安全法》办法»
