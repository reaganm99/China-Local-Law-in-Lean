import Std

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法»

/- 原文
第六条　代表大组和小组的活动，按照市、县、区人民代表大会常务委员会主任会议的安排或本组较多数代表的意见进行。代表大组每半年，代表小组每季度至少活动一次。
-/

/- 代表大组和小组活动安排及频次。活动可依据适用的主任会议安排或本组较多数代表的意见进行，同时大组每半年和小组每季度均至少活动一次 -/
def groupActivityRequirement (fromDirectorsMeeting fromGroupOpinion : Bool)
    (activitiesInApplicablePeriod : Nat) : Prop :=
  (fromDirectorsMeeting = true ∨ fromGroupOpinion = true) ∧ 1 ≤ activitiesInApplicablePeriod

theorem groupActivitiesRequireFrequency (count : Nat) :
    (groupActivityRequirement true false count ↔ 1 ≤ count) ∧
    (groupActivityRequirement false true count ↔ 1 ≤ count) := by
  simp [groupActivityRequirement]

example : groupActivityRequirement true false 1 := by
  unfold groupActivityRequirement
  decide
example : groupActivityRequirement false true 1 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement true false 0 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement false false 1 := by
  unfold groupActivityRequirement
  decide

/- 原文
第十四条　市人民代表大会代表参加由本级人民代表大会或者其常务委员会安排的代表活动，代表所在单位按正常出勤对待，享受所在单位的工资和其他待遇；无固定收入的代表，根据实际情况由本级财政给予适当补贴。代表的活动经费，应当列入本级财政预算。
-/

/- 参加本级人大或其常委会安排活动的代表待遇。以参加活动和安排主体判断正常出勤待遇，对无固定收入者另外适用本级财政按实际情况给予适当补贴的规定 -/
def qualifyingRepresentativeActivity (participated legislature standingCommittee : Bool) : Bool :=
  participated && (legislature || standingCommittee)

def representativeSubsidyApplies
    (participated legislature standingCommittee hasFixedIncome : Bool) : Bool :=
  qualifyingRepresentativeActivity participated legislature standingCommittee && !hasFixedIncome

theorem eligibleRepresentativeSubsidy (legislature standingCommittee : Bool) :
    representativeSubsidyApplies true legislature standingCommittee false =
      (legislature || standingCommittee) := by
  simp [representativeSubsidyApplies, qualifyingRepresentativeActivity]

example : representativeSubsidyApplies true false true false = true := by decide
example : representativeSubsidyApplies true true false true = false := by decide
example : representativeSubsidyApplies false true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法»
