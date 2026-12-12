import Std

/- 《江苏省公路条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公路条例»

/- 原文
第二十四条　公路工程保修期和保修范围由合同约定，在保修期和保修范围内发生因施工原因造成的质量问题的，施工单位应当履行保修义务，并对造成的损失依法承担赔偿责任。
-/

/- 公路工程保修与赔偿。以合同约定的保修期间、范围和施工原因共同限定保修；施工单位对造成的损失依法承担赔偿责任。 -/
def mustRepair (withinPeriod withinScope causedByConstruction : Bool) : Bool :=
  withinPeriod && withinScope && causedByConstruction

def mustCompensate (withinPeriod withinScope causedByConstruction causedLoss : Bool) : Bool :=
  mustRepair withinPeriod withinScope causedByConstruction && causedLoss

theorem warrantyAndCompensation (p s c : Bool) (h : mustRepair p s c = true) :
    mustCompensate p s c true = true := by
  simp [mustCompensate, h]

example : mustCompensate true true true true = true := by decide
example : mustCompensate true true true false = false := by decide
example : mustRepair true false true = false := by decide

/- 原文
第五十七条　公路经营企业投资建设公路取得公路收费权或者依法受让公路收费权，应当与有关交通运输主管部门签订协议。协议中不得承诺投资收益回报率，交通运输主管部门或者其授权的机构不得为投资者融资提供担保。
-/

/- 公路收费权取得及协议。投资建设取得收费权或者依法受让收费权时应签订协议，协议不得承诺投资收益回报率，主管部门及其授权机构不得提供融资担保。 -/
def observesTollRightRules (obtainedByConstruction lawfullyTransferred agreement promisesReturn providesGuarantee : Bool) : Bool :=
  (!(obtainedByConstruction || lawfullyTransferred) || (agreement && !promisesReturn)) &&
    !providesGuarantee

theorem acquisitionRequiresAgreement (construction transfer promises guarantee : Bool)
    (h : (construction || transfer) = true) :
    observesTollRightRules construction transfer false promises guarantee = false := by
  simp [observesTollRightRules, h]

example : observesTollRightRules false true true false false = true := by decide
example : observesTollRightRules true false true true false = false := by decide
example : observesTollRightRules true false true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省公路条例»
