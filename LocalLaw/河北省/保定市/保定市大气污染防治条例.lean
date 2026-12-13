import Std

/- 《保定市大气污染防治条例》
保定市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
-/

namespace LocalLaw.«河北省».«保定市».«保定市大气污染防治条例»

/- 原文
第十三条　新建、改建、扩建排放大气污染物的建设项目除遵守国家、本省有关建设项目环境保护管理的规定外，还应当符合本市产业规划和生态功能区划的相关规定。
向大气排放污染物的，应当符合大气污染物排放标准，遵守重点大气污染物排放总量控制指标。
-/

/- 两款中的建设项目管理和排放条件。新建、改建、扩建排放大气污染物的建设项目同时遵守国家、省建设项目环保管理规定及保定市产业规划与生态功能区划。向大气排放污染物的，还须符合排放标准和重点大气污染物总量控制指标。 -/
inductive ProjectChange where
  | newConstruction | alteration | expansion | other
  deriving DecidableEq

structure AirProject where
  change : ProjectChange
  isPollutantEmittingProject : Bool
  emitsAirPollutants : Bool
  satisfiesNationalProjectRules : Bool
  satisfiesProvincialProjectRules : Bool
  satisfiesCityIndustrialPlan : Bool
  satisfiesEcologicalZoning : Bool
  satisfiesEmissionStandards : Bool
  satisfiesKeyPollutantTotalControls : Bool

def satisfiesProjectRules (p : AirProject) : Prop :=
  (p.change ≠ .other ∧ p.isPollutantEmittingProject = true →
    p.satisfiesNationalProjectRules = true ∧ p.satisfiesProvincialProjectRules = true ∧
      p.satisfiesCityIndustrialPlan = true ∧ p.satisfiesEcologicalZoning = true) ∧
  (p.emitsAirPollutants = true →
    p.satisfiesEmissionStandards = true ∧ p.satisfiesKeyPollutantTotalControls = true)

theorem coveredExpansionMustSatisfyBothParagraphs (p : AirProject)
    (h : satisfiesProjectRules p) (expanded : p.change = .expansion)
    (covered : p.isPollutantEmittingProject = true) (emits : p.emitsAirPollutants = true) :
    (p.satisfiesNationalProjectRules = true ∧ p.satisfiesProvincialProjectRules = true ∧
      p.satisfiesCityIndustrialPlan = true ∧ p.satisfiesEcologicalZoning = true) ∧
    (p.satisfiesEmissionStandards = true ∧ p.satisfiesKeyPollutantTotalControls = true) := by
  have relevantChange : p.change ≠ .other := by simp [expanded]
  exact ⟨h.1 ⟨relevantChange, covered⟩, h.2 emits⟩

example : satisfiesProjectRules ⟨.expansion, true, true, true, true, true, true, true, true⟩ := by
  unfold satisfiesProjectRules
  decide

example : ¬ satisfiesProjectRules ⟨.expansion, true, true, true, true, true, false, true, true⟩ := by
  unfold satisfiesProjectRules
  decide

example : ¬ satisfiesProjectRules ⟨.other, true, true, true, true, true, true, true, false⟩ := by
  unfold satisfiesProjectRules
  decide

/- 原文
第四十二条　承接北京、天津相关产业转移时，对区域大气环境质量有重大影响的建设项目应当进行会商；建立执法协作机制，开展联合执法、跨区域执法、交叉执法，共同打击违法排污行为。
-/

/- 第一分句中的项目会商。承接北京或者天津相关产业转移时，对区域大气环境质量有重大影响的建设项目须会商。 -/
inductive TransferOrigin where
  | beijing | tianjin | other
  deriving DecidableEq

def mustConsultOnTransferredProject (origin : TransferOrigin)
    (acceptsRelevantIndustryTransfer isConstructionProject materiallyAffectsRegionalAir : Bool) : Prop :=
  (origin = .beijing ∨ origin = .tianjin) ∧ acceptsRelevantIndustryTransfer = true ∧
    isConstructionProject = true ∧ materiallyAffectsRegionalAir = true

theorem consultationRequiresTransferAndMajorImpact
    (origin : TransferOrigin) (acceptsTransfer project majorImpact : Bool)
    (h : mustConsultOnTransferredProject origin acceptsTransfer project majorImpact) :
    (origin = .beijing ∨ origin = .tianjin) ∧ acceptsTransfer = true ∧ majorImpact = true :=
  ⟨h.1, h.2.1, h.2.2.2⟩

example : mustConsultOnTransferredProject .tianjin true true true := by
  unfold mustConsultOnTransferredProject
  decide

example : ¬ mustConsultOnTransferredProject .beijing true true false := by
  unfold mustConsultOnTransferredProject
  decide

example : ¬ mustConsultOnTransferredProject .other true true true := by
  unfold mustConsultOnTransferredProject
  decide

end LocalLaw.«河北省».«保定市».«保定市大气污染防治条例»
