import Std

/- 《辽宁省促进中小企业发展条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省促进中小企业发展条例»

/- 原文
第八条　县以上人民政府有关部门在国家投资补助、企业技术改造贴息、科学技术支出、农业产业化建设项目贷款贴息、组织经贸活动等方面，应当对中小企业按照与其他企业同等条件、同等安排的原则办理。
-/

/- 列名事项同等办理。县以上有关部门经办列名支持事项时，应同等适用条件和安排 -/
inductive ListedSupport
  | investmentGrant | retrofitInterest | scienceSpending | agriculturalLoanInterest | tradeActivity
  deriving DecidableEq

def equalTreatment (countyOrAbove relevantDepartment : Bool) (_ : ListedSupport)
    (sameConditions sameArrangements : Bool) : Prop :=
  (countyOrAbove = true ∧ relevantDepartment = true) →
    sameConditions = true ∧ sameArrangements = true

theorem equalTreatment_requires_both (s : ListedSupport) (c a : Bool)
    (h : equalTreatment true true s c a) : c = true ∧ a = true :=
  h ⟨rfl, rfl⟩

example : equalTreatment true true .investmentGrant true true := by
  unfold equalTreatment
  decide

example : ¬ equalTreatment true true .tradeActivity true false := by
  unfold equalTreatment
  decide

/- 原文
第三十三条　县以上人民政府及其有关部门应当推进中小企业服务体系建设，政府主办或者资助建立的中小企业服务机构应当向中小企业提供免费或者低收费的服务。
-/

/- 中小企业服务机构收费。政府主办或资助建立的中小企业服务机构须提供免费或低收费服务 -/
inductive ServiceFee
  | free | low | other
  deriving DecidableEq

def permittedServiceFee (governmentRun governmentFundedEstablishment : Bool) (fee : ServiceFee) : Prop :=
  (governmentRun = true ∨ governmentFundedEstablishment = true) →
    fee = .free ∨ fee = .low

theorem funding_triggers_fee_requirement (run : Bool) (fee : ServiceFee)
    (h : permittedServiceFee run true fee) : fee = .free ∨ fee = .low :=
  h (Or.inr rfl)

example : permittedServiceFee false true .low := by
  unfold permittedServiceFee
  decide

example : ¬ permittedServiceFee true false .other := by
  unfold permittedServiceFee
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省促进中小企业发展条例»
