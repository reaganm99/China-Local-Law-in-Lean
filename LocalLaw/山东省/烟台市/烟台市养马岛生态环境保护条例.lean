import Std

/- 《烟台市养马岛生态环境保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市养马岛生态环境保护条例»

/- 原文
第十三条　养马岛的建设应当对土地资源、水资源以及能源状况进行调查评估，依法进行生态环境影响评价。
-/

/- 养马岛建设的调查评估和环境影响评价。建设应调查评估土地资源、水资源和能源状况，并依法进行生态环境影响评价。 -/
def constructionAssessments (land water energy environmentalImpact : Bool) : Bool :=
  land && water && energy && environmentalImpact

theorem construction_requires_all_assessments (land water energy environmentalImpact : Bool) :
    constructionAssessments land water energy environmentalImpact = true →
    land = true ∧ water = true ∧ energy = true ∧ environmentalImpact = true := by
  cases land <;> cases water <;> cases energy <;> cases environmentalImpact <;> decide

example : constructionAssessments true true true true = true := rfl
example : constructionAssessments true true false true = false := rfl

/- 原文
第十九条　建设岛内市政管网，污水集中收集，处理达标后排放；禁止在自然保护地、重要渔业水域、海水浴场、生态保护红线区域及其他需要特别保护的区域，新设工业排污口和城镇污水集中处理设施排污口，禁止污水直接排海；法律、行政法规另有规定的除外。
-/

/- 新设工业和城镇污水集中处理设施排污口及污水直接排海禁令。在特别保护区域新设所列排污口，或将污水直接排海，均受禁止，法律、行政法规另有规定的除外。 -/
inductive SewageOutlet where
  | industrial
  | municipalCentralTreatment
  | other

def listedOutlet : SewageOutlet → Bool
  | .industrial => true
  | .municipalCentralTreatment => true
  | .other => false

def isDischargeProhibited (speciallyProtected newlyEstablished : Bool)
    (outlet : SewageOutlet) (directToSea statutoryException : Bool) : Bool :=
  !statutoryException &&
    (directToSea || (speciallyProtected && newlyEstablished && listedOutlet outlet))

theorem direct_sewage_discharge_prohibited (protectedArea newOutlet : Bool)
    (kind : SewageOutlet) :
    isDischargeProhibited protectedArea newOutlet kind true false = true := rfl

example : isDischargeProhibited true true .industrial false false = true := rfl
example : isDischargeProhibited true true .municipalCentralTreatment true true = false := rfl
example : isDischargeProhibited true false .industrial false false = false := rfl

end LocalLaw.«山东省».«烟台市».«烟台市养马岛生态环境保护条例»


/- 《烟台市养马岛生态环境保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市养马岛生态环境保护条例».Extra14

/- 原文
第十四条　严格控制养马岛产业发展方向，有序搬迁岛内与海洋和旅游无关的工业项目。
-/

/- 养马岛产业发展与工业项目搬迁。严格控制养马岛产业发展方向，岛内与海洋和旅游均无关的工业项目须有序搬迁 -/
structure IslandIndustry where
  onIsland : Bool
  industrialProject : Bool
  marineRelated : Bool
  tourismRelated : Bool

def industrialDevelopmentConforms
    (project : IslandIndustry) (directionStrictlyControlled relocatedOrderly : Bool) : Bool :=
  let requiresRelocation :=
    project.onIsland && project.industrialProject && !project.marineRelated && !project.tourismRelated
  directionStrictlyControlled && (!requiresRelocation || relocatedOrderly)

theorem unrelatedIslandIndustryRequiresOrderlyRelocation (control relocation : Bool) :
    industrialDevelopmentConforms ⟨true, true, false, false⟩ control relocation =
      (control && relocation) := rfl

example : industrialDevelopmentConforms ⟨true, true, false, false⟩ true true = true := by decide
example : industrialDevelopmentConforms ⟨true, true, false, false⟩ true false = false := by decide
example : industrialDevelopmentConforms ⟨true, true, false, true⟩ true false = true := by decide
example : industrialDevelopmentConforms ⟨true, true, true, false⟩ false false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市养马岛生态环境保护条例».Extra14
