import Std

/- 《温州市全民健身促进条例》
温州市人民代表大会 · 索引公布日 2023-06-05，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
-/

namespace LocalLaw.«浙江省».«温州市».«温州市全民健身促进条例»

/- 原文
第七条　市、县（市、区）体育行政部门应当会同相关部门，组织编制全民健身设施布局专项规划，经同级自然资源和规划主管部门审查后，报本级人民政府批准实施。
全民健身设施布局专项规划可以与公共体育设施建设专项规划合并编制，并与教育、文化、卫生、旅游等相关专项规划保持衔接协调。市体育行政部门会同市自然资源和规划等部门加强对县（市、区）全民健身设施布局专项规划编制的指导。
-/

/- 第七条第一款。市、县（市、区）体育行政部门会同有关部门组织编制专项规划，由同级自然资源和规划主管部门先审查，再报本级人民政府批准实施 -/
def LayoutPlanProcedure (jointDraft sameLevelReview ownLevelSubmission : Bool)
    (reviewStep submissionStep : Nat) : Prop :=
  jointDraft = true ∧ sameLevelReview = true ∧ ownLevelSubmission = true ∧
    reviewStep < submissionStep

theorem reviewPrecedesSubmission {jointDraft sameLevelReview ownLevelSubmission : Bool}
    {reviewStep submissionStep : Nat}
    (h : LayoutPlanProcedure jointDraft sameLevelReview ownLevelSubmission reviewStep submissionStep) :
    reviewStep < submissionStep :=
  h.2.2.2

example : LayoutPlanProcedure true true true 2 3 := by unfold LayoutPlanProcedure; decide
example : ¬ LayoutPlanProcedure true true true 3 3 := by unfold LayoutPlanProcedure; decide
example : ¬ LayoutPlanProcedure true false true 2 3 := by unfold LayoutPlanProcedure; decide

/- 原文
第二十七条　由社会力量运营管理的政府投资建设的全民健身设施应当向公众免费开放，确有必要的，可以适当收取费用。开放时间应当覆盖晨晚练、公休日、法定节假日等公众健身高峰时段。
-/

/- 第二十七条。对社会力量运营管理的政府投资建设设施，向公众免费开放，确有必要时可适当收费，开放时间还须覆盖晨晚练、公休日、法定节假日等高峰 -/
def PublicFitnessOpening (governmentBuilt socialOperator publicAccess charges necessary proportionate
    peakCoverage : Bool) : Prop :=
  (governmentBuilt = true ∧ socialOperator = true) →
    publicAccess = true ∧ (charges = true → necessary = true ∧ proportionate = true) ∧
      peakCoverage = true

theorem paidOpeningRequiresBoth
    {publicAccess necessary proportionate peakCoverage : Bool}
    (h : PublicFitnessOpening true true publicAccess true necessary proportionate peakCoverage) :
    necessary = true ∧ proportionate = true :=
  (h ⟨rfl, rfl⟩).2.1 rfl

example : PublicFitnessOpening true true true false false false true := by
  unfold PublicFitnessOpening
  decide
example : PublicFitnessOpening true true true true true true true := by
  unfold PublicFitnessOpening
  decide
example : ¬ PublicFitnessOpening true true true true false true true := by
  unfold PublicFitnessOpening
  decide
example : ¬ PublicFitnessOpening true true true false false false false := by
  unfold PublicFitnessOpening
  decide

end LocalLaw.«浙江省».«温州市».«温州市全民健身促进条例»
