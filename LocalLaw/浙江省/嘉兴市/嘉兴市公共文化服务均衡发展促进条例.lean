import Std

/- 《嘉兴市公共文化服务均衡发展促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市公共文化服务均衡发展促进条例»

/- 原文
第十一条　市、县（市、区）人民政府应当完善公共图书馆、文化馆“中心馆-总分馆制”。中心馆统筹协调全市公共图书馆、文化馆运行管理，指导和支持总分馆业务建设，组织开展技能培训、创新实践、服务提升和绩效评价等工作。总馆承担辖区内分馆运行的统筹、协调、指导、援助等功能，分馆根据要求提供与总馆质量相当的服务。
市文化主管部门应当会同有关部门制定公共图书馆、文化馆“中心馆-总分馆制”建设标准和服务规范。
-/

/- 第二款市文化主管部门制定标准和规范。市文化主管部门应当会同有关部门制定公共图书馆和文化馆中心馆-总分馆制的建设标准及服务规范 -/
structure FacilityRules where
  constructionStandards : Bool
  serviceNorms : Bool

def networkRulesComplete (jointlyPrepared : Bool)
    (libraries culturalCenters : FacilityRules) : Bool :=
  jointlyPrepared && libraries.constructionStandards && culturalCenters.constructionStandards &&
    (libraries.serviceNorms && culturalCenters.serviceNorms)

theorem bothFacilityServiceNormsRequired (jointlyPrepared : Bool)
    (libraries culturalCenters : FacilityRules)
    (complete : networkRulesComplete jointlyPrepared libraries culturalCenters = true) :
    libraries.serviceNorms = true ∧ culturalCenters.serviceNorms = true := by
  exact Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp complete).2

example : networkRulesComplete true ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : networkRulesComplete true ⟨true, true⟩ ⟨true, false⟩ = false := by decide
example : networkRulesComplete false ⟨true, true⟩ ⟨true, true⟩ = false := by decide

/- 原文
第十八条　加强公共文化品牌建设，传承和发扬红色文化、古镇文化、运河文化、名人文化等特色文化，促进公共文化服务高质量发展。
-/

/- 公共文化品牌建设中的特色文化范围。传承和发扬红色文化、古镇文化、运河文化、名人文化等特色文化；其他类型是否属于特色文化作为待核定事实 -/
inductive CulturalCategory where
  | revolutionary | ancientTown | canal | notablePeople
  | other (isDistinctive : Bool)

def coveredDistinctiveCulture : CulturalCategory → Bool
  | .revolutionary | .ancientTown | .canal | .notablePeople => true
  | .other isDistinctive => isDistinctive

theorem distinctiveCultureCoverage (category : CulturalCategory) :
    coveredDistinctiveCulture category = true ↔
      category = .revolutionary ∨ category = .ancientTown ∨ category = .canal ∨
        category = .notablePeople ∨ category = .other true := by
  cases category with
  | revolutionary | ancientTown | canal | notablePeople => simp [coveredDistinctiveCulture]
  | other isDistinctive => cases isDistinctive <;> simp [coveredDistinctiveCulture]

example : coveredDistinctiveCulture .canal = true := by decide
example : coveredDistinctiveCulture (.other true) = true := by decide
example : coveredDistinctiveCulture (.other false) = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市公共文化服务均衡发展促进条例»
