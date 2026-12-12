import Std

/- 《江苏省社会治安综合治理条例》
江苏省人民代表大会常务委员会 · 索引公布日 1991-12-13，施行日 1991-12-10
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社会治安综合治理条例»

/- 原文
第二十九条　国家工作人员和企业事业单位职工因同违法犯罪行为作斗争误工的，视同出勤；致伤致残的，按工伤处理；死亡但不符合批准烈士条件的，按因公牺牲处理。
其他公民因同违法犯罪行为作斗争致伤或者死亡但不符合批准烈士条件的，其治疗、生活补助和家属的抚恤费用由当地人民政府负责解决，致残符合评残条件的，按照国家有关参战残废民兵民工的规定办理。
对同违法犯罪行为作斗争作出贡献或者致残尚有工作能力的待业人员，劳动、民政等部门应当优先安置其就业。
-/

/- 第二款的优先就业安置。待业人员符合该款贡献条件，或因该款情形致残且尚有工作能力，由劳动、民政等部门优先安置就业。 -/
def priorityEmployment (unemployed qualifyingContribution qualifyingDisability
    retainsWorkCapacity : Bool) : Prop :=
  unemployed = true ∧
    (qualifyingContribution = true ∨
      (qualifyingDisability = true ∧ retainsWorkCapacity = true))

theorem contributionQualifies (disability capacity : Bool) :
    priorityEmployment true true disability capacity := by
  exact ⟨rfl, Or.inl rfl⟩

example : priorityEmployment true false true true := by
  unfold priorityEmployment
  decide

example : ¬ priorityEmployment true false true false := by
  unfold priorityEmployment
  decide

example : ¬ priorityEmployment false true true true := by
  unfold priorityEmployment
  decide

/- 原文
第三十一条　社会治安综合治理工作责任，应当同单位和个人的政治荣誉、经济利益紧密结合，并作为考核政绩、评选先进的重要依据。
-/

/- 政绩考核与先进评选的行政要求。工作责任应同时与政治荣誉和经济利益紧密结合，并作为政绩考核及先进评选的重要依据。 -/
def responsibilityAssessment (honorLinked interestsLinked usedForPerformance
    usedForRecognition : Bool) : Prop :=
  honorLinked = true ∧ interestsLinked = true ∧
    usedForPerformance = true ∧ usedForRecognition = true

theorem bothAssessmentUsesRequired (performance recognition : Bool) :
    responsibilityAssessment true true performance recognition ↔
      performance = true ∧ recognition = true := by
  simp [responsibilityAssessment]

example : responsibilityAssessment true true true true := by
  unfold responsibilityAssessment
  decide

example : ¬ responsibilityAssessment true true true false := by
  unfold responsibilityAssessment
  decide

end LocalLaw.«江苏省».«本级».«江苏省社会治安综合治理条例»
