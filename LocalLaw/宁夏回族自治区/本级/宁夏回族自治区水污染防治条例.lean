import Std

/- 《宁夏回族自治区水污染防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水污染防治条例»

/- 原文
第六条　县级以上人民政府实行水生态环境保护目标责任制和考核评价制度，将水生态环境质量目标完成情况和水污染防治重点工作完成情况，纳入对本级人民政府有关部门和下一级人民政府及其负责人考核评价的内容。考核结果应当向社会公开。
-/

/- 县级以上人民政府的考核评价和结果公开。考核须涵盖水生态环境质量目标和重点工作两项完成情况，考核结果须公开。 -/
def waterAssessment (qualityTargetReviewed keyWorkReviewed resultPublished : Bool) : Prop :=
  qualityTargetReviewed = true ∧ keyWorkReviewed = true ∧ resultPublished = true

theorem waterAssessment_iff (qualityTargetReviewed keyWorkReviewed resultPublished : Bool) :
    waterAssessment qualityTargetReviewed keyWorkReviewed resultPublished ↔
      qualityTargetReviewed = true ∧ keyWorkReviewed = true ∧ resultPublished = true := Iff.rfl

example : waterAssessment true true true := by unfold waterAssessment; decide
example : ¬ waterAssessment true true false := by unfold waterAssessment; decide

/- 原文
第十条　任何单位和个人都有义务保护水生态环境，并有权对污染损害水生态环境的行为进行检举。接到检举的部门应当依法受理、查处；不属于本部门职责的，应当及时移交有权处理的部门查处。
-/

/- 收到水生态环境检举的部门。按职责区分依法受理查处和及时移交有权部门两条程序。 -/
def waterReportProcedure (withinJurisdiction locallyAccepted locallyInvestigated timelyReferred : Bool) : Prop :=
  if withinJurisdiction then locallyAccepted = true ∧ locallyInvestigated = true
  else timelyReferred = true

theorem waterReportOutsideJurisdiction_iff (accepted investigated referred : Bool) :
    waterReportProcedure false accepted investigated referred ↔ referred = true := Iff.rfl

example : waterReportProcedure false false false true := by unfold waterReportProcedure; decide
example : ¬ waterReportProcedure true true false true := by unfold waterReportProcedure; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水污染防治条例»
