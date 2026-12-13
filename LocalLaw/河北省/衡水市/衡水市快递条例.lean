import Std

/- 《衡水市快递条例》
衡水市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市快递条例»

/- 原文
第七条　鼓励快递经营企业和寄件人使用可降解、可重复利用的环保包装材料，鼓励快递经营企业采取措施回收快件包装材料，实现包装材料的减量化利用和再利用。
-/

/- 环保包装与包装回收。区分快递经营企业与寄件人，建模可降解且可重复利用的环保包装材料使用及快件包装回收两类倡导。 -/
inductive PackagingActor where
  | courier | sender | other

def encouragesPackagingUse (actor : PackagingActor)
    (environmental degradable reusable : Bool) : Bool :=
  match actor with
  | .courier | .sender => environmental && degradable && reusable
  | .other => false

def encouragesPackagingRecovery : PackagingActor → Bool
  | .courier => true
  | _ => false

theorem sender_packaging_scope :
    encouragesPackagingUse .sender true true true = true ∧
    encouragesPackagingRecovery .sender = false := by decide

example : encouragesPackagingRecovery .courier = true := by decide
example : encouragesPackagingUse .courier true true false = false := by decide

/- 原文
第二十八条　本条例关于县（市、区）人民政府的规定，适用于衡水高新区管委会和滨湖新区管委会。
-/

/- 县级人民政府规定的适用。本条例关于县（市、区）人民政府的规定同时适用于衡水高新区管委会及滨湖新区管委会。 -/
inductive LocalBody where
  | countyGovernment | hengshuiHighTechCommittee | binhuCommittee | other

def countyRuleApplies (aboutCountyGovernment : Bool) (body : LocalBody) : Bool :=
  aboutCountyGovernment && (match body with
  | .countyGovernment | .hengshuiHighTechCommittee | .binhuCommittee => true
  | .other => false)

theorem named_committees_covered :
    countyRuleApplies true .hengshuiHighTechCommittee = true ∧
    countyRuleApplies true .binhuCommittee = true := by decide

example : countyRuleApplies true .countyGovernment = true := by decide
example : countyRuleApplies true .other = false := by decide
example : countyRuleApplies false .binhuCommittee = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市快递条例»
