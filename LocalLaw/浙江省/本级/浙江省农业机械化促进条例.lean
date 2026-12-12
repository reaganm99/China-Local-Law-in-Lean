import Std

/- 《浙江省农业机械化促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
-/

namespace LocalLaw.«浙江省».«本级».«浙江省农业机械化促进条例»

/- 原文
第六条　县级以上人民政府应当将下列农业机械化促进和农业机械安全监督管理事项所需资金列入财政预算：
（一）农业机械的购置补贴和作业补贴；
（二）高耗能农业机械提前更新、淘汰的经济补偿；
（三）农业机械的保险费用补贴；
（四）农业机械的公益性科研开发、教育培训和推广；
（五）对可能危及人身财产安全的农业机械的实地安全检验；
（六）其他农业机械化促进和农业机械安全监督管理事项。
-/

/- 县级以上人民政府的农业机械化及安全监管预算。县级以上政府应将列举的资金事项和其他农业机械化促进及农业机械安全监管事项列入预算 -/
inductive FundingMatter where
  | purchaseSubsidy | operationSubsidy | earlyReplacementCompensation
  | insuranceSubsidy | publicInterestResearch | publicInterestTraining
  | publicInterestExtension | onSiteInspectionOfPotentiallyDangerousMachinery
  | otherMechanizationOrSafetyOversight | unrelated

def budgetRequired (countyOrAbove : Bool) (matter : FundingMatter) : Bool :=
  match matter with
  | .unrelated => false
  | _ => countyOrAbove

theorem insurance_subsidy_budgeted :
    budgetRequired true .insuranceSubsidy = true := rfl

example : budgetRequired true .publicInterestTraining = true := rfl
example : budgetRequired false .insuranceSubsidy = false := rfl
example : budgetRequired true .unrelated = false := rfl

/- 原文
第二十二条　推广的农业机械应当适应当地农业发展需要，并依照《中华人民共和国农业技术推广法》的规定，在推广地区经过试验证明具有先进性、适用性和安全性。
-/

/- 农业机械推广的适应性及试验要求。机械应适应当地农业发展需要，并依法在推广地区试验证明具有先进性、适用性和安全性 -/
def meetsPromotionRequirements (localNeed lawfulTrial inPromotionArea advanced applicable safe : Bool) : Bool :=
  localNeed && lawfulTrial && inPromotionArea && advanced && applicable && safe

theorem local_trial_required (need lawful advanced applicable safe : Bool) :
    meetsPromotionRequirements need lawful false advanced applicable safe = false := by
  simp [meetsPromotionRequirements]

example : meetsPromotionRequirements true true true true true true = true := rfl
example : meetsPromotionRequirements true true true true true false = false := rfl
example : meetsPromotionRequirements false true true true true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省农业机械化促进条例»
