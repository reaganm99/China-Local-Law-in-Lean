import Std

/- 《江苏省农村水利条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农村水利条例»

/- 原文
第十五条　对验收合格的农村水利工程设施，县（市、区）人民政府水行政、农业农村等主管部门应当组织造册存档、移交相关工程资料，落实管护责任主体。
-/

/- 验收合格的农村水利工程设施。验收合格时，相关主管部门须组织造册存档、移交工程资料并落实管护责任主体。 -/
def afterAcceptance (accepted filed transferred caretakerAssigned : Bool) : Bool :=
  !accepted || (filed && transferred && caretakerAssigned)

theorem acceptedProjectRequiresAllHandoverSteps (filed transferred caretakerAssigned : Bool)
    (h : afterAcceptance true filed transferred caretakerAssigned = true) :
    filed = true ∧ transferred = true ∧ caretakerAssigned = true := by
  cases filed <;> cases transferred <;> cases caretakerAssigned <;> simp_all [afterAcceptance]

example : afterAcceptance true true true true = true := rfl
example : afterAcceptance true true false true = false := rfl

/- 原文
第三十条　农田灌溉用水实行有偿使用、分类定价和计量收费制度。
农田灌溉用水价格按照价格管理权限实行分级管理，供水价格应当达到运行维护成本水平。大中型灌区骨干工程农田灌溉用水价格实行政府定价；大中型灌区末级渠系和小型灌区农田灌溉用水价格实行政府定价或者由供需双方协商定价。
-/

/- 不同灌区工程的农业灌溉供水定价。大中型灌区骨干工程实行政府定价，末级渠系和小型灌区可以政府定价或供需双方协商定价。供水价格应达到运行维护成本。 -/
inductive IrrigationFacility where
  | largeOrMediumBackbone
  | largeOrMediumTerminal
  | smallDistrict

inductive IrrigationPricing where
  | government
  | mutualAgreement

def irrigationPricingAllowed (facility : IrrigationFacility) (pricing : IrrigationPricing)
    (tariff cost : Nat) : Prop :=
  cost ≤ tariff ∧
    match facility with
    | .largeOrMediumBackbone => pricing = .government
    | .largeOrMediumTerminal | .smallDistrict => True

theorem backbonePricingRequiresGovernmentAndCostCoverage (pricing : IrrigationPricing)
    (tariff cost : Nat)
    (h : irrigationPricingAllowed .largeOrMediumBackbone pricing tariff cost) :
    pricing = .government ∧ cost ≤ tariff :=
  ⟨h.2, h.1⟩

example : irrigationPricingAllowed .smallDistrict .mutualAgreement 20 20 := by
  unfold irrigationPricingAllowed
  decide
example : ¬ irrigationPricingAllowed .largeOrMediumBackbone .mutualAgreement 20 20 := by
  intro h
  cases h.2
example : ¬ irrigationPricingAllowed .largeOrMediumTerminal .government 19 20 := by
  unfold irrigationPricingAllowed
  decide

end LocalLaw.«江苏省».«本级».«江苏省农村水利条例»
