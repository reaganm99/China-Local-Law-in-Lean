import Std

/- 《淮安市大运河文化遗产保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市大运河文化遗产保护条例»

/- 原文
第十四条　在大运河世界文化遗产区和缓冲区以及市级以上文物保护单位保护范围和建设控制地带内进行工程建设的，实行建设项目遗产影响评估制度、土地出让或者划拨前工程建设考古前置制度，考古调查、勘探手续由市文物主管部门依法办理。
-/

/- 大运河遗产相关区域的工程建设。四类法定区域内的工程建设须实行遗产影响评估和土地出让或划拨前考古前置，考古调查、勘探手续由市文物主管部门依法办理。 -/
structure ConstructionLocation where
  inWorldHeritageArea : Bool
  inBufferArea : Bool
  inProtectedAreaOfMunicipalOrHigherSite : Bool
  inConstructionControlZoneOfMunicipalOrHigherSite : Bool

def heritageConstructionMeasuresApply
    (buildingProject : Bool) (location : ConstructionLocation) : Bool :=
  buildingProject && (location.inWorldHeritageArea || location.inBufferArea ||
    location.inProtectedAreaOfMunicipalOrHigherSite ||
    location.inConstructionControlZoneOfMunicipalOrHigherSite)

def heritageConstructionMeasuresMet (buildingProject : Bool) (location : ConstructionLocation)
    (heritageImpactAssessment priorArchaeology : Bool) : Bool :=
  !heritageConstructionMeasuresApply buildingProject location ||
    (heritageImpactAssessment && priorArchaeology)

theorem constructionInBufferAreaTriggersBothRequirements :
    heritageConstructionMeasuresMet true ⟨false, true, false, false⟩ true false = false ∧
    heritageConstructionMeasuresMet true ⟨false, true, false, false⟩ false true = false := by
  decide

example : heritageConstructionMeasuresMet true ⟨false, false, false, true⟩ true true = true := by
  decide

example : heritageConstructionMeasuresApply false ⟨true, false, false, false⟩ = false := by
  decide

/- 原文
第三十二条　市、县（区）文化主管部门对列入国家和省级非物质文化遗产代表性项目名录的大运河沿线非物质文化遗产，推荐申报国家和省级代表性传承人；对本级人民政府批准公布的大运河沿线非物质文化遗产代表性项目，应当认定代表性传承人；对各级代表性传承人进行培训，指导相关代表性传承人开展传习活动，定期对代表性传承人的传习活动进行考核评估，并给予相应资助。
-/

/- 沿线非物质文化遗产代表性传承人的申报与认定。国家级和省级名录触发推荐申报相应层级传承人，本级人民政府批准公布代表性项目触发传承人认定义务。 -/
def inheritorRecommendationRequired
    (alongCanal listedNationally listedProvincially : Bool) : Bool :=
  alongCanal && (listedNationally || listedProvincially)

def inheritorRecognitionRequired (alongCanal locallyApprovedAndPublished : Bool) : Bool :=
  alongCanal && locallyApprovedAndPublished

theorem localProjectApprovalTriggersRecognition :
    inheritorRecognitionRequired true true = true ∧
    inheritorRecommendationRequired true false false = false := by decide

example : inheritorRecommendationRequired true false true = true := by decide
example : inheritorRecognitionRequired false true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市大运河文化遗产保护条例»


/- 《淮安市大运河文化遗产保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市大运河文化遗产保护条例».Extra3

/- 原文
第三条　本市大运河世界文化遗产的保护范围和要求以申报世界遗产文本《中国大运河》为准。列入各级文物保护单位的大运河文化遗产的保护范围和建设控制地带以各级人民政府划定并公布的为准。其他列入淮安市大运河文化遗产保护名录的大运河文化遗产保护范围以淮安市大运河文化遗产保护规划为准。
-/

/- 世界遗产、文保单位及名录其他遗产的保护范围依据。按经认定的类别选择对应的文件；另列世界遗产保护要求和文保单位建设控制地带依据。 -/
inductive CanalHeritage where
  | world | protectedUnit | otherListed
inductive BoundarySource where
  | nomination | publishedGovernmentBoundary | cityProtectionPlan
  deriving DecidableEq
def protectionRangeSource : CanalHeritage → BoundarySource
  | .world => .nomination
  | .protectedUnit => .publishedGovernmentBoundary
  | .otherListed => .cityProtectionPlan
def protectionRequirementSource : CanalHeritage → Option BoundarySource
  | .world => some .nomination
  | _ => none
def constructionControlSource : CanalHeritage → Option BoundarySource
  | .protectedUnit => some .publishedGovernmentBoundary
  | _ => none
theorem listedOtherUsesProtectionPlan :
    protectionRangeSource .otherListed = .cityProtectionPlan := rfl
example : protectionRequirementSource .world = some .nomination := rfl
example : constructionControlSource .protectedUnit ≠ some .cityProtectionPlan := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市大运河文化遗产保护条例».Extra3
