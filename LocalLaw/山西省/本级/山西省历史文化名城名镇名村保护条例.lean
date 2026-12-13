import Std

/- 《山西省历史文化名城名镇名村保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
-/

namespace LocalLaw.«山西省».«本级».«山西省历史文化名城名镇名村保护条例»

/- 原文
第十四条　对符合本条例第十条、第十一条规定的条件而未申报省级历史文化名城、名镇、名村和街区的城市、镇、村庄，省人民政府住房城乡建设主管部门会同文物主管部门可以直接向省人民政府提出建议，由省人民政府批准公布。
-/

/- 对符合条件但未申报者的直接建议。具备所援引条文的条件且未申报时，省住房城乡建设主管部门会同省文物主管部门可直接向省人民政府提出建议 -/
def mayRecommendDirectly (meetsReferencedConditions alreadyApplied jointlyProposed : Bool) :
    Bool :=
  meetsReferencedConditions && !alreadyApplied && jointlyProposed

theorem directRecommendationRequiresNoApplication
    (meets jointlyProposed : Bool) :
    mayRecommendDirectly meets true jointlyProposed = false := by
  simp [mayRecommendDirectly]

example : mayRecommendDirectly true false true = true := by decide
example : mayRecommendDirectly true true true = false := by decide
example : mayRecommendDirectly true false false = false := by decide

/- 原文
第二十三条　保护规划报送审批前，应当征求有关部门、专家和公众的意见，必要时，可以举行听证，并按照国家和省有关规定进行公示。
编制历史文化名镇、名村保护规划除符合前款规定外，还应当征求所在地乡（镇）人民政府的意见；编制历史文化名村保护规划，还应当征求所在地村民委员会的意见。
-/

/- 保护规划报批前的征求意见和公示。各类规划均须征求部门、专家、公众意见并按规定公示；名镇及名村增加乡镇政府，名村再增加村民委员会 -/
inductive PlanKind where
  | city
  | town
  | village
  | district

def baselineConsultation
    (departments experts publicOpinion notice : Bool) : Bool :=
  departments && experts && publicOpinion && notice

def consultationReady (kind : PlanKind)
    (departments experts publicOpinion notice township villageCommittee : Bool) : Bool :=
  baselineConsultation departments experts publicOpinion notice &&
    match kind with
    | .city | .district => true
    | .town => township
    | .village => township && villageCommittee

theorem villageConsultationIncludesTownRequirements
    (departments experts publicOpinion notice township villageCommittee : Bool)
    (h : consultationReady .village departments experts publicOpinion notice township
      villageCommittee = true) :
    consultationReady .town departments experts publicOpinion notice township
      villageCommittee = true := by
  simp only [consultationReady, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.2.1⟩

example : consultationReady .village true true true true true true = true := by decide
example : consultationReady .village true true true true true false = false := by decide
example : consultationReady .town true true true true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省历史文化名城名镇名村保护条例»
