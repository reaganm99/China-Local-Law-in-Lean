import Std

/- 《重庆市妇女权益保障条例》
重庆市人民代表大会常务委员会 · 索引公布日 2008-10-06，施行日 2008-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
-/

namespace LocalLaw.«重庆市».«本级».«重庆市妇女权益保障条例»

/- 原文
第十三条　村民委员会、居民委员会的成员选举中应选举适量妇女。
-/

/- 基层委员会选举。村委会和居委会的成员选举须选出适量妇女。 -/
def womenInNeighborhoodElections (villageOrResidentsCommitteeElection appropriateWomenRepresentation : Bool) : Bool :=
  !(villageOrResidentsCommitteeElection) || (appropriateWomenRepresentation)
theorem womenInNeighborhoodElectionsRequired (appropriateWomenRepresentation : Bool) :
    womenInNeighborhoodElections true appropriateWomenRepresentation = true ↔ appropriateWomenRepresentation = true := by
  simp [womenInNeighborhoodElections]
example : womenInNeighborhoodElections true true = true := by decide
example : womenInNeighborhoodElections true false = false := by decide

/- 原文
第二十条　获得劳动模范、先进生产（工作）者、"三八"红旗手等荣誉称号的妇女，在同等条件下优先参加进修、接受继续教育和职业技能培训。
-/

/- 培训优先。取得所列荣誉称号的妇女，同等条件下在进修继续教育及职业技能培训中优先。 -/
def womenHonoreeTrainingPreference (womanRecipient coveredHonors equalConditions coveredEducationOrTraining : Bool) : Bool :=
  womanRecipient && coveredHonors && equalConditions && coveredEducationOrTraining

theorem womenHonoreeTrainingPreferenceIff (womanRecipient coveredHonors equalConditions coveredEducationOrTraining : Bool) :
    womenHonoreeTrainingPreference womanRecipient coveredHonors equalConditions coveredEducationOrTraining = true ↔ womanRecipient = true ∧ coveredHonors = true ∧ equalConditions = true ∧ coveredEducationOrTraining = true := by
  simp [womenHonoreeTrainingPreference, Bool.and_eq_true, and_assoc]

example : womenHonoreeTrainingPreference true true true true = true := by decide
example : womenHonoreeTrainingPreference false true true true = false := by decide
example : womenHonoreeTrainingPreference true false true true = false := by decide
example : womenHonoreeTrainingPreference true true false true = false := by decide
example : womenHonoreeTrainingPreference true true true false = false := by decide

/- 原文
第三十六条　禁止强迫、引诱、教唆、欺骗妇女吸食、注射毒品和贩毒。
-/

/- 禁止行为。禁止以强迫、引诱、教唆或欺骗方式使妇女吸食、注射毒品或贩毒。 -/
def coercedDrugInvolvementBanned (woman coveredDrugOffense coercionInducementIncitementOrDeceit : Bool) : Bool :=
  woman && coveredDrugOffense && coercionInducementIncitementOrDeceit
theorem coercedDrugInvolvementBanIff (woman coveredDrugOffense coercionInducementIncitementOrDeceit : Bool) :
    coercedDrugInvolvementBanned woman coveredDrugOffense coercionInducementIncitementOrDeceit = true ↔
    woman = true ∧ coveredDrugOffense = true ∧ coercionInducementIncitementOrDeceit = true := by
  simp [coercedDrugInvolvementBanned, Bool.and_eq_true, and_assoc]
example : coercedDrugInvolvementBanned true true true = true := by decide
example : coercedDrugInvolvementBanned true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市妇女权益保障条例»
