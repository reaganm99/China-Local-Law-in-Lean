import Std

/- 《浙江省地质灾害防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
-/

namespace LocalLaw.«浙江省».«本级».«浙江省地质灾害防治条例»

/- 原文
第十八条　地质灾害易发区内进行新建工程建设或者提高地质灾害防治要求的改建、扩建工程建设，应当进行地质灾害危险性评估，对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出具体的预防治理措施。
地质灾害易发区内的规划区地质灾害危险性评估符合本条例第十二条规定的，该条规定的建设工程可以不再进行地质灾害危险性评估。
-/

/- 易发区建设工程的地质灾害危险性评估。易发区内新建工程和提高防治要求的改建或扩建工程应进行评估。第十二条规定的工程在规划区评估符合其规定时，可免于再次评估。 -/
inductive ProjectType where
  | newConstruction | modificationOrExpansion
  deriving DecidableEq

def requiresProjectAssessment
    (inSusceptibleArea : Bool) (project : ProjectType)
    (raisesRequirements coveredByArticle12 qualifyingAreaReview : Bool) : Prop :=
  inSusceptibleArea = true ∧
    (project = .newConstruction ∨ raisesRequirements = true) ∧
    ¬ (coveredByArticle12 = true ∧ qualifyingAreaReview = true)

theorem newProjectRequiresAssessmentWithoutQualifyingAreaReview
    (raisesRequirements coveredByArticle12 : Bool) :
    requiresProjectAssessment true .newConstruction raisesRequirements
      coveredByArticle12 false := by
  refine ⟨rfl, Or.inl rfl, ?_⟩
  intro exception
  have qualifies := exception.2
  cases qualifies

example : requiresProjectAssessment true .modificationOrExpansion true false true := by
  refine ⟨rfl, Or.inr rfl, ?_⟩
  intro exception
  have covered := exception.1
  cases covered

example : ¬ requiresProjectAssessment true .newConstruction false true true := by
  intro requirement
  exact requirement.2.2 ⟨rfl, rfl⟩

/- 原文
第二十二条　经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程，应当配套建设地质灾害治理工程。地质灾害治理工程的设计、施工和验收应当与主体工程的设计、施工、验收同时进行。
配套建设的地质灾害治理工程未经验收或者经验收不合格的，主体工程不得投入生产或者使用。
-/

/- 经评估有地质灾害风险的主体工程投产或使用。评估认为可能引发地质灾害或可能遭受地质灾害危害的，应配套建设治理工程。配套工程未经或未通过验收，主体工程不得投入生产或使用。 -/
inductive TreatmentAcceptance where
  | uninspected | failed | passed
  deriving DecidableEq

def article22BarsProductionOrUse
    (mayCauseDisaster maySufferDisaster : Bool) (status : TreatmentAcceptance) : Prop :=
  (mayCauseDisaster = true ∨ maySufferDisaster = true) ∧ status ≠ .passed

theorem eitherAssessedRiskWithFailedAcceptanceBarsUse
    (mayCauseDisaster maySufferDisaster : Bool)
    (risk : mayCauseDisaster = true ∨ maySufferDisaster = true) :
    article22BarsProductionOrUse mayCauseDisaster maySufferDisaster .failed :=
  ⟨risk, by decide⟩

example : article22BarsProductionOrUse false true .uninspected :=
  ⟨Or.inr rfl, by decide⟩

example : ¬ article22BarsProductionOrUse true true .passed := by
  intro prohibition
  exact prohibition.2 rfl

end LocalLaw.«浙江省».«本级».«浙江省地质灾害防治条例»
